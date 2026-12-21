/*
 * Copyright (c) 2026 Rezoss
 * SPDX-License-Identifier: GPL-3.0-or-later
 */
package io.mesalabs.unica;

import android.app.Application;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.database.Cursor;
import android.net.Uri;
import android.os.SystemProperties;
import android.util.Base64;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.List;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Bixby "Create wake-up phrase" (custom wake-up) for every Bixby language and country.
 *
 * Samsung deploys the custom wake-up models only for en-US / ko-KR / zh-CN and only
 * for S24 and newer, and provisions the Labs entry per country. The wake-up engine
 * runs the custom phrase in its own language (en-US) whatever Bixby's language is.
 *
 * com.samsung.android.bixby.wakeup: copies the en-US models shipped in
 *   /system/etc/unica/bixby_custom_wakeup into files/custom (plain Java, no hooks).
 * com.samsung.android.bixby.agent: LSPlant hooks, each found by a unique string:
 *   A "isHwCustomWakeupSupported"       static (Context, Locale)Z: also accept en-US
 *   B "changeToFallbackWakeupPhrase - " static (Context, X)V: keep "custom" on language change
 *   E "provision_labs_features"         ()String: labs_custom_wakeup status "Labs"
 * A hook whose match is not unique is skipped; the others still install.
 * Runtime switch: persist.sys.unica.bixby_custom_wakeup=false.
 */
public final class BixbyWakeupHooks {
    private static final String TAG = "UnicaBixbyCW";
    private static final String AGENT = "com.samsung.android.bixby.agent";
    private static final String WAKEUP = "com.samsung.android.bixby.wakeup";
    private static final String PROP = "persist.sys.unica.bixby_custom_wakeup";
    private static final String MODELS = "/system/etc/unica/bixby_custom_wakeup";
    private static final String CACHE = "unica_bixby_cw.cache";
    /** Bump when finders or filters change, to invalidate caches. */
    private static final int SCAN_VERSION = 1;

    private static final String ENGINE_LOCALE = "en-US";
    private static final String LABS_FEATURE = "labs_custom_wakeup";
    private static final String KEYWORD_URI = "content://com.samsung.android.voicewakeup.setting.provider/keywordType";

    private static final int HOOK_SUPPORT = 0;
    private static final int HOOK_FALLBACK = 1;
    private static final int HOOK_LABS = 2;
    private static final String[] HOOK_IDS = {"A", "B", "E"};
    private static final String[] NEEDLES = {
            "isHwCustomWakeupSupported",
            "changeToFallbackWakeupPhrase - ",
            "provision_labs_features",
    };

    private static boolean sDone;

    private final int mKind;
    private volatile Method mBackup;
    private boolean mReported;

    private BixbyWakeupHooks(int kind) { mKind = kind; }

    /** Called from Instrumentation.newApplication(ClassLoader, String, Context). */
    public static void onNewApplication(Context context) {
        try {
            if (sDone || context == null) return;
            String process = Application.getProcessName();
            boolean agent = AGENT.equals(process);
            boolean wakeup = WAKEUP.equals(process);
            if (!agent && !wakeup) return;
            if (!process.equals(context.getPackageName())) return;
            sDone = true;
            if (!SystemProperties.getBoolean(PROP, true)) {
                Log.i(TAG, "disabled by " + PROP);
                return;
            }
            if (wakeup) {
                startThread("seed", () -> seedModels(context));
            } else {
                installAgentHooks(context);
            }
        } catch (Throwable t) {
            Log.w(TAG, "initialization failed: " + t);
        }
    }

    private static void startThread(String name, Runnable r) {
        Thread t = new Thread(() -> {
            try {
                r.run();
            } catch (Throwable e) {
                Log.w(TAG, name + " failed: " + e);
            }
        }, "UnicaBixbyCW-" + name);
        t.setDaemon(true);
        t.start();
    }

    // ------------------------------------------------------------ seeding

    /**
     * Unzips each manifest entry into files/custom/<locale>/<resource>/<type>/<version>/
     * unless that version, or a newer one the app downloaded itself, is already there.
     */
    static void seedModels(Context context) {
        File root = new File(MODELS);
        File manifest = new File(root, "manifest.json");
        if (!manifest.isFile()) {
            Log.w(TAG, "no " + manifest);
            return;
        }
        JSONArray entries;
        try {
            entries = new JSONObject(new String(readFile(manifest), StandardCharsets.UTF_8))
                    .getJSONArray("entries");
        } catch (Throwable t) {
            Log.w(TAG, "bad manifest: " + t);
            return;
        }
        File custom = new File(context.getFilesDir(), "custom");
        int seeded = 0, present = 0, failed = 0;
        for (int i = 0; i < entries.length(); i++) {
            try {
                JSONObject e = entries.getJSONObject(i);
                String locale = safeName(e.getString("locale"));
                String resource = safeName(e.getString("resource"));
                String type = safeName(e.getString("type"));
                String version = e.getString("version");
                if (!version.matches("\\d+\\.\\d+\\.\\d+")) throw new IllegalArgumentException(version);
                File typeDir = new File(custom, locale + "/" + resource + "/" + type);
                if (hasVersionAtLeast(typeDir, version)) {
                    present++;
                    continue;
                }
                File zip = new File(root, e.getString("file"));
                if (!zip.getCanonicalPath().startsWith(root.getCanonicalPath() + "/")) {
                    throw new SecurityException("zip outside " + MODELS);
                }
                if (!e.getString("md5").equals(md5Base64(zip))) {
                    throw new SecurityException("md5 mismatch " + zip);
                }
                File tmp = new File(typeDir, ".unica_tmp_" + version);
                deleteTree(tmp);
                if (!tmp.mkdirs()) throw new IllegalStateException("mkdir " + tmp);
                unzip(zip, tmp);
                File dest = new File(typeDir, version);
                if (dest.exists()) deleteTree(dest); // incomplete leftover of an older run
                if (!tmp.renameTo(dest)) throw new IllegalStateException("rename " + dest);
                seeded++;
                Log.i(TAG, "seeded " + locale + "/" + resource + "/" + type + "/" + version);
            } catch (Throwable t) {
                failed++;
                Log.w(TAG, "seed entry " + i + " failed: " + t);
            }
        }
        Log.i(TAG, "models: seeded=" + seeded + " present=" + present + " failed=" + failed);
    }

    private static String safeName(String s) {
        if (s.isEmpty() || s.startsWith(".") || s.indexOf('/') >= 0) throw new IllegalArgumentException(s);
        return s;
    }

    /** True when typeDir holds a complete version directory >= version. */
    private static boolean hasVersionAtLeast(File typeDir, String version) {
        String[] names = typeDir.list();
        if (names == null) return false;
        for (String n : names) {
            if (!n.matches("\\d+\\.\\d+\\.\\d+")) continue;
            String[] have = n.split("\\.");
            String[] want = version.split("\\.");
            int cmp = 0;
            for (int i = 0; i < 3 && cmp == 0; i++) {
                cmp = Integer.compare(Integer.parseInt(have[i]), Integer.parseInt(want[i]));
            }
            String[] content = new File(typeDir, n).list();
            if (cmp >= 0 && content != null && content.length > 0) return true;
        }
        return false;
    }

    private static void unzip(File zip, File dest) throws Exception {
        String base = dest.getCanonicalPath() + "/";
        byte[] buf = new byte[1 << 16];
        try (ZipFile z = new ZipFile(zip)) {
            Enumeration<? extends ZipEntry> en = z.entries();
            while (en.hasMoreElements()) {
                ZipEntry ze = en.nextElement();
                File out = new File(dest, ze.getName());
                if (!out.getCanonicalPath().startsWith(base)) throw new SecurityException(ze.getName());
                if (ze.isDirectory()) {
                    out.mkdirs();
                    continue;
                }
                out.getParentFile().mkdirs();
                try (InputStream in = z.getInputStream(ze); FileOutputStream os = new FileOutputStream(out)) {
                    int n;
                    while ((n = in.read(buf)) > 0) os.write(buf, 0, n);
                    os.getFD().sync();
                }
            }
        }
    }

    private static void deleteTree(File f) {
        File[] children = f.listFiles();
        if (children != null) for (File c : children) deleteTree(c);
        f.delete();
    }

    private static String md5Base64(File f) throws Exception {
        MessageDigest md = MessageDigest.getInstance("MD5");
        byte[] buf = new byte[1 << 16];
        try (FileInputStream in = new FileInputStream(f)) {
            int n;
            while ((n = in.read(buf)) > 0) md.update(buf, 0, n);
        }
        return Base64.encodeToString(md.digest(), Base64.NO_WRAP);
    }

    // -------------------------------------------------------- agent hooks

    private static void installAgentHooks(Context context) throws Throwable {
        ApplicationInfo ai = context.getApplicationInfo();
        File apk = new File(ai.sourceDir);
        String key = SCAN_VERSION + ":" + apk.getPath() + ":" + apk.length() + ":" + apk.lastModified();
        File cache = new File(context.getCacheDir(), CACHE);
        String[][] cached = readCache(cache, key);
        if (cached != null) {
            install(context, cached, cache, true);
            return;
        }
        // First start after install/update: scan off the main thread.
        startThread("scan", () -> {
            try {
                long start = System.currentTimeMillis();
                String[][] found = scan(apk);
                Log.i(TAG, "scan " + (System.currentTimeMillis() - start) + " ms");
                writeCache(cache, key, found);
                install(context, found, cache, false);
            } catch (Throwable t) {
                Log.w(TAG, "scan failed: " + t);
            }
        });
    }

    private static void install(Context context, String[][] targets, File cache, boolean fromCache)
            throws Throwable {
        ClassLoader loader = context.getClassLoader();
        Method callback = BixbyWakeupHooks.class.getDeclaredMethod("callback", Object[].class);
        boolean loaded = false;
        int ok = 0;
        for (int kind = 0; kind < HOOK_IDS.length; kind++) {
            String[] t = targets[kind];
            if (t == null) {
                Log.w(TAG, "hook " + HOOK_IDS[kind] + ": no unique target; skipped");
                continue;
            }
            try {
                Method target = resolve(loader, t[0], t[1], t[2]);
                if (target == null || !shapeOk(kind, target)) {
                    Log.w(TAG, "hook " + HOOK_IDS[kind] + ": " + t[0] + "." + t[1] + t[2] + " not usable; skipped");
                    if (fromCache) cache.delete();
                    continue;
                }
                if (!loaded) {
                    System.loadLibrary("unica_bixby");
                    loaded = true;
                }
                BixbyWakeupHooks hooker = new BixbyWakeupHooks(kind);
                Method backup = nativeHook(target, hooker, callback);
                if (backup == null) {
                    Log.w(TAG, "hook " + HOOK_IDS[kind] + ": LSPlant failed for " + t[0] + "." + t[1]);
                    if (fromCache) cache.delete();
                    continue;
                }
                backup.setAccessible(true);
                hooker.mBackup = backup;
                ok++;
                Log.i(TAG, "hook " + HOOK_IDS[kind] + " installed " + t[0] + "." + t[1] + t[2]
                        + (fromCache ? " (cached)" : ""));
            } catch (Throwable e) {
                Log.w(TAG, "hook " + HOOK_IDS[kind] + " failed: " + e);
            }
        }
        Log.i(TAG, "agent hooks installed " + ok + "/" + HOOK_IDS.length);
    }

    private static boolean shapeOk(int kind, Method m) {
        boolean isStatic = Modifier.isStatic(m.getModifiers());
        Class<?>[] p = m.getParameterTypes();
        switch (kind) {
            case HOOK_SUPPORT:
                return isStatic && m.getReturnType() == boolean.class && p.length == 2
                        && p[0] == Context.class && p[1] == Locale.class;
            case HOOK_FALLBACK:
                return isStatic && m.getReturnType() == void.class && p.length == 2
                        && p[0] == Context.class && !p[1].isPrimitive();
            case HOOK_LABS:
                return !isStatic && m.getReturnType() == String.class && p.length == 0
                        && contractField(m.getDeclaringClass()) != null;
            default:
                return false;
        }
    }

    /** Descriptor filter used while scanning, before classes are loaded. */
    private static boolean descOk(int kind, String desc, boolean isStatic) {
        switch (kind) {
            case HOOK_SUPPORT:
                return isStatic && desc.equals("(Landroid/content/Context;Ljava/util/Locale;)Z");
            case HOOK_FALLBACK:
                return isStatic && desc.startsWith("(Landroid/content/Context;L") && desc.endsWith(";)V")
                        && desc.indexOf(';', "(Landroid/content/Context;L".length()) == desc.length() - 3;
            case HOOK_LABS:
                return !isStatic && desc.equals("()Ljava/lang/String;");
            default:
                return false;
        }
    }

    /** LSPlant callback. Static targets: args are the parameters; instance: args[0] is this. */
    public Object callback(Object[] args) throws Throwable {
        Method backup = mBackup;
        for (int i = 0; backup == null && i < 200; i++) { // hook raced its own installation
            Thread.sleep(5);
            backup = mBackup;
        }
        if (backup == null) throw new IllegalStateException("UnicaBixbyCW backup not ready");
        switch (mKind) {
            case HOOK_SUPPORT: {
                Object r = invoke(backup, null, args);
                if (Boolean.TRUE.equals(r)) return r;
                Locale locale = (Locale) args[1];
                if (locale == null || ENGINE_LOCALE.equals(locale.toLanguageTag())) return r;
                Object en = invoke(backup, null, new Object[] {args[0], Locale.forLanguageTag(ENGINE_LOCALE)});
                if (Boolean.TRUE.equals(en)) report("custom wake-up supported for " + locale.toLanguageTag()
                        + " via " + ENGINE_LOCALE);
                return en;
            }
            case HOOK_FALLBACK: {
                if ("custom".equals(keywordType((Context) args[0]))) {
                    Log.i(TAG, "language changed: keeping custom wake-up phrase");
                    return null;
                }
                return invoke(backup, null, args);
            }
            case HOOK_LABS: {
                Object self = args[0];
                Object r = invoke(backup, self, new Object[0]);
                if ((r == null || "Na".equals(r)) && LABS_FEATURE.equals(contractOf(self))) {
                    report("labs_custom_wakeup provisioned as Labs (server: " + r + ")");
                    return "Labs";
                }
                return r;
            }
            default:
                return invoke(backup, args[0], args);
        }
    }

    private void report(String msg) {
        if (mReported) return;
        mReported = true;
        Log.i(TAG, msg);
    }

    private static Object invoke(Method m, Object self, Object[] args) throws Throwable {
        try {
            return m.invoke(self, args);
        } catch (java.lang.reflect.InvocationTargetException e) {
            throw e.getCause() != null ? e.getCause() : e;
        }
    }

    private static String keywordType(Context context) {
        try (Cursor c = context.getContentResolver().query(Uri.parse(KEYWORD_URI), null, null, null, null)) {
            if (c == null || !c.moveToFirst()) return null;
            int idx = c.getColumnIndex("keywordType");
            return idx >= 0 ? c.getString(idx) : null;
        } catch (Throwable t) {
            Log.w(TAG, "keywordType query failed: " + t);
            return null;
        }
    }

    /** The Labs enum's String field that holds the feature id ("labs_custom_wakeup"). */
    private static Field contractField(Class<?> cls) {
        for (Class<?> c = cls; c != null && c != Object.class && c != Enum.class; c = c.getSuperclass()) {
            for (Field f : c.getDeclaredFields()) {
                if (f.getType() != String.class || Modifier.isStatic(f.getModifiers())) continue;
                f.setAccessible(true);
                return f;
            }
        }
        return null;
    }

    private static String contractOf(Object self) {
        try {
            Field f = contractField(self.getClass());
            Object v = f != null ? f.get(self) : null;
            return v instanceof String ? (String) v : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static native Method nativeHook(Method target, Object hooker, Method callback);

    private static Method resolve(ClassLoader loader, String cls, String name, String desc) throws Exception {
        Class<?> c = Class.forName(cls, false, loader);
        for (Method m : c.getDeclaredMethods()) {
            if (m.getName().equals(name) && descriptor(m).equals(desc)) return m;
        }
        return null;
    }

    private static String descriptor(Method m) {
        StringBuilder sb = new StringBuilder("(");
        for (Class<?> p : m.getParameterTypes()) sb.append(typeName(p));
        return sb.append(')').append(typeName(m.getReturnType())).toString();
    }

    private static String typeName(Class<?> c) {
        if (c.isArray()) return c.getName().replace('.', '/');
        if (c == void.class) return "V";
        if (c == boolean.class) return "Z";
        if (c == byte.class) return "B";
        if (c == char.class) return "C";
        if (c == short.class) return "S";
        if (c == int.class) return "I";
        if (c == long.class) return "J";
        if (c == float.class) return "F";
        if (c == double.class) return "D";
        return "L" + c.getName().replace('.', '/') + ";";
    }

    // ---------------------------------------------------------------- cache

    private static String[][] readCache(File cache, String key) {
        try {
            String[] lines = new String(readFile(cache), StandardCharsets.UTF_8).split("\n");
            if (lines.length != HOOK_IDS.length + 1 || !lines[0].equals(key)) return null;
            String[][] out = new String[HOOK_IDS.length][];
            for (int i = 0; i < HOOK_IDS.length; i++) {
                String[] p = lines[i + 1].split("\t");
                if (!p[0].equals(HOOK_IDS[i])) return null;
                out[i] = p.length == 4 ? new String[] {p[1], p[2], p[3]} : null;
            }
            return out;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void writeCache(File cache, String key, String[][] found) {
        StringBuilder sb = new StringBuilder(key);
        for (int i = 0; i < HOOK_IDS.length; i++) {
            sb.append('\n').append(HOOK_IDS[i]);
            if (found[i] != null) sb.append('\t').append(String.join("\t", found[i]));
        }
        try (FileOutputStream out = new FileOutputStream(cache)) {
            out.write(sb.toString().getBytes(StandardCharsets.UTF_8));
        } catch (Throwable t) {
            Log.w(TAG, "cache write failed: " + t.getClass().getName());
        }
    }

    private static byte[] readFile(File f) throws Exception {
        try (FileInputStream in = new FileInputStream(f)) {
            return readAll(in, (int) f.length());
        }
    }

    // ---------------------------------------------------------- dex scanner

    /** Per hook kind: {class, method, descriptor} of the unique match, or null. */
    static String[][] scan(File apk) throws Exception {
        List<List<String[]>> hits = new ArrayList<>();
        for (int i = 0; i < NEEDLES.length; i++) hits.add(new ArrayList<>());
        try (ZipFile zip = new ZipFile(apk)) {
            Enumeration<? extends ZipEntry> entries = zip.entries();
            while (entries.hasMoreElements()) {
                ZipEntry e = entries.nextElement();
                String name = e.getName();
                if (!name.startsWith("classes") || !name.endsWith(".dex") || name.indexOf('/') >= 0) continue;
                byte[] dex;
                try (InputStream in = zip.getInputStream(e)) {
                    dex = readAll(in, (int) Math.max(e.getSize(), 0));
                }
                new Dex(dex).collect(hits);
            }
        }
        String[][] out = new String[NEEDLES.length][];
        for (int k = 0; k < NEEDLES.length; k++) {
            List<String[]> h = hits.get(k);
            if (h.size() == 1) {
                out[k] = h.get(0);
            } else {
                Log.w(TAG, "hook " + HOOK_IDS[k] + ": " + h.size() + " candidates for \"" + NEEDLES[k] + "\"");
            }
        }
        return out;
    }

    private static byte[] readAll(InputStream in, int hint) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream(hint > 0 ? hint : 1 << 20);
        byte[] buf = new byte[1 << 16];
        int n;
        while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        return out.toByteArray();
    }

    private static final class Dex {
        private static final int ACC_STATIC = 0x8;
        private final byte[] d;
        private int pos;

        Dex(byte[] data) { d = data; }

        private int u2(int o) { return (d[o] & 0xff) | (d[o + 1] & 0xff) << 8; }
        private int u4(int o) { return u2(o) | u2(o + 2) << 16; }

        private int uleb() {
            int result = 0, shift = 0, b;
            do {
                b = d[pos++] & 0xff;
                result |= (b & 0x7f) << shift;
                shift += 7;
            } while ((b & 0x80) != 0);
            return result;
        }

        private String string(int idx) {
            int p = u4(u4(0x3c) + idx * 4);
            while ((d[p++] & 0x80) != 0) { /* skip utf16 length */ }
            int end = p;
            while (d[end] != 0) end++;
            return new String(d, p, end - p, StandardCharsets.UTF_8); // MUTF-8; ASCII needles
        }

        private String type(int idx) { return string(u4(u4(0x44) + idx * 4)); }

        private String descriptor(int protoIdx) {
            int proto = u4(0x4c) + protoIdx * 12;
            StringBuilder sb = new StringBuilder("(");
            int params = u4(proto + 8);
            if (params != 0) {
                int n = u4(params);
                for (int i = 0; i < n; i++) sb.append(type(u2(params + 4 + i * 2)));
            }
            return sb.append(')').append(type(u4(proto + 4))).toString();
        }

        /** Adds every method using a needle and passing that hook's descriptor filter. */
        void collect(List<List<String[]>> hits) {
            int strings = u4(0x38);
            int[] targets = new int[NEEDLES.length];
            boolean any = false;
            for (int k = 0; k < NEEDLES.length; k++) {
                targets[k] = find(strings, NEEDLES[k]);
                any |= targets[k] >= 0;
            }
            if (!any) return;
            int methodIds = u4(0x5c);
            int classDefs = u4(0x64), classCount = u4(0x60);
            for (int c = 0; c < classCount; c++) {
                int dataOff = u4(classDefs + c * 32 + 24);
                if (dataOff == 0) continue;
                pos = dataOff;
                int sf = uleb(), inf = uleb(), dm = uleb(), vm = uleb();
                for (int i = 0; i < sf + inf; i++) { uleb(); uleb(); }
                int midx = 0;
                for (int i = 0; i < dm + vm; i++) {
                    if (i == dm) midx = 0;
                    midx += uleb();
                    int access = uleb();
                    int codeOff = uleb();
                    if (codeOff == 0) continue;
                    int used = usesStrings(codeOff, targets);
                    if (used == 0) continue;
                    int m = methodIds + midx * 8;
                    String desc = descriptor(u2(m + 2));
                    boolean isStatic = (access & ACC_STATIC) != 0;
                    for (int k = 0; k < NEEDLES.length; k++) {
                        if ((used & (1 << k)) == 0 || !descOk(k, desc, isStatic)) continue;
                        String cls = type(u2(m));
                        hits.get(k).add(new String[] {
                                cls.substring(1, cls.length() - 1).replace('/', '.'), string(u4(m + 4)), desc});
                    }
                }
            }
        }

        /** Linear search (dex sorts by UTF-16, not by MUTF-8 bytes). */
        private int find(int count, String needle) {
            byte[] want = needle.getBytes(StandardCharsets.UTF_8);
            int ids = u4(0x3c);
            for (int idx = 0; idx < count; idx++) {
                int p = u4(ids + idx * 4);
                while ((d[p++] & 0x80) != 0) { /* skip utf16 length */ }
                int i = 0;
                while (i < want.length && d[p + i] == want[i]) i++;
                if (i == want.length && d[p + i] == 0) return idx;
            }
            return -1;
        }

        /** Bitmask of targets referenced by const-string / const-string/jumbo. */
        private int usesStrings(int codeOff, int[] targets) {
            int size = u4(codeOff + 12);
            int base = codeOff + 16;
            int mask = 0;
            int i = 0;
            while (i < size) {
                int unit = u2(base + i * 2);
                int op = unit & 0xff;
                int s = -1;
                if (op == 0x1a) s = u2(base + i * 2 + 2);
                else if (op == 0x1b) s = u4(base + i * 2 + 2);
                if (s >= 0) {
                    for (int k = 0; k < targets.length; k++) if (targets[k] == s) mask |= 1 << k;
                }
                int w = width(unit, base + i * 2);
                if (w <= 0) return mask;
                i += w;
            }
            return mask;
        }

        /** Instruction width in 16-bit code units (dex format spec). */
        private int width(int unit, int off) {
            int op = unit & 0xff;
            if (op == 0x00) {
                switch (unit) {
                    case 0x0100: return u2(off + 2) * 2 + 4;          // packed-switch payload
                    case 0x0200: return u2(off + 2) * 4 + 2;          // sparse-switch payload
                    case 0x0300: {                                     // fill-array-data payload
                        long n = (long) u2(off + 2) * (u4(off + 4) & 0xffffffffL);
                        return (int) ((n + 1) / 2 + 4);
                    }
                    default: return 1;
                }
            }
            if (op <= 0x01) return 1;
            if (op == 0x02 || op == 0x05 || op == 0x08) return 2;
            if (op == 0x03 || op == 0x06 || op == 0x09) return 3;
            if (op <= 0x12) return 1;
            if (op == 0x13 || op == 0x15 || op == 0x16 || op == 0x19) return 2;
            if (op == 0x14 || op == 0x17) return 3;
            if (op == 0x18) return 5;
            if (op == 0x1a || op == 0x1c) return 2;
            if (op == 0x1b) return 3;
            if (op == 0x1d || op == 0x1e) return 1;
            if (op >= 0x1f && op <= 0x20) return 2;
            if (op == 0x21) return 1;
            if (op == 0x22 || op == 0x23) return 2;
            if (op >= 0x24 && op <= 0x26) return 3;
            if (op == 0x27 || op == 0x28) return 1;
            if (op == 0x29) return 2;
            if (op >= 0x2a && op <= 0x2c) return 3;
            if (op >= 0x2d && op <= 0x3d) return 2;
            if (op >= 0x3e && op <= 0x43) return 1;
            if (op >= 0x44 && op <= 0x6d) return 2;
            if (op >= 0x6e && op <= 0x72) return 3;
            if (op == 0x73) return 1;
            if (op >= 0x74 && op <= 0x78) return 3;
            if (op == 0x79 || op == 0x7a) return 1;
            if (op >= 0x7b && op <= 0x8f) return 1;
            if (op >= 0x90 && op <= 0xaf) return 2;
            if (op >= 0xb0 && op <= 0xcf) return 1;
            if (op >= 0xd0 && op <= 0xe2) return 2;
            if (op >= 0xe3 && op <= 0xf9) return 1;
            if (op == 0xfa || op == 0xfb) return 4;
            if (op == 0xfc || op == 0xfd) return 3;
            return 2; // 0xfe, 0xff
        }
    }
}
