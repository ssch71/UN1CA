#!/usr/bin/env python3
# simulate_ic.py <modeldir> <out.jpg> <img>...  : replicate DocIC::execute data flow (single tile)
import sys, cv2, numpy as np, tensorflow as tf
mdir, out, imgs = sys.argv[1], sys.argv[2], sys.argv[3:]
def run(name, x):
    it = tf.lite.Interpreter(model_path=f"{mdir}/DocIC_{name}_v100_FP32_SM8550.tflite"); it.allocate_tensors()
    i, o = it.get_input_details()[0], it.get_output_details()[0]
    assert i["name"] == "input" and o["name"] == "output", (i["name"], o["name"])
    it.set_tensor(i["index"], x.astype(np.float32)); it.invoke(); return it.get_tensor(o["index"])
def s2d(a):          # FUN_001114c8: ch*4 + dy*2 + dx
    h, w, c = a.shape; r = a.reshape(h//2, 2, w//2, 2, c)          # y,dy,x,dx,c
    return r.transpose(0, 2, 4, 1, 3).reshape(h//2, w//2, c*4)
def d2s(a, c):       # FUN_00111694: ch*4 + dx*2 + dy
    h, w, _ = a.shape; r = a.reshape(h, w, c, 2, 2)                # y,x,c,dx,dy
    return r.transpose(0, 4, 1, 3, 2).reshape(h*2, w*2, c)
rows = []
for f in imgs:
    bgr = cv2.imread(f); H, W = bgr.shape[:2]; img = bgr.astype(np.float32)
    g_in = cv2.resize(img, (512, 512)) / 255.0
    gv = run("Global", g_in[None])[0].reshape(-1)
    m = run("Mask", s2d(g_in)[None])[0]
    mask = np.clip(d2s(m, 1)[..., 0], 0, 1)
    plane = np.zeros((512, 512), np.float32); plane.reshape(-1)[:128] = gv
    t = cv2.resize(img, (1024, 1024)) / 255.0; tm = cv2.resize(mask, (1024, 1024))[..., None]
    x = np.concatenate([s2d(t), s2d(tm), plane[..., None]], 2)
    res = d2s(run("Local", x[None])[0], 3)
    res = cv2.resize(res, (W, H))
    o = np.clip(img + 0.9 * res * 255.0, 0, 255).astype(np.uint8)
    print(f, "white point", np.round(gv[:3], 3), "mask", mask.min(), mask.max())
    rows.append(cv2.hconcat([bgr, o]))
w = max(r.shape[1] for r in rows)
cv2.imwrite(out, cv2.vconcat([cv2.resize(r, (w, int(r.shape[0] * w / r.shape[1]))) for r in rows]))
