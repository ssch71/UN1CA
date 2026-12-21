// SPDX-License-Identifier: GPL-3.0-or-later
//
// libSDTRInpaint.camera.samsung.so replacement for dm3q (SM8550), v2.
//
// Implements the JNI contract of the S23U One UI 9 vexfwk_service class
// com.samsung.sdtrinpainting.JNI (SDTR_v4.1.3 client). Samsung's model is an
// SM8850 HTP cache-only DLC, so this runs MI-GAN-512 (Picsart AI Research, MIT)
// on the CPU through the system TFLite 2.16.1 C API + XNNPACK delegate with FP16
// compute (single partition, ~240 ms per 512x512 run on dm3q).
//
// Java flow (com.samsung.sdtrinpainting.b.run):
//   mask512  = resizeBitmap(mask, 512, 512, 0)  -> preprocessMask(mask512, maskBuf[512*512 f32])
//   image512 = resizeBitmap(image, 512, 512, 1) -> preprocessImage(image512, imgBuf[512*512*3 f32])
//   runInferenceBuffer(imgBuf, maskBuf, out512 ARGB_8888)
//   result   = resizeBitmap(out512, w, h, 1)
// Mask bitmap: text pixels 0xFFFFFFFF, everything else 0. The client passes the
// whole frame, so text is tiny at 512 and the result would be the frame
// down/up-scaled.
//
// v3: VI's mask is per-line boxes; they are refined to glyph pixels first (see REF_*).
// v2 full-resolution path: resizeBitmap is ours, so it keeps global refs to the
// full-size mask and image. runInferenceBuffer then
//   - dilates the full-size text mask (glyph anti-alias rims otherwise remain and
//     MI-GAN smears them into a grey fill; Samsung's net is a mask-refine model),
//   - groups text into up to MAX_CROPS clusters, inpaints each crop at 512 with
//     context around it, and pastes only the dilated text pixels into a copy of
//     the original frame,
//   - returns that frame from the final resizeBitmap(out512, w, h) call.
// Any mismatch falls back to the plain 512 path (also mask-dilated).
// Model ("x" 1x512x512x4 -> "y" 1x512x512x3):
//   x = [m - 0.5, (2*rgb - 1) * m],  y = rgb 0..1,  m: 1 keep, 0 fill

#include <android/bitmap.h>
#include <android/log.h>
#include <dlfcn.h>
#include <jni.h>
#include <math.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#define TAG "SDTRInpaintMIGAN"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, TAG, __VA_ARGS__)

#define SZ 512
#define NPIX (SZ * SZ)
#define TFLITE_LIB "/system/lib64/libtensorflowlite_c.2.16.1.camera.samsung.so"
#define MODEL_NAME "migan512_sdtr_fp16.tflite"
#define NUM_THREADS 4
#define MAX_CROPS 3
// Mask refinement (v3). VI sends solid per-line BOXES, not glyph masks (Samsung's
// pipeline_migan_maskrefinenet finds the glyphs itself). Per box: background palette =
// k-means over a ring just outside the box; inside, only pixels far from that palette
// (glyph face, outline, drop shadow) become holes, grown a little and kept inside the box.
// Radii are tuned on 1080x2320 frames and scale with the frame's long side.
#define REF_BIG 2320
#define REF_RING_IN 4         // ring starts this far outside the box ...
#define REF_RING_OUT 14       // ... and ends here
#define REF_GROW 4            // hole growth after refinement (anti-alias rims)
#define REF_BOX_PAD 2         // holes may extend this far past the box
#define REF_K 4               // background palette size
#define REF_THR 31            // RGB distance (0..255) from the palette that counts as text
#define REF_SAMPLES 4096

typedef struct TfLiteModel TfLiteModel;
typedef struct TfLiteInterpreterOptions TfLiteInterpreterOptions;
typedef struct TfLiteInterpreter TfLiteInterpreter;
typedef struct TfLiteTensor TfLiteTensor;
typedef struct TfLiteDelegate TfLiteDelegate;
// TfLiteXNNPackDelegateOptions starts with {int32 num_threads; uint32 flags; ...}.
// Over-sized so the by-value return of OptionsDefault() never overflows.
typedef struct { int32_t num_threads; uint32_t flags; unsigned char rest[248]; } XnnOptions;
#define XNN_FLAG_FORCE_FP16 0x4

static struct {
    TfLiteModel *(*ModelCreateFromFile)(const char *);
    void (*ModelDelete)(TfLiteModel *);
    TfLiteInterpreterOptions *(*OptionsCreate)(void);
    void (*OptionsDelete)(TfLiteInterpreterOptions *);
    void (*OptionsSetNumThreads)(TfLiteInterpreterOptions *, int32_t);
    TfLiteInterpreter *(*InterpreterCreate)(const TfLiteModel *, const TfLiteInterpreterOptions *);
    void (*InterpreterDelete)(TfLiteInterpreter *);
    int (*AllocateTensors)(TfLiteInterpreter *);
    int (*Invoke)(TfLiteInterpreter *);
    TfLiteTensor *(*GetInputTensor)(const TfLiteInterpreter *, int32_t);
    const TfLiteTensor *(*GetOutputTensor)(const TfLiteInterpreter *, int32_t);
    void *(*TensorData)(const TfLiteTensor *);
    size_t (*TensorByteSize)(const TfLiteTensor *);
    void (*OptionsAddDelegate)(TfLiteInterpreterOptions *, TfLiteDelegate *);
    XnnOptions (*XnnOptionsDefault)(void);
    TfLiteDelegate *(*XnnCreate)(const XnnOptions *);
    void (*XnnDelete)(TfLiteDelegate *);
} tfl;

static pthread_mutex_t g_lock = PTHREAD_MUTEX_INITIALIZER;
static void *g_dl;
static TfLiteModel *g_model;
static TfLiteInterpreter *g_interp;
static TfLiteDelegate *g_xnn;

// Full-resolution request state (global refs, guarded by g_lock).
static jobject g_full_mask, g_full_img, g_out512, g_full_result;

// ---------------------------------------------------------------- TFLite

static int load_tflite(void)
{
    if (g_dl)
        return 1;
    void *h = dlopen(TFLITE_LIB, RTLD_NOW | RTLD_LOCAL);
    if (!h) {
        LOGE("dlopen %s: %s", TFLITE_LIB, dlerror());
        return 0;
    }
#define SYM(field, name)                                                     \
    if (!(*(void **)&tfl.field = dlsym(h, name))) {                          \
        LOGE("missing symbol %s", name);                                     \
        dlclose(h);                                                          \
        return 0;                                                            \
    }
    SYM(ModelCreateFromFile, "TfLiteModelCreateFromFile")
    SYM(ModelDelete, "TfLiteModelDelete")
    SYM(OptionsCreate, "TfLiteInterpreterOptionsCreate")
    SYM(OptionsDelete, "TfLiteInterpreterOptionsDelete")
    SYM(OptionsSetNumThreads, "TfLiteInterpreterOptionsSetNumThreads")
    SYM(InterpreterCreate, "TfLiteInterpreterCreate")
    SYM(InterpreterDelete, "TfLiteInterpreterDelete")
    SYM(AllocateTensors, "TfLiteInterpreterAllocateTensors")
    SYM(Invoke, "TfLiteInterpreterInvoke")
    SYM(GetInputTensor, "TfLiteInterpreterGetInputTensor")
    SYM(GetOutputTensor, "TfLiteInterpreterGetOutputTensor")
    SYM(TensorData, "TfLiteTensorData")
    SYM(TensorByteSize, "TfLiteTensorByteSize")
    SYM(OptionsAddDelegate, "TfLiteInterpreterOptionsAddDelegate")
    SYM(XnnOptionsDefault, "TfLiteXNNPackDelegateOptionsDefault")
    SYM(XnnCreate, "TfLiteXNNPackDelegateCreate")
    SYM(XnnDelete, "TfLiteXNNPackDelegateDelete")
#undef SYM
    g_dl = h;
    return 1;
}

static int is_tflite(const char *path)
{
    unsigned char hdr[8];
    FILE *f = fopen(path, "rb");
    if (!f)
        return 0;
    size_t n = fread(hdr, 1, sizeof(hdr), f);
    fclose(f);
    return n == sizeof(hdr) && memcmp(hdr + 4, "TFL3", 4) == 0;
}

// The client passes Samsung's .dlc path (its existence is the vexfwk gate).
// Use it if it is a TFLite flatbuffer (e.g. a symlink), else MODEL_NAME next to it.
static int resolve_model(const char *given, char *out, size_t outsz)
{
    if (given && is_tflite(given)) {
        snprintf(out, outsz, "%s", given);
        return 1;
    }
    const char *slash = given ? strrchr(given, '/') : NULL;
    if (slash)
        snprintf(out, outsz, "%.*s/%s", (int)(slash - given), given, MODEL_NAME);
    else
        snprintf(out, outsz, "/system/saiv/sdtr_inpainting/%s", MODEL_NAME);
    return is_tflite(out);
}

static void release_refs_locked(JNIEnv *env)
{
    jobject *refs[] = { &g_full_mask, &g_full_img, &g_out512, &g_full_result };
    for (size_t i = 0; i < sizeof(refs) / sizeof(refs[0]); i++) {
        if (*refs[i])
            (*env)->DeleteGlobalRef(env, *refs[i]);
        *refs[i] = NULL;
    }
}

static void destroy_locked(void)
{
    if (g_interp)
        tfl.InterpreterDelete(g_interp);
    if (g_xnn)
        tfl.XnnDelete(g_xnn);   // after the interpreter that uses it
    if (g_model)
        tfl.ModelDelete(g_model);
    g_interp = NULL;
    g_xnn = NULL;
    g_model = NULL;
}

static double now_ms(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
}

// ---------------------------------------------------------------- image helpers

#ifdef SDTR_DEBUG_DUMP
#include <unistd.h>
#define DUMP_DIR "/data/user/0/com.samsung.android.vexfwk.service/cache/sdtr_dump"
// Raw dump: "W H stride\n" header + RGBA rows. Enabled by creating DUMP_DIR.
static void dump_rgba(const char *name, int n, const uint8_t *px, int w, int h, size_t stride)
{
    char path[256];
    if (access(DUMP_DIR, W_OK) != 0)
        return;
    snprintf(path, sizeof(path), DUMP_DIR "/%02d_%s.rgba", n, name);
    FILE *f = fopen(path, "wb");
    if (!f)
        return;
    fprintf(f, "%d %d\n", w, h);
    for (int y = 0; y < h; y++)
        fwrite(px + (size_t)y * stride, 1, (size_t)w * 4, f);
    fclose(f);
}
static int g_dump_n;
#define DUMP(name, px, w, h, stride) dump_rgba(name, g_dump_n, px, w, h, stride)
#else
#define DUMP(name, px, w, h, stride) ((void)0)
#endif

// Separable square max filter (radius r) on a 0/1 byte map, in place.
static int dilate(uint8_t *m, int w, int h, int r)
{
    if (r <= 0)
        return 1;
    int n = w > h ? w : h;
    uint8_t *line = malloc((size_t)n);
    int *pre = malloc(((size_t)n + 1) * sizeof(int));
    if (!line || !pre) {
        free(line);
        free(pre);
        return 0;
    }
    for (int pass = 0; pass < 2; pass++) {
        int len = pass ? h : w, cnt = pass ? w : h;
        for (int k = 0; k < cnt; k++) {
            pre[0] = 0;
            for (int i = 0; i < len; i++) {
                line[i] = pass ? m[(size_t)i * w + k] : m[(size_t)k * w + i];
                pre[i + 1] = pre[i] + line[i];
            }
            for (int i = 0; i < len; i++) {
                int a = i - r < 0 ? 0 : i - r, b = i + r + 1 > len ? len : i + r + 1;
                uint8_t v = pre[b] - pre[a] > 0;
                if (pass)
                    m[(size_t)i * w + k] = v;
                else
                    m[(size_t)k * w + i] = v;
            }
        }
    }
    free(line);
    free(pre);
    return 1;
}

static int is_hole_px(const uint8_t *p)
{
    return p[3] > 127 && (p[0] > 127 || p[1] > 127 || p[2] > 127);
}

// Returns locked RGBA_8888 pixels (any size), or NULL.
static uint8_t *lock_any(JNIEnv *env, jobject bmp, AndroidBitmapInfo *info)
{
    void *px = NULL;
    if (!bmp || AndroidBitmap_getInfo(env, bmp, info) != ANDROID_BITMAP_RESULT_SUCCESS)
        return NULL;
    if (info->format != ANDROID_BITMAP_FORMAT_RGBA_8888) {
        LOGE("bitmap format %d, need RGBA_8888", info->format);
        return NULL;
    }
    if (AndroidBitmap_lockPixels(env, bmp, &px) != ANDROID_BITMAP_RESULT_SUCCESS)
        return NULL;
    return px;
}

static uint8_t *lock_512(JNIEnv *env, jobject bmp, AndroidBitmapInfo *info)
{
    uint8_t *px = lock_any(env, bmp, info);
    if (px && (info->width != SZ || info->height != SZ)) {
        LOGE("bitmap %ux%u, need %dx%d", info->width, info->height, SZ, SZ);
        AndroidBitmap_unlockPixels(env, bmp);
        return NULL;
    }
    return px;
}

static float *direct(JNIEnv *env, jobject buf, jlong need)
{
    if (!buf)
        return NULL;
    float *p = (*env)->GetDirectBufferAddress(env, buf);
    jlong cap = (*env)->GetDirectBufferCapacity(env, buf);
    if (!p || cap < need) {
        LOGE("direct buffer too small (%lld < %lld)", (long long)cap, (long long)need);
        return NULL;
    }
    return p;
}

static jobject new_bitmap(JNIEnv *env, int w, int h)
{
    jclass bc = (*env)->FindClass(env, "android/graphics/Bitmap");
    jclass cc = (*env)->FindClass(env, "android/graphics/Bitmap$Config");
    if (!bc || !cc)
        return NULL;
    jfieldID f = (*env)->GetStaticFieldID(env, cc, "ARGB_8888", "Landroid/graphics/Bitmap$Config;");
    jmethodID m = (*env)->GetStaticMethodID(env, bc, "createBitmap",
                                            "(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;");
    if (!f || !m)
        return NULL;
    jobject cfg = (*env)->GetStaticObjectField(env, cc, f);
    jobject r = (*env)->CallStaticObjectMethod(env, bc, m, w, h, cfg);
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionDescribe(env);
        (*env)->ExceptionClear(env);
        return NULL;
    }
    return r;
}

// ---------------------------------------------------------------- inference

// x from img (RGB HWC 0..1) and keep mask (1 keep, 0 fill), both 512x512.
static const float *run_model(const float *img, const float *keep, double *ms)
{
    float *x = tfl.TensorData(tfl.GetInputTensor(g_interp, 0));
    for (size_t i = 0; i < NPIX; i++) {
        float m = keep[i];
        x[i * 4 + 0] = m - 0.5f;
        x[i * 4 + 1] = (img[i * 3 + 0] * 2.0f - 1.0f) * m;
        x[i * 4 + 2] = (img[i * 3 + 1] * 2.0f - 1.0f) * m;
        x[i * 4 + 3] = (img[i * 3 + 2] * 2.0f - 1.0f) * m;
    }
    double t0 = now_ms();
    int st = tfl.Invoke(g_interp);
    *ms = now_ms() - t0;
    if (st != 0) {
        LOGE("Invoke failed (%d)", st);
        return NULL;
    }
    return tfl.TensorData(tfl.GetOutputTensor(g_interp, 0));
}

static float clamp01(float v)
{
    return v < 0.0f ? 0.0f : (v > 1.0f ? 1.0f : v);
}

static int scaled_r(int base, int big, int min)
{
    int r = (base * big + REF_BIG / 2) / REF_BIG;
    return r < min ? min : r;
}

static void kmeans_rgb(const float *x, int n, float *c, int k)
{
    for (int j = 0; j < k; j++)
        memcpy(c + j * 3, x + (size_t)((long)j * (n - 1) / (k > 1 ? k - 1 : 1)) * 3, 3 * sizeof(float));
    for (int it = 0; it < 8; it++) {
        double acc[REF_K][3] = { { 0 } };
        int cnt[REF_K] = { 0 };
        for (int i = 0; i < n; i++) {
            const float *p = x + (size_t)i * 3;
            int best = 0;
            float bd = 1e30f;
            for (int j = 0; j < k; j++) {
                float d0 = p[0] - c[j * 3], d1 = p[1] - c[j * 3 + 1], d2 = p[2] - c[j * 3 + 2];
                float d = d0 * d0 + d1 * d1 + d2 * d2;
                if (d < bd) { bd = d; best = j; }
            }
            acc[best][0] += p[0]; acc[best][1] += p[1]; acc[best][2] += p[2];
            cnt[best]++;
        }
        for (int j = 0; j < k; j++)
            if (cnt[j])
                for (int t = 0; t < 3; t++)
                    c[j * 3 + t] = (float)(acc[j][t] / cnt[j]);
    }
}

// box: 0/1 map of VI's text boxes. out: refined 0/1 glyph map (not yet grown).
// Returns the number of boxes, or -1 on allocation failure.
static int refine_boxes(const uint8_t *px, size_t stride, int W, int H, const uint8_t *box, uint8_t *out,
                        int ri, int ro)
{
    size_t N = (size_t)W * H;
    int32_t *lab = calloc(N, sizeof(int32_t));
    int32_t *stack = malloc(N * sizeof(int32_t));
    float *smp = malloc((size_t)REF_SAMPLES * 3 * sizeof(float));
    int n = 0;
    if (!lab || !stack || !smp) {
        n = -1;
        goto done;
    }
    memset(out, 0, N);
    for (size_t s0 = 0; s0 < N; s0++) {
        if (!box[s0] || lab[s0])
            continue;
        n++;
        size_t sp = 0;
        stack[sp++] = (int32_t)s0;
        lab[s0] = n;
        int x0 = W, y0 = H, x1 = 0, y1 = 0;
        while (sp) {
            int c = stack[--sp], cx = c % W, cy = c / W;
            if (cx < x0) x0 = cx;
            if (cx > x1) x1 = cx;
            if (cy < y0) y0 = cy;
            if (cy > y1) y1 = cy;
            if (cx + 1 < W && box[c + 1] && !lab[c + 1]) { lab[c + 1] = n; stack[sp++] = c + 1; }
            if (cx > 0 && box[c - 1] && !lab[c - 1]) { lab[c - 1] = n; stack[sp++] = c - 1; }
            if (cy + 1 < H && box[c + W] && !lab[c + W]) { lab[c + W] = n; stack[sp++] = c + W; }
            if (cy > 0 && box[c - W] && !lab[c - W]) { lab[c - W] = n; stack[sp++] = c - W; }
        }
        int wx0 = x0 - ro < 0 ? 0 : x0 - ro, wy0 = y0 - ro < 0 ? 0 : y0 - ro;
        int wx1 = x1 + 1 + ro > W ? W : x1 + 1 + ro, wy1 = y1 + 1 + ro > H ? H : y1 + 1 + ro;
        int ww = wx1 - wx0, wh = wy1 - wy0;
        uint8_t *dout = malloc((size_t)ww * wh), *din = malloc((size_t)ww * wh);
        if (!dout || !din) {
            free(dout);
            free(din);
            n = -1;
            goto done;
        }
        for (int j = 0; j < wh; j++)
            for (int i = 0; i < ww; i++)
                dout[(size_t)j * ww + i] = din[(size_t)j * ww + i] = lab[(size_t)(wy0 + j) * W + wx0 + i] == n;
        dilate(dout, ww, wh, ro);
        dilate(din, ww, wh, ri);
        long ring = 0;
        for (int j = 0; j < wh; j++)
            for (int i = 0; i < ww; i++) {
                size_t l = (size_t)j * ww + i;
                ring += dout[l] && !din[l] && !box[(size_t)(wy0 + j) * W + wx0 + i];
            }
        if (ring < 50) {   // no usable surroundings: fill the whole box
            for (int j = y0; j <= y1; j++)
                for (int i = x0; i <= x1; i++)
                    if (lab[(size_t)j * W + i] == n)
                        out[(size_t)j * W + i] = 1;
        } else {
            long step = ring / REF_SAMPLES + 1, seen = 0;
            int ns = 0;
            for (int j = 0; j < wh && ns < REF_SAMPLES; j++)
                for (int i = 0; i < ww && ns < REF_SAMPLES; i++) {
                    size_t l = (size_t)j * ww + i;
                    if (!(dout[l] && !din[l] && !box[(size_t)(wy0 + j) * W + wx0 + i]))
                        continue;
                    if (seen++ % step)
                        continue;
                    const uint8_t *p = px + (size_t)(wy0 + j) * stride + (size_t)(wx0 + i) * 4;
                    smp[ns * 3] = p[0];
                    smp[ns * 3 + 1] = p[1];
                    smp[ns * 3 + 2] = p[2];
                    ns++;
                }
            int k = ns < REF_K ? ns : REF_K;
            float c[REF_K * 3];
            kmeans_rgb(smp, ns, c, k);
            const float thr2 = (float)REF_THR * REF_THR;
            for (int j = y0; j <= y1; j++)
                for (int i = x0; i <= x1; i++) {
                    if (lab[(size_t)j * W + i] != n)
                        continue;
                    const uint8_t *p = px + (size_t)j * stride + (size_t)i * 4;
                    float bd = 1e30f;
                    for (int t = 0; t < k; t++) {
                        float d0 = p[0] - c[t * 3], d1 = p[1] - c[t * 3 + 1], d2 = p[2] - c[t * 3 + 2];
                        float d = d0 * d0 + d1 * d1 + d2 * d2;
                        if (d < bd) bd = d;
                    }
                    out[(size_t)j * W + i] = bd > thr2;
                }
        }
        free(dout);
        free(din);
    }
done:
    free(lab);
    free(stack);
    free(smp);
    return n;
}

// box (in) -> hole (out, in place): refine, grow, clip to the padded box. Returns #boxes or -1.
static int box_to_hole(const uint8_t *px, size_t stride, int W, int H, uint8_t *box, size_t *holes)
{
    int big = W > H ? W : H;
    uint8_t *ref = malloc((size_t)W * H);
    if (!ref)
        return -1;
    int n = refine_boxes(px, stride, W, H, box, ref, scaled_r(REF_RING_IN, big, 1),
                         scaled_r(REF_RING_OUT, big, 3));
    if (n >= 0 && (!dilate(ref, W, H, scaled_r(REF_GROW, big, 1)) ||
                   !dilate(box, W, H, scaled_r(REF_BOX_PAD, big, 1))))
        n = -1;
    if (n >= 0) {
        size_t h = 0;
        for (size_t i = 0; i < (size_t)W * H; i++) {
            box[i] = box[i] && ref[i];
            h += box[i];
        }
        *holes = h;
    }
    free(ref);
    return n;
}

typedef struct { int x0, y0, x1, y1; } Box;   // [x0,x1) x [y0,y1)

// Text clusters on a coarse block grid (blocks one cell apart merge).
static int find_clusters(const uint8_t *hole, int W, int H, Box *out, int maxn)
{
    int B = (W > H ? W : H) / 64;
    if (B < 8)
        B = 8;
    int gw = (W + B - 1) / B, gh = (H + B - 1) / B;
    uint8_t *occ = calloc((size_t)gw * gh, 1);
    int *lab = calloc((size_t)gw * gh, sizeof(int));
    int *stack = malloc((size_t)gw * gh * sizeof(int));
    int n = 0;
    if (!occ || !lab || !stack)
        goto done;
    for (int y = 0; y < H; y++)
        for (int x = 0; x < W; x++)
            if (hole[(size_t)y * W + x])
                occ[(y / B) * gw + x / B] = 1;
    uint8_t *grown = malloc((size_t)gw * gh);
    if (!grown)
        goto done;
    memcpy(grown, occ, (size_t)gw * gh);
    dilate(grown, gw, gh, 1);
    Box all = { W, H, 0, 0 };
    int total = 0;
    for (int s = 0; s < gw * gh; s++) {
        if (!grown[s] || lab[s])
            continue;
        total++;
        int sp = 0;
        stack[sp++] = s;
        lab[s] = total;
        Box b = { W, H, 0, 0 };
        while (sp) {
            int c = stack[--sp], cx = c % gw, cy = c / gw;
            if (occ[c]) {   // bbox from real text blocks only
                if (cx * B < b.x0) b.x0 = cx * B;
                if (cy * B < b.y0) b.y0 = cy * B;
                if ((cx + 1) * B > b.x1) b.x1 = (cx + 1) * B;
                if ((cy + 1) * B > b.y1) b.y1 = (cy + 1) * B;
            }
            const int dx[4] = { 1, -1, 0, 0 }, dy[4] = { 0, 0, 1, -1 };
            for (int k = 0; k < 4; k++) {
                int nx = cx + dx[k], ny = cy + dy[k];
                if (nx < 0 || ny < 0 || nx >= gw || ny >= gh)
                    continue;
                int ni = ny * gw + nx;
                if (grown[ni] && !lab[ni]) {
                    lab[ni] = total;
                    stack[sp++] = ni;
                }
            }
        }
        if (b.x1 <= b.x0)
            continue;
        if (b.x1 > W) b.x1 = W;
        if (b.y1 > H) b.y1 = H;
        if (b.x0 < all.x0) all.x0 = b.x0;
        if (b.y0 < all.y0) all.y0 = b.y0;
        if (b.x1 > all.x1) all.x1 = b.x1;
        if (b.y1 > all.y1) all.y1 = b.y1;
        if (n < maxn)
            out[n] = b;
        n++;
    }
    free(grown);
    if (n > maxn) {   // too many clusters: one crop around everything
        out[0] = all;
        n = 1;
    }
done:
    free(occ);
    free(lab);
    free(stack);
    return n;
}

// Crop around a cluster: square with context, at least 384 px (or the frame).
static Box crop_for(Box b, int W, int H)
{
    int bw = b.x1 - b.x0, bh = b.y1 - b.y0, big = bw > bh ? bw : bh;
    int margin = big * 3 / 10;
    if (margin < 32)
        margin = 32;
    int s = big + 2 * margin;
    if (s < 384)
        s = 384;
    int cw = s < W ? s : W, ch = s < H ? s : H;
    int cx = (b.x0 + b.x1) / 2 - cw / 2, cy = (b.y0 + b.y1) / 2 - ch / 2;
    if (cx < 0) cx = 0;
    if (cy < 0) cy = 0;
    if (cx + cw > W) cx = W - cw;
    if (cy + ch > H) cy = H - ch;
    Box c = { cx, cy, cx + cw, cy + ch };
    return c;
}

// Resample crop -> 512: box average when shrinking, bilinear when enlarging.
// Mask: a 512 pixel is "fill" if any covered source pixel is a hole.
static void crop_to_512(const uint8_t *px, size_t stride, const uint8_t *hole, int W, Box c,
                        float *img, float *keep)
{
    int cw = c.x1 - c.x0, ch = c.y1 - c.y0;
    for (int j = 0; j < SZ; j++) {
        int ys = c.y0 + (int)((long)j * ch / SZ), ye = c.y0 + (int)((long)(j + 1) * ch / SZ);
        if (ye <= ys) ye = ys + 1;
        float fy = (j + 0.5f) * ch / SZ - 0.5f;
        for (int i = 0; i < SZ; i++) {
            int xs = c.x0 + (int)((long)i * cw / SZ), xe = c.x0 + (int)((long)(i + 1) * cw / SZ);
            if (xe <= xs) xe = xs + 1;
            float *d = img + ((size_t)j * SZ + i) * 3;
            int any_hole = 0;
            for (int y = ys; y < ye; y++)
                for (int x = xs; x < xe; x++)
                    any_hole |= hole[(size_t)y * W + x];
            keep[(size_t)j * SZ + i] = any_hole ? 0.0f : 1.0f;
            if (cw >= SZ || ch >= SZ) {
                float acc[3] = { 0, 0, 0 };
                int nn = 0;
                for (int y = ys; y < ye; y++)
                    for (int x = xs; x < xe; x++) {
                        const uint8_t *p = px + (size_t)y * stride + (size_t)x * 4;
                        acc[0] += p[0];
                        acc[1] += p[1];
                        acc[2] += p[2];
                        nn++;
                    }
                for (int k = 0; k < 3; k++)
                    d[k] = acc[k] / (255.0f * nn);
            } else {
                float fx = (i + 0.5f) * cw / SZ - 0.5f;
                int x0 = (int)floorf(fx), y0 = (int)floorf(fy);
                float ax = fx - x0, ay = fy - y0;
                int xa = x0 < 0 ? 0 : x0, xb = x0 + 1 >= cw ? cw - 1 : x0 + 1;
                int ya = y0 < 0 ? 0 : y0, yb = y0 + 1 >= ch ? ch - 1 : y0 + 1;
                if (xa >= cw) xa = cw - 1;
                if (ya >= ch) ya = ch - 1;
                const uint8_t *p00 = px + (size_t)(c.y0 + ya) * stride + (size_t)(c.x0 + xa) * 4;
                const uint8_t *p01 = px + (size_t)(c.y0 + ya) * stride + (size_t)(c.x0 + xb) * 4;
                const uint8_t *p10 = px + (size_t)(c.y0 + yb) * stride + (size_t)(c.x0 + xa) * 4;
                const uint8_t *p11 = px + (size_t)(c.y0 + yb) * stride + (size_t)(c.x0 + xb) * 4;
                for (int k = 0; k < 3; k++)
                    d[k] = ((p00[k] * (1 - ax) + p01[k] * ax) * (1 - ay) +
                            (p10[k] * (1 - ax) + p11[k] * ax) * ay) / 255.0f;
            }
        }
    }
}

// Paste MI-GAN output (bilinear from 512) into dst at the hole pixels of crop c.
static void paste_crop(uint8_t *dst, size_t stride, const uint8_t *hole, int W, Box c, const float *y)
{
    int cw = c.x1 - c.x0, ch = c.y1 - c.y0;
    for (int py = c.y0; py < c.y1; py++) {
        float fy = ((py - c.y0) + 0.5f) * SZ / ch - 0.5f;
        int y0 = (int)floorf(fy);
        float ay = fy - y0;
        int ya = y0 < 0 ? 0 : (y0 >= SZ ? SZ - 1 : y0), yb = y0 + 1 >= SZ ? SZ - 1 : (y0 + 1 < 0 ? 0 : y0 + 1);
        for (int px = c.x0; px < c.x1; px++) {
            if (!hole[(size_t)py * W + px])
                continue;
            float fx = ((px - c.x0) + 0.5f) * SZ / cw - 0.5f;
            int x0 = (int)floorf(fx);
            float ax = fx - x0;
            int xa = x0 < 0 ? 0 : (x0 >= SZ ? SZ - 1 : x0), xb = x0 + 1 >= SZ ? SZ - 1 : (x0 + 1 < 0 ? 0 : x0 + 1);
            uint8_t *d = dst + (size_t)py * stride + (size_t)px * 4;
            for (int k = 0; k < 3; k++) {
                float v = (clamp01(y[((size_t)ya * SZ + xa) * 3 + k]) * (1 - ax) +
                           clamp01(y[((size_t)ya * SZ + xb) * 3 + k]) * ax) * (1 - ay) +
                          (clamp01(y[((size_t)yb * SZ + xa) * 3 + k]) * (1 - ax) +
                           clamp01(y[((size_t)yb * SZ + xb) * 3 + k]) * ax) * ay;
                d[k] = (uint8_t)(v * 255.0f + 0.5f);
            }
            d[3] = 255;
        }
    }
}

// Full-resolution path; on success g_full_result holds the finished frame.
static void full_res_locked(JNIEnv *env)
{
    if (!g_full_img || !g_full_mask)
        return;
    AndroidBitmapInfo mi, ii, ri;
    if (AndroidBitmap_getInfo(env, g_full_img, &ii) != ANDROID_BITMAP_RESULT_SUCCESS ||
        AndroidBitmap_getInfo(env, g_full_mask, &mi) != ANDROID_BITMAP_RESULT_SUCCESS ||
        ii.width != mi.width || ii.height != mi.height || ii.width < 16 || ii.height < 16)
        return;
    int W = ii.width, H = ii.height;
    double t0 = now_ms();
    jobject res = new_bitmap(env, W, H);
    if (!res)
        return;
    uint8_t *hole = malloc((size_t)W * H);
    float *img = malloc((size_t)NPIX * 3 * sizeof(float));
    float *keep = malloc((size_t)NPIX * sizeof(float));
    uint8_t *mp = NULL, *ip = NULL, *rp = NULL;
    int ok = 0, ncrop = 0;
    double infer = 0;
    if (!hole || !img || !keep)
        goto out;
    if (!(mp = lock_any(env, g_full_mask, &mi)) || !(ip = lock_any(env, g_full_img, &ii)) ||
        !(rp = lock_any(env, res, &ri)))
        goto out;
    DUMP("mask", mp, W, H, mi.stride);
    DUMP("image", ip, W, H, ii.stride);
    size_t holes = 0;
    for (int y = 0; y < H; y++)
        for (int x = 0; x < W; x++) {
            uint8_t v = is_hole_px(mp + (size_t)y * mi.stride + (size_t)x * 4);
            hole[(size_t)y * W + x] = v;
            holes += v;
        }
    if (!holes)
        goto out;
    size_t refined = 0;
    int nbox = box_to_hole(ip, ii.stride, W, H, hole, &refined);
    if (nbox < 0 || !refined)
        goto out;
    for (int y = 0; y < H; y++)
        memcpy(rp + (size_t)y * ri.stride, ip + (size_t)y * ii.stride, (size_t)W * 4);
    Box cl[MAX_CROPS];
    ncrop = find_clusters(hole, W, H, cl, MAX_CROPS);
    for (int k = 0; k < ncrop; k++) {
        Box c = crop_for(cl[k], W, H);
        crop_to_512(ip, ii.stride, hole, W, c, img, keep);
        double ms;
        const float *y = run_model(img, keep, &ms);
        if (!y)
            goto out;
        infer += ms;
        paste_crop(rp, ri.stride, hole, W, c, y);
        LOGI("crop %d: [%d,%d %dx%d] text [%d,%d %dx%d] %.0f ms", k, c.x0, c.y0, c.x1 - c.x0, c.y1 - c.y0,
             cl[k].x0, cl[k].y0, cl[k].x1 - cl[k].x0, cl[k].y1 - cl[k].y0, ms);
    }
    ok = ncrop > 0;
    DUMP("result", rp, W, H, ri.stride);
#ifdef SDTR_DEBUG_DUMP
    g_dump_n++;
#endif
    LOGI("full-res %dx%d: %d box(es) %zu px -> %zu glyph px, %d crop(s), infer %.0f ms, total %.0f ms",
         W, H, nbox, holes, refined, ncrop, infer, now_ms() - t0);
out:
    if (rp) AndroidBitmap_unlockPixels(env, res);
    if (ip) AndroidBitmap_unlockPixels(env, g_full_img);
    if (mp) AndroidBitmap_unlockPixels(env, g_full_mask);
    free(hole);
    free(img);
    free(keep);
    if (ok)
        g_full_result = (*env)->NewGlobalRef(env, res);
    (*env)->DeleteLocalRef(env, res);
}

// ---------------------------------------------------------------- JNI

JNIEXPORT jboolean JNICALL
Java_com_samsung_sdtrinpainting_JNI_createSnapSession(JNIEnv *env, jclass clazz, jstring jpath, jboolean unused)
{
    (void)clazz;
    (void)unused;
    char path[512];
    const char *given = jpath ? (*env)->GetStringUTFChars(env, jpath, NULL) : NULL;
    int ok = resolve_model(given, path, sizeof(path));
    if (given)
        (*env)->ReleaseStringUTFChars(env, jpath, given);
    if (!ok) {
        LOGE("model not found or not TFLite: %s", path);
        return JNI_FALSE;
    }

    pthread_mutex_lock(&g_lock);
    jboolean ret = JNI_FALSE;
    if (!load_tflite())
        goto out;
    destroy_locked();
    double t0 = now_ms();
    g_model = tfl.ModelCreateFromFile(path);
    if (!g_model) {
        LOGE("TfLiteModelCreateFromFile failed: %s", path);
        goto out;
    }
    for (int attempt = 0; attempt < 2 && !g_interp; attempt++) {
        TfLiteInterpreterOptions *opt = tfl.OptionsCreate();
        tfl.OptionsSetNumThreads(opt, NUM_THREADS);
        if (attempt == 0) {   // XNNPACK FP16; plain CPU kernels as fallback
            XnnOptions xo = tfl.XnnOptionsDefault();
            xo.num_threads = NUM_THREADS;
            xo.flags |= XNN_FLAG_FORCE_FP16;
            g_xnn = tfl.XnnCreate(&xo);
            if (g_xnn)
                tfl.OptionsAddDelegate(opt, g_xnn);
        }
        g_interp = tfl.InterpreterCreate(g_model, opt);
        tfl.OptionsDelete(opt);
        if (g_interp && tfl.AllocateTensors(g_interp) != 0) {
            tfl.InterpreterDelete(g_interp);
            g_interp = NULL;
        }
        if (!g_interp && g_xnn) {
            LOGE("XNNPACK interpreter failed, retrying without delegate");
            tfl.XnnDelete(g_xnn);
            g_xnn = NULL;
        }
    }
    if (!g_interp) {
        LOGE("interpreter create/allocate failed");
        destroy_locked();
        goto out;
    }
    TfLiteTensor *in = tfl.GetInputTensor(g_interp, 0);
    const TfLiteTensor *o = tfl.GetOutputTensor(g_interp, 0);
    if (tfl.TensorByteSize(in) != (size_t)NPIX * 4 * 4 || tfl.TensorByteSize(o) != (size_t)NPIX * 3 * 4) {
        LOGE("unexpected tensor sizes in=%zu out=%zu", tfl.TensorByteSize(in), tfl.TensorByteSize(o));
        destroy_locked();
        goto out;
    }
    LOGI("MI-GAN v3 session ready (%s, %d threads, %s, %.0f ms)", path, NUM_THREADS,
         g_xnn ? "XNNPACK fp16" : "builtin cpu", now_ms() - t0);
    ret = JNI_TRUE;
out:
    pthread_mutex_unlock(&g_lock);
    return ret;
}

JNIEXPORT void JNICALL
Java_com_samsung_sdtrinpainting_JNI_destroySnapSession(JNIEnv *env, jclass clazz)
{
    (void)clazz;
    pthread_mutex_lock(&g_lock);
    destroy_locked();
    release_refs_locked(env);
    pthread_mutex_unlock(&g_lock);
    LOGI("session destroyed");
}

JNIEXPORT jboolean JNICALL
Java_com_samsung_sdtrinpainting_JNI_isSessionInitialized(JNIEnv *env, jclass clazz)
{
    (void)env;
    (void)clazz;
    pthread_mutex_lock(&g_lock);
    jboolean r = g_interp ? JNI_TRUE : JNI_FALSE;
    pthread_mutex_unlock(&g_lock);
    return r;
}

JNIEXPORT jboolean JNICALL
Java_com_samsung_sdtrinpainting_JNI_preprocessImage(JNIEnv *env, jclass clazz, jobject bmp, jobject buf)
{
    (void)clazz;
    AndroidBitmapInfo info;
    float *dst = direct(env, buf, (jlong)NPIX * 3 * 4);
    if (!dst)
        return JNI_FALSE;
    uint8_t *px = lock_512(env, bmp, &info);
    if (!px)
        return JNI_FALSE;
    for (uint32_t y = 0; y < SZ; y++) {
        const uint8_t *row = px + (size_t)y * info.stride;
        for (uint32_t x = 0; x < SZ; x++) {
            const uint8_t *p = row + x * 4;   // R,G,B,A (alpha 255 for photos)
            float *d = dst + ((size_t)y * SZ + x) * 3;
            d[0] = p[0] * (1.0f / 255.0f);
            d[1] = p[1] * (1.0f / 255.0f);
            d[2] = p[2] * (1.0f / 255.0f);
        }
    }
    AndroidBitmap_unlockPixels(env, bmp);
    return JNI_TRUE;
}

JNIEXPORT jboolean JNICALL
Java_com_samsung_sdtrinpainting_JNI_preprocessMask(JNIEnv *env, jclass clazz, jobject bmp, jobject buf)
{
    (void)clazz;
    AndroidBitmapInfo info;
    float *dst = direct(env, buf, (jlong)NPIX * 4);
    if (!dst)
        return JNI_FALSE;
    uint8_t *hole = malloc(NPIX);   // 256 KB: keep it off the binder thread stack
    if (!hole)
        return JNI_FALSE;
    uint8_t *px = lock_512(env, bmp, &info);
    if (!px) {
        free(hole);
        return JNI_FALSE;
    }
    for (uint32_t y = 0; y < SZ; y++)
        for (uint32_t x = 0; x < SZ; x++)
            hole[(size_t)y * SZ + x] = is_hole_px(px + (size_t)y * info.stride + x * 4);
    AndroidBitmap_unlockPixels(env, bmp);
    size_t holes = 0;
    for (size_t i = 0; i < NPIX; i++) {
        dst[i] = hole[i] ? 0.0f : 1.0f;
        holes += hole[i];
    }
    free(hole);
    LOGI("mask512: %zu/%d box pixels", holes, NPIX);
    return JNI_TRUE;
}

static jobject scaled(JNIEnv *env, jobject src, jint w, jint h, jint filter)
{
    jclass bc = (*env)->FindClass(env, "android/graphics/Bitmap");
    if (!bc)
        return NULL;
    jmethodID m = (*env)->GetStaticMethodID(env, bc, "createScaledBitmap",
                                            "(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;");
    if (!m)
        return NULL;
    jobject r = (*env)->CallStaticObjectMethod(env, bc, m, src, w, h, filter ? JNI_TRUE : JNI_FALSE);
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionDescribe(env);
        (*env)->ExceptionClear(env);
        return NULL;
    }
    return r;
}

JNIEXPORT jobject JNICALL
Java_com_samsung_sdtrinpainting_JNI_resizeBitmap(JNIEnv *env, jclass clazz, jobject src, jint w, jint h, jint filter)
{
    (void)clazz;
    if (!src || w <= 0 || h <= 0)
        return NULL;
    pthread_mutex_lock(&g_lock);
    if (g_out512 && (*env)->IsSameObject(env, src, g_out512)) {
        // Final upscale of our 512 output: hand back the full-resolution frame.
        jobject r = NULL;
        if (g_full_result) {
            AndroidBitmapInfo info;
            if (AndroidBitmap_getInfo(env, g_full_result, &info) == ANDROID_BITMAP_RESULT_SUCCESS &&
                (jint)info.width == w && (jint)info.height == h)
                r = (*env)->NewLocalRef(env, g_full_result);
            else
                LOGE("full-res result size mismatch, falling back to 512 upscale");
        }
        release_refs_locked(env);
        pthread_mutex_unlock(&g_lock);
        return r ? r : scaled(env, src, w, h, filter);
    }
    if (w == SZ && h == SZ) {
        jobject *slot = filter ? &g_full_img : &g_full_mask;
        if (!filter)   // the mask comes first: start a new request
            release_refs_locked(env);
        else if (*slot)
            (*env)->DeleteGlobalRef(env, *slot);
        *slot = (*env)->NewGlobalRef(env, src);
    }
    pthread_mutex_unlock(&g_lock);
    return scaled(env, src, w, h, filter);
}

JNIEXPORT jboolean JNICALL
Java_com_samsung_sdtrinpainting_JNI_runInferenceBuffer(JNIEnv *env, jclass clazz, jobject imgBuf, jobject maskBuf, jobject out)
{
    (void)clazz;
    float *img = direct(env, imgBuf, (jlong)NPIX * 3 * 4);
    float *msk = direct(env, maskBuf, (jlong)NPIX * 4);
    if (!img || !msk)
        return JNI_FALSE;

    pthread_mutex_lock(&g_lock);
    if (!g_interp) {
        pthread_mutex_unlock(&g_lock);
        LOGE("runInferenceBuffer before createSnapSession");
        return JNI_FALSE;
    }
    // Preferred: full-resolution crops (kept for the final resizeBitmap call).
    full_res_locked(env);

    // Always fill the 512 output too (fallback if the full-res frame is not used).
    double ms = 0;
    const float *y = NULL;
    if (!g_full_result) {   // 512 fallback: refine the boxes with the 512 image too
        uint8_t *rgba = malloc((size_t)NPIX * 4), *hm = malloc(NPIX);
        size_t refined = 0;
        if (rgba && hm) {
            for (size_t i = 0; i < NPIX; i++) {
                for (int k = 0; k < 3; k++)
                    rgba[i * 4 + k] = (uint8_t)(clamp01(img[i * 3 + k]) * 255.0f + 0.5f);
                rgba[i * 4 + 3] = 255;
                hm[i] = msk[i] < 0.5f;
            }
            if (box_to_hole(rgba, (size_t)SZ * 4, SZ, SZ, hm, &refined) >= 0 && refined)
                for (size_t i = 0; i < NPIX; i++)
                    msk[i] = hm[i] ? 0.0f : 1.0f;
            LOGI("512 fallback: %zu glyph px after refinement", refined);
        }
        free(rgba);
        free(hm);
    }
    if (!g_full_result && !(y = run_model(img, msk, &ms))) {
        pthread_mutex_unlock(&g_lock);
        return JNI_FALSE;
    }
    AndroidBitmapInfo info;
    uint8_t *px = lock_512(env, out, &info);
    if (!px) {
        pthread_mutex_unlock(&g_lock);
        return JNI_FALSE;
    }
    AndroidBitmapInfo fi;
    uint8_t *fp = g_full_result ? lock_any(env, g_full_result, &fi) : NULL;
    if (fp) {   // 512 view of the full-res result (box average), in case the caller uses it
        for (uint32_t r = 0; r < SZ; r++) {
            uint32_t ys = r * fi.height / SZ, ye = (r + 1) * fi.height / SZ;
            if (ye <= ys) ye = ys + 1;
            for (uint32_t c = 0; c < SZ; c++) {
                uint32_t xs = c * fi.width / SZ, xe = (c + 1) * fi.width / SZ, acc[3] = { 0, 0, 0 }, nn = 0;
                if (xe <= xs) xe = xs + 1;
                for (uint32_t yy = ys; yy < ye; yy++)
                    for (uint32_t xx = xs; xx < xe; xx++) {
                        const uint8_t *q = fp + (size_t)yy * fi.stride + (size_t)xx * 4;
                        acc[0] += q[0];
                        acc[1] += q[1];
                        acc[2] += q[2];
                        nn++;
                    }
                uint8_t *p = px + (size_t)r * info.stride + c * 4;
                for (int k = 0; k < 3; k++)
                    p[k] = (uint8_t)((acc[k] + nn / 2) / nn);
                p[3] = 255;
            }
        }
        AndroidBitmap_unlockPixels(env, g_full_result);
    } else for (uint32_t r = 0; r < SZ; r++) {
        uint8_t *row = px + (size_t)r * info.stride;
        for (uint32_t c = 0; c < SZ; c++) {
            size_t i = (size_t)r * SZ + c;
            float m = msk[i];
            uint8_t *p = row + c * 4;
            for (int k = 0; k < 3; k++) {
                float v = y ? img[i * 3 + k] * m + clamp01(y[i * 3 + k]) * (1.0f - m) : img[i * 3 + k];
                p[k] = (uint8_t)(v * 255.0f + 0.5f);
            }
            p[3] = 255;
        }
    }
    AndroidBitmap_unlockPixels(env, out);
    if (g_out512)
        (*env)->DeleteGlobalRef(env, g_out512);
    g_out512 = (*env)->NewGlobalRef(env, out);
    pthread_mutex_unlock(&g_lock);
    if (y)
        LOGI("MI-GAN 512 inpaint %.0f ms", ms);
    return JNI_TRUE;
}
