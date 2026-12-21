.class public Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;
.super Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;
.source "MediaInfoRetriever.java"


# static fields
.field private static final blacklist EXTRACTOR_ERROR_NONE:I = 0x0

.field private static final blacklist FAST_MOTION_SEF_KEY:Ljava/lang/String; = "FastMotion_Data"

.field private static final blacklist KEY_ERROR_TYPE:Ljava/lang/String; = "error-type"

.field private static final blacklist SLOW_MOTION_SEF_KEY:Ljava/lang/String; = "SlowMotion_Data"

.field private static final blacklist SUPER_SLOW_MOTION_SEF_KEY:Ljava/lang/String; = "Super_SlowMotion_Data"

.field private static final blacklist VIDEO_360:I = 0x1


# instance fields
.field private blacklist audioParams:Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

.field private final blacklist extractorFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

.field private final blacklist fd:Ljava/io/FileDescriptor;

.field private final blacklist fileLength:J

.field private final blacklist fileOffset:J

.field private final blacklist filePath:Ljava/lang/String;

.field private final blacklist httpServiceBinder:Landroid/os/IBinder;

.field private blacklist videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;


# direct methods
.method public constructor blacklist <init>(Ljava/io/FileDescriptor;JJ)V
    .locals 7

    sget-object v6, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V
    .locals 1

    invoke-direct {p0}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->filePath:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->httpServiceBinder:Landroid/os/IBinder;

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fd:Ljava/io/FileDescriptor;

    iput-wide p2, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileOffset:J

    iput-wide p4, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileLength:J

    iput-object p6, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->extractorFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    sget-object v1, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-direct {p0, p1, v0, v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;Landroid/os/IBinder;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Landroid/os/IBinder;)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;Landroid/os/IBinder;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Landroid/os/IBinder;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->filePath:Ljava/lang/String;

    iput-object p2, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->httpServiceBinder:Landroid/os/IBinder;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fd:Ljava/io/FileDescriptor;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileOffset:J

    const-wide p1, 0x7ffffffffffffffL

    iput-wide p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileLength:J

    iput-object p3, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->extractorFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;Landroid/os/IBinder;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    return-void
.end method

.method private blacklist createAudioParams(Lcom/samsung/vekit/External/SMediaFormat;)Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;
    .locals 6

    const-string/jumbo v0, "error-type"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v0

    invoke-static {}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->builder()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->filePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;->filePath(Ljava/lang/String;)Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;

    move-result-object v2

    const-string/jumbo v3, "mime"

    const-string v4, ""

    invoke-virtual {p1, v3, v4}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;->mime(Ljava/lang/String;)Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;->fd(Ljava/io/FileDescriptor;)Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileOffset:J

    invoke-virtual {v2, v3, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;->fileOffset(J)Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileLength:J

    invoke-virtual {v2, v3, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;->fileLength(J)Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;

    move-result-object p0

    const-string/jumbo v2, "durationUs"

    const-wide/16 v3, 0x0

    invoke-virtual {p1, v2, v3, v4}, Lcom/samsung/vekit/External/SMediaFormat;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {p0, v2, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;->duration(J)Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;

    move-result-object p0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-virtual {p0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;->hasAudioError(Z)Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams$AudioParamsBuilder;->build()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p0

    return-object p0
.end method

.method private blacklist createVideoParams(Lcom/samsung/vekit/External/SMediaFormat;Lcom/samsung/vekit/External/SMediaFormat;)Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;
    .locals 13

    invoke-static {}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->builder()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->filePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;->filePath(Ljava/lang/String;)Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;->fd(Ljava/io/FileDescriptor;)Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileOffset:J

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;->fileOffset(J)Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileLength:J

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;->fileLength(J)Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams$VideoParamsBuilder;->build()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v0

    const-string/jumbo v1, "saut"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setAuthorization(I)V

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setRecordingType(I)V

    const-string v3, ""

    if-ltz v1, :cond_0

    const-string/jumbo v1, "ctim"

    invoke-virtual {p1, v1, v3}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setCreationTime(Ljava/lang/String;)V

    :cond_0
    const-string/jumbo v1, "srmd"

    invoke-virtual {p1, v1, v2}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->findByValue(I)Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setRecordingMode(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;)V

    invoke-direct {p0, v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->isSlowVideo(I)Z

    move-result v4

    invoke-virtual {v0, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setSlowMotion(Z)V

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->isSlowMotion()Z

    move-result v4

    const-string/jumbo v5, "frame-rate"

    const/4 v6, 0x0

    if-nez v4, :cond_1

    invoke-direct {p0, v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->isFastVideo(I)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v1

    invoke-virtual {p2, v5, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v4

    const-string/jumbo v7, "srfr"

    invoke-virtual {p1, v7, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSuperSlow()Z

    move-result v8

    if-eqz v8, :cond_3

    sget-object v7, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->SUPERSLOW_NONE_SVC:Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    invoke-virtual {v7, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x1e0

    goto :goto_0

    :cond_2
    const/16 v1, 0x3c0

    :goto_0
    move v7, v1

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isFast()Z

    move-result v1

    if-eqz v1, :cond_4

    if-gtz v7, :cond_4

    move v7, v4

    :cond_4
    :goto_1
    new-instance v1, Lcom/samsung/vekit/Common/Object/SlowVideoInfo;

    const-string/jumbo v8, "smln"

    invoke-virtual {p1, v8, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v8

    invoke-direct {v1, v8, v7, v4}, Lcom/samsung/vekit/Common/Object/SlowVideoInfo;-><init>(III)V

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setSlowVideoInfo(Lcom/samsung/vekit/Common/Object/SlowVideoInfo;)V

    :cond_5
    const-string/jumbo v1, "loc "

    invoke-virtual {p1, v1, v3}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setLocation(Ljava/lang/String;)V

    :cond_6
    const-string/jumbo v1, "utcO"

    invoke-virtual {p1, v1, v3}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setUtcOffset(Ljava/lang/String;)V

    :cond_7
    const-string/jumbo v1, "writ"

    invoke-virtual {p1, v1, v3}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setBrandName(Ljava/lang/String;)V

    :cond_8
    const-string/jumbo v1, "date"

    invoke-virtual {p1, v1, v3}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setDateString(Ljava/lang/String;)V

    :cond_9
    const-string/jumbo p1, "width"

    invoke-virtual {p2, p1, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setWidth(I)V

    const-string/jumbo p1, "height"

    invoke-virtual {p2, p1, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setHeight(I)V

    const-string/jumbo p1, "durationUs"

    const-wide/16 v7, 0x0

    invoke-virtual {p2, p1, v7, v8}, Lcom/samsung/vekit/External/SMediaFormat;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    const-wide/16 v11, 0x3e8

    div-long/2addr v9, v11

    invoke-virtual {v0, v9, v10}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setDuration(J)V

    const-string/jumbo p1, "rotation-degrees"

    invoke-virtual {p2, p1, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setOrientation(I)V

    const-string/jumbo p1, "mime"

    invoke-virtual {p2, p1, v3}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setMime(Ljava/lang/String;)V

    const-string/jumbo v1, "video/hevc"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setHevc(Z)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getCodecName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setCodecVideo(Ljava/lang/String;)V

    :cond_a
    const-string/jumbo p1, "color-standard"

    invoke-virtual {p2, p1, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result p1

    const-string/jumbo v1, "color-transfer"

    invoke-virtual {p2, v1, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->toContentColorType(I)Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setContentColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    const/4 v3, 0x6

    const/4 v4, 0x1

    if-ne p1, v3, :cond_b

    if-ne v1, v3, :cond_b

    move p1, v4

    goto :goto_2

    :cond_b
    move p1, v6

    :goto_2
    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setHdr10bit(Z)V

    const-string/jumbo p1, "bits-per-sample"

    invoke-virtual {p2, p1, v2}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v2, :cond_c

    goto :goto_3

    :cond_c
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->isHdr10bit()Z

    move-result p1

    if-eqz p1, :cond_d

    const/16 p1, 0xa

    goto :goto_3

    :cond_d
    const/16 p1, 0x8

    :goto_3
    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setDepth(I)V

    const-string/jumbo p1, "is-360-video"

    invoke-virtual {p2, p1, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v4, :cond_e

    move p1, v4

    goto :goto_4

    :cond_e
    move p1, v6

    :goto_4
    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->set360(Z)V

    invoke-virtual {p2, v5, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result p1

    if-gtz p1, :cond_f

    const-string/jumbo p1, "frame-rate-secondary"

    invoke-virtual {p2, p1, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result p1

    :cond_f
    if-lez p1, :cond_10

    goto :goto_5

    :cond_10
    const/16 p1, 0x1e

    :goto_5
    invoke-virtual {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setFrameRate(I)V

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->arrangeSize()V

    const-string/jumbo p1, "error-type"

    invoke-virtual {p2, p1, v6}, Lcom/samsung/vekit/External/SMediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_11

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "loadParams: errorType="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setHasVideoError(Z)V

    :cond_11
    const-string/jumbo p0, "i-frame-avg-interval"

    invoke-virtual {p2, p0, v7, v8}, Lcom/samsung/vekit/External/SMediaFormat;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setIFrameAvgInterval(J)V

    return-object v0
.end method

.method private blacklist getSefData(Ljava/lang/String;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->filePath:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->filePath:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lcom/samsung/android/media/SemExtendedFormat;->getData(Ljava/io/File;Ljava/lang/String;)[B

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fd:Ljava/io/FileDescriptor;

    invoke-static {p0}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    :try_start_0
    invoke-static {p0, p1}, Lcom/samsung/android/media/SemExtendedFormat;->getData(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V

    :cond_1
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p1
.end method

.method private blacklist isFastVideo(I)Z
    .locals 0

    invoke-static {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->findByValue(I)Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isFast()Z

    move-result p0

    return p0
.end method

.method private blacklist isNormalSlowVideo(I)Z
    .locals 0

    invoke-static {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->findByValue(I)Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isNormalSlow()Z

    move-result p0

    return p0
.end method

.method private blacklist isSlowVideo(I)Z
    .locals 0

    invoke-static {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->findByValue(I)Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlow()Z

    move-result p0

    return p0
.end method

.method private blacklist loadSlowMotionSefData()Z
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->getValueIn()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->isNormalSlowVideo(I)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-direct {p0, v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->isFastVideo(I)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSuperSlow()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    const-string/jumbo v2, "Super_SlowMotion_Data"

    invoke-direct {p0, v2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getSefData(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->parseSuperSlowRegions([B)[Lcom/samsung/vekit/Common/Object/SuperSlowRegion;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setSuperSlowRegions([Lcom/samsung/vekit/Common/Object/SuperSlowRegion;)V

    :cond_1
    return v0

    :cond_2
    :goto_0
    const-string/jumbo v1, "SlowMotion_Data"

    invoke-direct {p0, v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getSefData(Ljava/lang/String;)[B

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    invoke-static {v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->toSefString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setSlowFastSefSpeedRegionInfo(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v1

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "Failed to read slow-motion SEF data; using default speed regions"

    invoke-static {p0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private blacklist parseSuperSlowRegions([B)[Lcom/samsung/vekit/Common/Object/SuperSlowRegion;
    .locals 11

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "DEFAULT"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_4

    :cond_1
    const-string v1, "!"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x2

    if-le v1, v2, :cond_2

    return-object v0

    :cond_2
    const/4 v1, 0x0

    aget-object v3, p1, v1

    const-string/jumbo v4, "\\*"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, p1

    const/4 v5, 0x1

    if-ne v4, v2, :cond_3

    aget-object v4, p1, v5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    aget-object p1, p1, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_3
    move p1, v5

    :goto_0
    array-length v4, v3

    new-array v4, v4, [Lcom/samsung/vekit/Common/Object/SuperSlowRegion;

    move v6, v1

    :goto_1
    array-length v7, v3

    if-ge v6, v7, :cond_8

    aget-object v7, v3, v6

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    const/4 v9, 0x4

    if-eq v8, v9, :cond_4

    return-object v0

    :cond_4
    const/4 v8, 0x3

    aget-object v8, v7, v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/16 v9, 0x8

    if-eq v8, v9, :cond_7

    const/16 v9, 0x9

    if-ne v8, v9, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 v8, v6, 0x1

    if-ne v8, p1, :cond_6

    move v8, v5

    goto :goto_3

    :cond_6
    move v8, v2

    goto :goto_3

    :cond_7
    :goto_2
    move v8, v1

    :goto_3
    new-instance v9, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;

    aget-object v10, v7, v1

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    aget-object v7, v7, v5

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-direct {v9, v8, v10, v7}, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;-><init>(III)V

    aput-object v9, v4, v6
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_8
    return-object v4

    :cond_9
    :goto_4
    return-object v0

    :catch_0
    move-exception p1

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "Failed to parse Super Slow Motion SEF data"

    invoke-static {p0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private blacklist setAudioCodec(Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;Lcom/samsung/vekit/External/SMediaFormat;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "mime"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getCodecName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setCodecAudio(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private blacklist toContentColorType(I)Lcom/samsung/vekit/Common/Type/ContentColorType;
    .locals 0

    const/4 p0, 0x1

    if-eq p1, p0, :cond_2

    const/4 p0, 0x6

    if-eq p1, p0, :cond_1

    const/4 p0, 0x7

    if-eq p1, p0, :cond_0

    sget-object p0, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    return-object p0

    :cond_0
    sget-object p0, Lcom/samsung/vekit/Common/Type/ContentColorType;->HLG:Lcom/samsung/vekit/Common/Type/ContentColorType;

    return-object p0

    :cond_1
    sget-object p0, Lcom/samsung/vekit/Common/Type/ContentColorType;->HDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    return-object p0

    :cond_2
    sget-object p0, Lcom/samsung/vekit/Common/Type/ContentColorType;->LOG:Lcom/samsung/vekit/Common/Type/ContentColorType;

    return-object p0
.end method

.method private static blacklist toSefString([B)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    return-object p0
.end method


# virtual methods
.method protected blacklist createMediaExtractor(Ljava/io/FileDescriptor;JJ)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->extractorFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    move-wide v0, p4

    move-object p5, p0

    move-object p0, p1

    move-wide p1, p2

    move-wide p3, v0

    invoke-static/range {p0 .. p5}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method protected blacklist createMediaExtractor(Ljava/lang/String;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->httpServiceBinder:Landroid/os/IBinder;

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->extractorFlag:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    if-eqz v0, :cond_0

    invoke-static {p1, v0, p0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/lang/String;Landroid/os/IBinder;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p1, p0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method public blacklist execute()Z
    .locals 7

    iget-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->filePath:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->retrieveFromMediaExtractor(Ljava/lang/String;)Z

    move-result v0

    move-object v1, p0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fd:Ljava/io/FileDescriptor;

    iget-wide v3, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileOffset:J

    iget-wide v5, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->fileLength:J

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->retrieveFromMediaExtractor(Ljava/io/FileDescriptor;JJ)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_2

    iget-object p0, v1, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-direct {v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->loadSlowMotionSefData()Z

    move-result p0

    return p0

    :cond_2
    :goto_1
    return v0
.end method

.method public blacklist getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->audioParams:Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    return-object p0
.end method

.method public blacklist getTrackInfos()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->mTrackInfos:Ljava/util/ArrayList;

    return-object p0
.end method

.method public blacklist getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    return-object p0
.end method

.method protected blacklist loadParams(Lcom/samsung/vekit/External/SMediaExtractor;)Z
    .locals 14

    invoke-virtual {p1}, Lcom/samsung/vekit/External/SMediaExtractor;->getFileFormat()Lcom/samsung/vekit/External/SMediaFormat;

    move-result-object v0

    const-string/jumbo v1, "mime"

    const-string/jumbo v2, "unknown"

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "loadParams failed, file MIME is unknown"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_0
    const-string/jumbo v2, "durationUs"

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v2, v4, v5}, Lcom/samsung/vekit/External/SMediaFormat;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    const/4 v8, 0x0

    move v10, v3

    move-object v9, v8

    :goto_0
    invoke-virtual {p1}, Lcom/samsung/vekit/External/SMediaExtractor;->getTrackCount()I

    move-result v11

    if-ge v10, v11, :cond_4

    invoke-virtual {p1, v10}, Lcom/samsung/vekit/External/SMediaExtractor;->getTrackFormat(I)Lcom/samsung/vekit/External/SMediaFormat;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v1, v12}, Lcom/samsung/vekit/External/SMediaFormat;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string/jumbo v13, "video/"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_2

    const-string/jumbo v13, "video/dolby-vision"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    iget-object v11, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->TAG:Ljava/lang/String;

    const-string/jumbo v12, "loadParams: not support dolby vision track"

    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_1
    invoke-virtual {v11, v2, v4, v5}, Lcom/samsung/vekit/External/SMediaFormat;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    if-nez v8, :cond_3

    move-object v8, v11

    goto :goto_1

    :cond_2
    const-string/jumbo v13, "audio/"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-virtual {v11, v2, v4, v5}, Lcom/samsung/vekit/External/SMediaFormat;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    if-nez v9, :cond_3

    move-object v9, v11

    :cond_3
    :goto_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_4
    if-nez v8, :cond_5

    if-nez v9, :cond_6

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "loadParams failed, no audio or video track"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_5
    invoke-direct {p0, v0, v8}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->createVideoParams(Lcom/samsung/vekit/External/SMediaFormat;Lcom/samsung/vekit/External/SMediaFormat;)Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    :cond_6
    if-eqz v9, :cond_7

    invoke-direct {p0, v9}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->createAudioParams(Lcom/samsung/vekit/External/SMediaFormat;)Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->audioParams:Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    iget-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    invoke-direct {p0, p1, v9}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->setAudioCodec(Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;Lcom/samsung/vekit/External/SMediaFormat;)V

    :cond_7
    const-wide v0, 0x7ffffffffffffe0bL

    cmp-long p1, v6, v0

    if-lez p1, :cond_8

    const-wide v0, 0x7fffffffffffffffL

    goto :goto_2

    :cond_8
    const-wide/16 v0, 0x1f4

    add-long/2addr v0, v6

    :goto_2
    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iget-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->videoParams:Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    if-eqz p1, :cond_9

    invoke-virtual {p1, v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setDuration(J)V

    :cond_9
    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->audioParams:Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    if-eqz p0, :cond_a

    invoke-virtual {p0, v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->setDuration(J)V

    :cond_a
    const/4 p0, 0x1

    return p0
.end method
