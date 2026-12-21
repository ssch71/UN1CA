.class public Lcom/samsung/vekit/External/SMediaExtractor;
.super Ljava/lang/Object;
.source "SMediaExtractor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/vekit/External/SMediaExtractor$Flag;,
        Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;
    }
.end annotation


# static fields
.field public static final blacklist DEFAULT_FILE_LENGTH:J = 0x7ffffffffffffffL

.field private static final blacklist TAG:Ljava/lang/String; = "SMediaExtractor"


# instance fields
.field private blacklist mFileFormatCache:Lcom/samsung/vekit/External/SMediaFormat;

.field private blacklist mFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

.field private blacklist mNativeContext:J

.field private final blacklist mTrackFormatCache:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .locals 0

    invoke-static {}, Lcom/samsung/vekit/External/NativeLibSetup;->init()V

    invoke-static {}, Lcom/samsung/vekit/External/SMediaExtractor;->native_init()V

    return-void
.end method

.method public constructor blacklist <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    iput-object v0, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mTrackFormatCache:Ljava/util/Vector;

    invoke-direct {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->native_setup()V

    return-void
.end method

.method private declared-synchronized blacklist clearFormatCache()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mTrackFormatCache:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mFileFormatCache:Lcom/samsung/vekit/External/SMediaFormat;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private native blacklist getFileFormatNative()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method private native blacklist getTrackFormatNative(I)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method private final native blacklist nativeSetDataSource(Ljava/lang/String;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private final native blacklist nativeSetDataSourceHttp(Landroid/os/IBinder;Ljava/lang/String;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private final native blacklist native_finalize()V
.end method

.method private static final native blacklist native_init()V
.end method

.method private final native blacklist native_setup()V
.end method

.method private final native blacklist setDataSource(Ljava/io/FileDescriptor;JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method


# virtual methods
.method protected whitelist test-api finalize()V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->native_finalize()V

    return-void
.end method

.method public declared-synchronized blacklist getFileFormat()Lcom/samsung/vekit/External/SMediaFormat;
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mFileFormatCache:Lcom/samsung/vekit/External/SMediaFormat;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/vekit/External/SMediaFormat;

    invoke-direct {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->getFileFormatNative()Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/vekit/External/SMediaFormat;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mFileFormatCache:Lcom/samsung/vekit/External/SMediaFormat;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final native blacklist getTrackCount()I
.end method

.method public declared-synchronized blacklist getTrackFormat(I)Lcom/samsung/vekit/External/SMediaFormat;
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mTrackFormatCache:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;

    invoke-static {v1}, Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;->access$000(Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;)I

    move-result v2

    if-ne v2, p1, :cond_0

    invoke-static {v1}, Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;->access$100(Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;)Lcom/samsung/vekit/External/SMediaFormat;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_1
    :try_start_1
    new-instance v0, Lcom/samsung/vekit/External/SMediaFormat;

    invoke-direct {p0, p1}, Lcom/samsung/vekit/External/SMediaExtractor;->getTrackFormatNative(I)Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/vekit/External/SMediaFormat;-><init>(Ljava/util/Map;)V

    iget-object v1, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mTrackFormatCache:Ljava/util/Vector;

    new-instance v2, Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;

    invoke-direct {v2, p1, v0}, Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;-><init>(ILcom/samsung/vekit/External/SMediaFormat;)V

    invoke-virtual {v1, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public blacklist isSubtitleExtractor()Z
    .locals 1

    iget-object p0, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_SUBTITLE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final native blacklist release()V
.end method

.method public final blacklist setDataSource(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-virtual {p0, p1, p2, v0}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method public final blacklist setDataSource(Landroid/content/Context;Landroid/net/Uri;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p3, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    const-string/jumbo v1, "file"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string/jumbo v0, "r"

    invoke-virtual {p1, p2, v0}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V

    :cond_1
    return-void

    :cond_2
    :try_start_1
    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-gez p1, :cond_3

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/io/FileDescriptor;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v4

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v6
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, p0

    move-object v8, p3

    :try_start_2
    invoke-virtual/range {v2 .. v8}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V

    :cond_4
    throw p0

    :catch_0
    move-object v2, p0

    move-object v8, p3

    :catch_1
    if-eqz v1, :cond_5

    goto :goto_1

    :catch_2
    move-object v2, p0

    move-object v8, p3

    :catch_3
    if-eqz v1, :cond_5

    :goto_1
    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V

    :cond_5
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0, v8}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void

    :cond_6
    :goto_2
    move-object v2, p0

    move-object v8, p3

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0, v8}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method public final blacklist setDataSource(Ljava/io/FileDescriptor;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide v4, 0x7ffffffffffffffL

    sget-object v6, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    const-wide/16 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method public final blacklist setDataSource(Ljava/io/FileDescriptor;JJ)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v6, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method public final blacklist setDataSource(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p6, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-direct {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->clearFormatCache()V

    invoke-virtual {p6}, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->getValue()I

    move-result p6

    invoke-direct/range {p0 .. p6}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJI)V

    return-void
.end method

.method public final blacklist setDataSource(Ljava/io/FileDescriptor;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v2, 0x0

    const-wide v4, 0x7ffffffffffffffL

    move-object v0, p0

    move-object v1, p1

    move-object v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method public final blacklist setDataSource(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-virtual {p0, p1, v0}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method public final blacklist setDataSource(Ljava/lang/String;Landroid/os/IBinder;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_0

    invoke-virtual {p0, p1, p3}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->clearFormatCache()V

    iput-object p3, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-virtual {p3}, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->getValue()I

    move-result p3

    invoke-direct {p0, p2, p1, p3}, Lcom/samsung/vekit/External/SMediaExtractor;->nativeSetDataSourceHttp(Landroid/os/IBinder;Ljava/lang/String;I)V

    return-void
.end method

.method public final blacklist setDataSource(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->clearFormatCache()V

    iput-object p2, p0, Lcom/samsung/vekit/External/SMediaExtractor;->mFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-virtual {p2}, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->getValue()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/samsung/vekit/External/SMediaExtractor;->nativeSetDataSource(Ljava/lang/String;I)V

    return-void
.end method
