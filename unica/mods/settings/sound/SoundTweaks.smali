.class public final Lio/mesalabs/unica/sound/SoundTweaks;
.super Landroid/database/ContentObserver;
.source "SoundTweaks.java"


# direct methods
.method private constructor <init>(Landroid/os/Handler;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method private static get(Ljava/lang/String;)Z
    .locals 2

    const/4 v1, 0x0

    :try_start_0
    sget-object v0, @CTX@

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return v1

    :catch_0
    const/4 v1, 0x0

    return v1
.end method

# Report the speaker (0) as an earphone (1), so bands 63/125 are not locked
.method public static path(I)I
    .locals 1

    if-nez p0, :cond_0

    const-string v0, "unica_eq_low_band"

    invoke-static {v0}, Lio/mesalabs/unica/sound/SoundTweaks;->get(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    :cond_0
    return p0
.end method

# Used for the concert hall state and the SoundAlive master switch it needs
.method public static concert(I)I
    .locals 1

    if-nez p0, :cond_0

    const-string v0, "unica_concert_hall"

    invoke-static {v0}, Lio/mesalabs/unica/sound/SoundTweaks;->get(Ljava/lang/String;)Z

    move-result p0

    :cond_0
    return p0
.end method

.method public static howling(Z)Z
    .locals 1

    if-nez p0, :cond_0

    const-string v0, "unica_anti_howling"

    invoke-static {v0}, Lio/mesalabs/unica/sound/SoundTweaks;->get(Ljava/lang/String;)Z

    move-result p0

    :cond_0
    return p0
.end method

.method public static version(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, "uhq_level"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "unica_uhq_level"

    invoke-static {v0}, Lio/mesalabs/unica/sound/SoundTweaks;->get(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "uhq_onoff"

    invoke-static {p0, v0}, Lio/mesalabs/unica/sound/SoundTweaks;->level(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static level(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "uhq_level"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

# Enable the stock (disabled by default) tile while the toggle is on
.method private static tile()V
    .locals 4

    const-string v0, "unica_anti_howling"

    invoke-static {v0}, Lio/mesalabs/unica/sound/SoundTweaks;->get(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, @CTX@

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.sec.android.app.soundalive.AntiHowlingTile"

    invoke-direct {v1, v0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2, v2}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method

.method private static refresh()V
    .locals 2

    :try_start_0
    invoke-static {}, Lio/mesalabs/unica/sound/SoundTweaks;->tile()V

    sget-object v0, @MGR@

    invoke-virtual {v0}, @UPD@
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "UnicaSoundTweaks"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static watch(Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/String;)V
    .locals 1

    invoke-static {p2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0, p1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method public static init()V
    .locals 3

    :try_start_0
    sget-object v0, @CTX@

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lio/mesalabs/unica/sound/SoundTweaks;

    invoke-direct {v2, v1}, Lio/mesalabs/unica/sound/SoundTweaks;-><init>(Landroid/os/Handler;)V

    const-string v1, "unica_eq_low_band"

    invoke-static {v0, v2, v1}, Lio/mesalabs/unica/sound/SoundTweaks;->watch(Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/String;)V

    const-string v1, "unica_concert_hall"

    invoke-static {v0, v2, v1}, Lio/mesalabs/unica/sound/SoundTweaks;->watch(Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/String;)V

    const-string v1, "unica_anti_howling"

    invoke-static {v0, v2, v1}, Lio/mesalabs/unica/sound/SoundTweaks;->watch(Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lio/mesalabs/unica/sound/SoundTweaks;->tile()V

    const-string v0, "unica_concert_hall"

    invoke-static {v0}, Lio/mesalabs/unica/sound/SoundTweaks;->get(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lio/mesalabs/unica/sound/SoundTweaks;->refresh()V

    :cond_0
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 0

    invoke-static {}, Lio/mesalabs/unica/sound/SoundTweaks;->refresh()V

    return-void
.end method
