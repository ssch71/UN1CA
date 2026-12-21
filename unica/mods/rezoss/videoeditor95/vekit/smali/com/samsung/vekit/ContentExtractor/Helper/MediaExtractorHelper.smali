.class public Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;
.super Ljava/lang/Object;
.source "MediaExtractorHelper.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MediaExtractorHelper"


# direct methods
.method public constructor blacklist <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist create(Landroid/content/Context;Landroid/net/Uri;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-static {p0, p1, v0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Landroid/content/Context;Landroid/net/Uri;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist create(Landroid/content/Context;Landroid/net/Uri;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/samsung/vekit/External/SMediaExtractor;

    invoke-direct {v0}, Lcom/samsung/vekit/External/SMediaExtractor;-><init>()V

    invoke-virtual {v0, p0, p1, p2}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "createExtractor: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", uri = "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", flag: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo p1, "MediaExtractorHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static blacklist create(Ljava/io/FileDescriptor;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-static {p0, v0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/io/FileDescriptor;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist create(Ljava/io/FileDescriptor;JJ)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v5, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    invoke-static/range {v0 .. v5}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist create(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/samsung/vekit/External/SMediaExtractor;

    invoke-direct {v0}, Lcom/samsung/vekit/External/SMediaExtractor;-><init>()V

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo p1, "createExtractor: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", fd: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", flag: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo p1, "MediaExtractorHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static blacklist create(Ljava/io/FileDescriptor;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/samsung/vekit/External/SMediaExtractor;

    invoke-direct {v0}, Lcom/samsung/vekit/External/SMediaExtractor;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/io/FileDescriptor;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "createExtractor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fd: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", flag: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo p1, "MediaExtractorHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static blacklist create(Ljava/lang/String;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-static {p0, v0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist create(Ljava/lang/String;Landroid/os/IBinder;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-static {p0, p1, v0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/lang/String;Landroid/os/IBinder;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist create(Ljava/lang/String;Landroid/os/IBinder;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/samsung/vekit/External/SMediaExtractor;

    invoke-direct {v0}, Lcom/samsung/vekit/External/SMediaExtractor;-><init>()V

    invoke-virtual {v0, p0, p1, p2}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/lang/String;Landroid/os/IBinder;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "createExtractor: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", httpService: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", flag: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo p1, "MediaExtractorHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static blacklist create(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/samsung/vekit/External/SMediaExtractor;

    invoke-direct {v0}, Lcom/samsung/vekit/External/SMediaExtractor;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/samsung/vekit/External/SMediaExtractor;->setDataSource(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "createExtractor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", path: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", flag: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo p1, "MediaExtractorHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static blacklist existAudioTrack(Lcom/samsung/vekit/External/SMediaExtractor;)Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->getTrackCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Lcom/samsung/vekit/External/SMediaExtractor;->getTrackFormat(I)Lcom/samsung/vekit/External/SMediaFormat;

    move-result-object v2

    const-string/jumbo v3, "mime"

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string/jumbo v3, "audio/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static blacklist getAndSelectVideoTrackIndex(Lcom/samsung/vekit/External/SMediaExtractor;)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->getTrackCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/External/SMediaExtractor;->getTrackFormat(I)Lcom/samsung/vekit/External/SMediaFormat;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->isVideoFormat(Lcom/samsung/vekit/External/SMediaFormat;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static blacklist getMimeTypeFor(Lcom/samsung/vekit/External/SMediaFormat;)Ljava/lang/String;
    .locals 1

    const-string/jumbo v0, "mime"

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist getTrackInfo(Lcom/samsung/vekit/External/SMediaExtractor;Ljava/util/ArrayList;)Z
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/vekit/External/SMediaExtractor;",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->getTrackCount()I

    move-result v2

    const-string/jumbo v3, "MediaExtractorHelper"

    const/4 v4, 0x1

    if-ge v1, v2, :cond_a

    invoke-virtual {p0, v1}, Lcom/samsung/vekit/External/SMediaExtractor;->getTrackFormat(I)Lcom/samsung/vekit/External/SMediaFormat;

    move-result-object v2

    new-instance v5, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;

    invoke-direct {v5}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;-><init>()V

    invoke-virtual {v5, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setTrackIndex(I)V

    const-string/jumbo v6, "mime"

    const-string/jumbo v7, "und"

    invoke-virtual {v2, v6, v7}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setMime(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getMime()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/samsung/vekit/Common/Type/CodecType;->fromMime(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/CodecType;

    move-result-object v6

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Type/CodecType;->getValue()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setCodecType(I)V

    const-string/jumbo v6, "language"

    invoke-virtual {v2, v6, v7}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setLanguage(Ljava/lang/String;)V

    const-string/jumbo v6, "track-name"

    const-string v7, ""

    invoke-virtual {v2, v6, v7}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setTrackName(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->isVideoFormat(Lcom/samsung/vekit/External/SMediaFormat;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {v5, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setTrackType(I)V

    const-string/jumbo v4, "width"

    invoke-virtual {v2, v4, v0}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v4

    const-string/jumbo v6, "height"

    invoke-virtual {v2, v6, v0}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v6

    const-string/jumbo v7, "sar-width"

    const/4 v8, -0x1

    invoke-virtual {v2, v7, v8}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v7

    const-string/jumbo v9, "sar-height"

    invoke-virtual {v2, v9, v8}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v9

    if-lez v7, :cond_1

    if-lez v9, :cond_1

    mul-int v10, v4, v7

    div-int/2addr v10, v9

    if-lez v10, :cond_0

    const v11, 0x7fffffff

    if-ge v10, v11, :cond_0

    move v4, v10

    goto :goto_1

    :cond_0
    new-instance v11, Ljava/lang/StringBuilder;

    const-string/jumbo v12, "calculated width ("

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ") exceeded the max range, do not use sar-width ("

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "), sar-height ("

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    const-string/jumbo v3, "rotation-degrees"

    invoke-virtual {v2, v3, v0}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v3

    const/16 v7, 0x5a

    if-eq v3, v7, :cond_3

    const/16 v7, 0x10e

    if-ne v3, v7, :cond_2

    goto :goto_2

    :cond_2
    move v13, v6

    move v6, v4

    move v4, v13

    :cond_3
    :goto_2
    invoke-virtual {v5, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setRotationDegrees(I)V

    invoke-virtual {v5, v6}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setVideoWidth(I)V

    invoke-virtual {v5, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setVideoHeight(I)V

    const-string/jumbo v3, "frame-rate"

    invoke-virtual {v2, v3, v8}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_4

    move v8, v2

    :cond_4
    invoke-virtual {v5, v8}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setFrameRate(I)V

    goto/16 :goto_5

    :cond_5
    invoke-static {v2}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->isAudioFormat(Lcom/samsung/vekit/External/SMediaFormat;)Z

    move-result v6

    if-eqz v6, :cond_7

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setTrackType(I)V

    const-string/jumbo v7, "sample-rate"

    const v8, 0xac44

    invoke-virtual {v2, v7, v8}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setSampleRate(I)V

    const-string/jumbo v7, "channel-count"

    invoke-virtual {v2, v7, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setChannel(I)V

    const-string/jumbo v6, "aux-track-type"

    invoke-virtual {v2, v6, v0}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v7

    const/16 v8, 0xb4

    if-ne v7, v8, :cond_6

    goto :goto_3

    :cond_6
    move v4, v0

    :goto_3
    invoke-virtual {v5, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setHidden(Z)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "isAudioFormat setHidden "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6, v0}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    :cond_7
    invoke-static {v2}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->isTimedTextFormat(Lcom/samsung/vekit/External/SMediaFormat;)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->isSubtitleExtractor()Z

    move-result v3

    if-eqz v3, :cond_8

    const/4 v3, 0x5

    goto :goto_4

    :cond_8
    const/4 v3, 0x3

    :goto_4
    invoke-virtual {v5, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setTrackType(I)V

    const-string/jumbo v3, "is-autoselect"

    invoke-virtual {v2, v3, v4}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v5, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setIsAutoselect(I)V

    const-string/jumbo v3, "is-default"

    invoke-virtual {v2, v3, v0}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v5, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setIsDefault(I)V

    const-string/jumbo v3, "is-forced-subtitle"

    invoke-virtual {v2, v3, v0}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v5, v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setIsForcedSubtitle(I)V

    goto :goto_5

    :cond_9
    invoke-virtual {v5, v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->setTrackType(I)V

    :goto_5
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "getTrackInfo() size: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v4
.end method

.method public static blacklist isAudioFormat(Lcom/samsung/vekit/External/SMediaFormat;)Z
    .locals 1

    invoke-static {p0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->getMimeTypeFor(Lcom/samsung/vekit/External/SMediaFormat;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v0, "audio/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static blacklist isTimedTextFormat(Lcom/samsung/vekit/External/SMediaFormat;)Z
    .locals 1

    invoke-static {p0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->getMimeTypeFor(Lcom/samsung/vekit/External/SMediaFormat;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v0, "application/x-subrip"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "text/ssa"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "text/ass"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "text/3gpp-tt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static blacklist isVideoFormat(Lcom/samsung/vekit/External/SMediaFormat;)Z
    .locals 2

    invoke-static {p0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->getMimeTypeFor(Lcom/samsung/vekit/External/SMediaFormat;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "video/dolby-vision"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo p0, "MediaExtractorHelper"

    const-string/jumbo v0, "isVideoFormat(): not support dolby vision track"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->getMimeTypeFor(Lcom/samsung/vekit/External/SMediaFormat;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v0, "video/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static blacklist release(Lcom/samsung/vekit/External/SMediaExtractor;)V
    .locals 3

    const-string/jumbo v0, "MediaExtractorHelper"

    if-nez p0, :cond_0

    const-string/jumbo p0, "release: extractor is null. Just returning."

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "release: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/samsung/vekit/External/SMediaExtractor;->release()V

    return-void
.end method
