/*
 * Copyright (C) 2026 Rezoss / UN1CA
 * SPDX-License-Identifier: GPL-3.0-or-later
 *
 * Bridges the Store AOD GenUI client (lib 2.1.x, legacy genui.BIND service)
 * to the SmartSuggestions 7.4+ GenUIHostProvider
 * (content://com.samsung.android.smartsuggestions.genui), which replaced the
 * bound service. Used only when the legacy service is absent.
 */
package io.mesalabs.unica.aod;

import android.app.PendingIntent;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.database.ContentObserver;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.util.Log;
import android.widget.RemoteViews;

import com.samsung.android.genui.IGenUICallback;

import java.lang.reflect.Field;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.atomic.AtomicBoolean;

import kotlin.jvm.functions.Function0;

public final class GenUIProviderBridge {
    private static final String TAG = "UnicaGenUIBridge";
    private static final String HOST_PKG = "com.samsung.android.smartsuggestions";
    private static final String AUTHORITY = "com.samsung.android.smartsuggestions.genui";
    private static final String PERMISSION = "com.samsung.android.smartsuggestions.permission.ACCESS_GENUI";
    private static final String LEGACY_ACTION =
            "com.samsung.android.smartsuggestions.feature.aisuggestion.genui.BIND";
    private static final String LIB_VERSION = "2.5.31";

    private static final Map<Object, Session> SESSIONS = new WeakHashMap<>();

    private GenUIProviderBridge() {}

    /** @return true if the bridge took over; false to fall through to the legacy bind. */
    public static boolean bind(Object client, Context context, String key, List<?> channels,
                               Object onConnected) {
        try {
            if (client == null || context == null || key == null || channels == null) {
                return false;
            }
            if (isDisposed(client)) {
                return false;
            }
            Context app = context.getApplicationContext() != null
                    ? context.getApplicationContext() : context;
            PackageManager pm = app.getPackageManager();

            Intent legacy = new Intent(LEGACY_ACTION).setPackage(HOST_PKG);
            List<?> services = pm.queryIntentServices(legacy, 0);
            if (services != null && !services.isEmpty()) {
                return false;
            }
            if (pm.resolveContentProvider(AUTHORITY, 0) == null) {
                Log.w(TAG, "no legacy service and no GenUI host provider");
                return false;
            }
            if (app.checkSelfPermission(PERMISSION) != PackageManager.PERMISSION_GRANTED) {
                Log.w(TAG, "missing " + PERMISSION);
                return false;
            }
            IGenUICallback callback = callbackOf(client);
            if (callback == null) {
                Log.w(TAG, "client callback not found");
                return false;
            }

            ArrayList<String> chans = new ArrayList<>();
            for (Object c : channels) {
                if (c != null) chans.add(c.toString());
            }
            Session session = new Session(app, key, chans, callback);
            Session old;
            synchronized (SESSIONS) {
                old = SESSIONS.put(client, session);
            }
            if (old != null) old.close();
            session.start(onConnected);
            Log.i(TAG, "bridged key=" + key + " channels=" + chans);
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "bind failed", t);
            return false;
        }
    }

    /** @return true if handled by the bridge. */
    public static boolean onAction(Object client, String key, String action) {
        Session s;
        synchronized (SESSIONS) {
            s = SESSIONS.get(client);
        }
        if (s == null || key == null || action == null) return false;
        s.action(key, action);
        return true;
    }

    public static void unbind(Object client) {
        Session s;
        synchronized (SESSIONS) {
            s = SESSIONS.remove(client);
        }
        if (s != null) s.close();
    }

    private static boolean isDisposed(Object client) {
        try {
            Field f = client.getClass().getDeclaredField("disposed");
            f.setAccessible(true);
            Object v = f.get(client);
            return v instanceof AtomicBoolean && ((AtomicBoolean) v).get();
        } catch (Throwable t) {
            return false;
        }
    }

    private static IGenUICallback callbackOf(Object client) {
        try {
            Field f = client.getClass().getDeclaredField("callback");
            f.setAccessible(true);
            Object v = f.get(client);
            return v instanceof IGenUICallback ? (IGenUICallback) v : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static final class Session {
        private final Context context;
        private final ContentResolver resolver;
        private final String key;
        private final ArrayList<String> channels;
        private final IGenUICallback callback;
        private final HandlerThread thread;
        private final Handler handler;
        private final AtomicBoolean closed = new AtomicBoolean(false);
        private final List<ContentObserver> observers = new ArrayList<>();
        private final Map<String, Long> knownSeq = new HashMap<>();
        private final ArrayDeque<Long> seenEvents = new ArrayDeque<>();

        Session(Context context, String key, ArrayList<String> channels, IGenUICallback callback) {
            this.context = context;
            this.resolver = context.getContentResolver();
            this.key = key;
            this.channels = channels;
            this.callback = callback;
            this.thread = new HandlerThread("UnicaGenUIBridge");
            this.thread.start();
            this.handler = new Handler(thread.getLooper());
        }

        void start(final Object onConnected) {
            for (final String ch : channels) {
                register(Uri.parse("content://" + AUTHORITY + "/update/" + ch), () -> fetch(ch));
            }
            register(Uri.parse("content://" + AUTHORITY + "/event/" + key), this::drain);
            handler.post(() -> {
                for (String ch : channels) fetch(ch);
                drain();
                if (onConnected instanceof Function0 && !closed.get()) {
                    new Handler(Looper.getMainLooper()).post(() -> {
                        try {
                            ((Function0<?>) onConnected).invoke();
                        } catch (Throwable t) {
                            Log.e(TAG, "onConnected failed", t);
                        }
                    });
                }
            });
        }

        private void register(Uri uri, final Runnable work) {
            ContentObserver obs = new ContentObserver(handler) {
                @Override
                public void onChange(boolean selfChange) {
                    if (!closed.get()) work.run();
                }
            };
            try {
                // Typed updates notify /update/<channel>/<type>: observe descendants.
                resolver.registerContentObserver(uri, true, obs);
                observers.add(obs);
            } catch (Throwable t) {
                Log.e(TAG, "observe " + uri + " failed", t);
            }
        }

        void action(final String actKey, final String action) {
            handler.post(() -> {
                Bundle extras = new Bundle();
                extras.putString("action", action);
                extras.putStringArrayList("channels", new ArrayList<>(channels));
                call("onAction", actKey, extras);
            });
        }

        void close() {
            if (!closed.compareAndSet(false, true)) return;
            for (ContentObserver o : observers) {
                try {
                    resolver.unregisterContentObserver(o);
                } catch (Throwable ignored) {
                }
            }
            observers.clear();
            thread.quitSafely();
        }

        private Bundle call(String method, String arg, Bundle extras) {
            for (int attempt = 0; attempt < 2 && !closed.get(); attempt++) {
                try {
                    Bundle b = resolver.call(AUTHORITY, method, arg, extras);
                    return b != null ? b : Bundle.EMPTY;
                } catch (Throwable t) {
                    Log.w(TAG, method + " failed [" + attempt + "] " + t);
                    if (attempt == 0) {
                        try {
                            Thread.sleep(1000);
                        } catch (InterruptedException e) {
                            return null;
                        }
                    }
                }
            }
            return null;
        }

        private void fetch(String channel) {
            Bundle extras = new Bundle();
            extras.putString("key", key);
            extras.putString("libVersion", LIB_VERSION);
            Long known = knownSeq.get(channel);
            extras.putLong("knownSeq", known != null ? known : -1L);
            Bundle b = call("getView", channel, extras);
            if (b == null || b.isEmpty() || closed.get()) return;

            long seq = b.getLong("seq", -1L);
            if (seq >= 0) {
                Long prev = knownSeq.put(channel, seq);
                if (prev != null && prev == seq) return;
            }
            String type = b.getString("type");
            String json = b.getString("viewJson");
            Map<String, RemoteViews> rv = null;
            Bundle rvb = b.getBundle("remoteViews");
            if (rvb != null) {
                LinkedHashMap<String, RemoteViews> m = new LinkedHashMap<>();
                for (String k : rvb.keySet()) {
                    RemoteViews v = rvb.getParcelable(k, RemoteViews.class);
                    if (v != null) m.put(k, v);
                }
                if (!m.isEmpty()) rv = m;
            }
            Log.i(TAG, "view [" + channel + "] " + type + " seq[" + seq + "]");
            try {
                if (json != null && rv != null) {
                    callback.updateViewWithRemoteViews(type, json, rv);
                } else {
                    callback.updateView(type, json);
                }
            } catch (Throwable t) {
                Log.e(TAG, "deliver view failed", t);
            }
        }

        private void drain() {
            Bundle extras = new Bundle();
            extras.putLong("sinceSeq", -1L);
            Bundle b = call("drainEvents", key, extras);
            if (b == null || closed.get()) return;
            ArrayList<Bundle> events = b.getParcelableArrayList("events", Bundle.class);
            if (events == null) return;
            for (Bundle e : events) {
                long seq = e.getLong("seq", -1L);
                if (seq >= 0) {
                    if (seenEvents.contains(seq)) continue;
                    seenEvents.addLast(seq);
                    while (seenEvents.size() > 64) seenEvents.removeFirst();
                }
                String uri = e.getString("intentUri");
                PendingIntent pi = e.getParcelable("pendingIntent", PendingIntent.class);
                try {
                    if (pi != null) {
                        callback.requestLaunchPendingIntent(pi);
                    } else if (uri != null && !uri.isEmpty()) {
                        callback.requestLaunchIntent(uri);
                    }
                } catch (Throwable t) {
                    Log.e(TAG, "launch event failed", t);
                }
            }
        }
    }
}
