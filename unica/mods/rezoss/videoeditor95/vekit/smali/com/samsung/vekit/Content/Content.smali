.class public Lcom/samsung/vekit/Content/Content;
.super Lcom/samsung/vekit/Common/Object/Element;
.source "Content.java"


# static fields
.field public static final blacklist DEFAULT_TRACK_INFO_OPTIONS:I

.field public static final blacklist HIDDEN_TRACK_IAMF:I

.field public static final blacklist OPTION_NONE:I

.field private static final blacklist TRACK_INFO_OPTION_MASK:I


# instance fields
.field protected blacklist colorType:Lcom/samsung/vekit/Common/Type/ContentColorType;

.field protected blacklist contentType:Lcom/samsung/vekit/Common/Type/ContentType;

.field protected blacklist duration:J

.field protected blacklist fd:Ljava/io/FileDescriptor;

.field protected blacklist fileLength:J

.field protected blacklist fileOffset:J

.field protected blacklist height:I

.field private blacklist loadedOptionFlags:I

.field private final blacklist trackInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist trackInfosLoaded:Z

.field protected blacklist width:I


# direct methods
.method static constructor blacklist <clinit>()V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_IAMF:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-virtual {v0}, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->getValue()I

    move-result v0

    sput v0, Lcom/samsung/vekit/Content/Content;->HIDDEN_TRACK_IAMF:I

    sput v0, Lcom/samsung/vekit/Content/Content;->DEFAULT_TRACK_INFO_OPTIONS:I

    sput v0, Lcom/samsung/vekit/Content/Content;->TRACK_INFO_OPTION_MASK:I

    return-void
.end method

.method protected constructor blacklist <init>(Lcom/samsung/vekit/Common/VEContext;Lcom/samsung/vekit/Common/Type/ContentType;ILjava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/ElementType;->CONTENT:Lcom/samsung/vekit/Common/Type/ElementType;

    invoke-direct {p0, p1, v0, p3, p4}, Lcom/samsung/vekit/Common/Object/Element;-><init>(Lcom/samsung/vekit/Common/VEContext;Lcom/samsung/vekit/Common/Type/ElementType;ILjava/lang/String;)V

    const-wide/16 p3, 0x0

    iput-wide p3, p0, Lcom/samsung/vekit/Content/Content;->fileOffset:J

    iput-wide p3, p0, Lcom/samsung/vekit/Content/Content;->fileLength:J

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Content/Content;->trackInfos:Ljava/util/ArrayList;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/samsung/vekit/Content/Content;->trackInfosLoaded:Z

    iput p1, p0, Lcom/samsung/vekit/Content/Content;->loadedOptionFlags:I

    iput-object p2, p0, Lcom/samsung/vekit/Content/Content;->contentType:Lcom/samsung/vekit/Common/Type/ContentType;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/vekit/Content/Content;->TAG:Ljava/lang/String;

    iput p1, p0, Lcom/samsung/vekit/Content/Content;->width:I

    iput p1, p0, Lcom/samsung/vekit/Content/Content;->height:I

    iput-wide p3, p0, Lcom/samsung/vekit/Content/Content;->duration:J

    sget-object p1, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    iput-object p1, p0, Lcom/samsung/vekit/Content/Content;->colorType:Lcom/samsung/vekit/Common/Type/ContentColorType;

    return-void
.end method

.method private static blacklist toExtractorFlag(I)Lcom/samsung/vekit/External/SMediaExtractor$Flag;
    .locals 1

    sget v0, Lcom/samsung/vekit/Content/Content;->HIDDEN_TRACK_IAMF:I

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_IAMF:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    return-object p0

    :cond_0
    sget-object p0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    return-object p0
.end method


# virtual methods
.method public blacklist applyContentFormat(Lcom/samsung/vekit/Common/Object/ContentFormat;)V
    .locals 0

    return-void
.end method

.method public blacklist getColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Content;->colorType:Lcom/samsung/vekit/Common/Type/ContentColorType;

    return-object p0
.end method

.method public blacklist getContentType()Lcom/samsung/vekit/Common/Type/ContentType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Content;->contentType:Lcom/samsung/vekit/Common/Type/ContentType;

    return-object p0
.end method

.method public blacklist getDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Content/Content;->duration:J

    return-wide v0
.end method

.method public blacklist getFd()Ljava/io/FileDescriptor;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Content;->fd:Ljava/io/FileDescriptor;

    return-object p0
.end method

.method public blacklist getFileLength()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Content/Content;->fileLength:J

    return-wide v0
.end method

.method public blacklist getFileOffset()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Content/Content;->fileOffset:J

    return-wide v0
.end method

.method public blacklist getHeight()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Content/Content;->height:I

    return p0
.end method

.method public blacklist getTrackInfos()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget v0, Lcom/samsung/vekit/Content/Content;->DEFAULT_TRACK_INFO_OPTIONS:I

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Content/Content;->getTrackInfos(I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized blacklist getTrackInfos(I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string/jumbo v0, "Unknown track info option flags: 0x"

    monitor-enter p0

    :try_start_0
    sget v1, Lcom/samsung/vekit/Content/Content;->TRACK_INFO_OPTION_MASK:I

    not-int v2, v1

    and-int/2addr v2, p1

    if-nez v2, :cond_2

    iget-boolean v0, p0, Lcom/samsung/vekit/Content/Content;->trackInfosLoaded:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/samsung/vekit/Content/Content;->loadedOptionFlags:I

    if-eq v0, p1, :cond_1

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0, p1}, Lcom/samsung/vekit/Content/Content;->loadTrackInfos(Ljava/util/ArrayList;I)V

    iget-object v1, p0, Lcom/samsung/vekit/Content/Content;->trackInfos:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lcom/samsung/vekit/Content/Content;->trackInfos:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/vekit/Content/Content;->trackInfosLoaded:Z

    iput p1, p0, Lcom/samsung/vekit/Content/Content;->loadedOptionFlags:I

    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/samsung/vekit/Content/Content;->trackInfos:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_2
    :try_start_1
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    not-int v0, v1

    and-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public blacklist getWidth()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Content/Content;->width:I

    return p0
.end method

.method protected declared-synchronized blacklist invalidateTrackInfos()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/samsung/vekit/Content/Content;->trackInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/vekit/Content/Content;->trackInfosLoaded:Z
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

.method protected blacklist loadTrackInfos(Ljava/util/ArrayList;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected final blacklist readTrackInfosFromSource(Ljava/lang/String;ILjava/util/ArrayList;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p2}, Lcom/samsung/vekit/Content/Content;->toExtractorFlag(I)Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    move-result-object v6

    if-eqz p1, :cond_0

    new-instance p2, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    invoke-direct {p2, p1, v6}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    goto :goto_1

    :cond_0
    iget-object p2, p0, Lcom/samsung/vekit/Content/Content;->fd:Ljava/io/FileDescriptor;

    if-eqz p2, :cond_4

    new-instance v0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    iget-object v1, p0, Lcom/samsung/vekit/Content/Content;->fd:Ljava/io/FileDescriptor;

    iget-wide v2, p0, Lcom/samsung/vekit/Content/Content;->fileOffset:J

    iget-wide v4, p0, Lcom/samsung/vekit/Content/Content;->fileLength:J

    const-wide/16 v7, 0x0

    cmp-long p2, v4, v7

    if-lez p2, :cond_1

    goto :goto_0

    :cond_1
    const-wide v4, 0x7ffffffffffffffL

    :goto_0
    invoke-direct/range {v0 .. v6}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    move-object p2, v0

    :goto_1
    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    move-result v0

    if-nez v0, :cond_3

    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "Failed to read track info from "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "fd "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/vekit/Content/Content;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", content id="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/samsung/vekit/Content/Content;->id:I

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_3
    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getTrackInfos()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_4
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "No file path or descriptor to read track info from, content id="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/samsung/vekit/Content/Content;->id:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public blacklist setColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Content/Content;->colorType:Lcom/samsung/vekit/Common/Type/ContentColorType;

    return-void
.end method

.method public blacklist setContentType(Lcom/samsung/vekit/Common/Type/ContentType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Content/Content;->contentType:Lcom/samsung/vekit/Common/Type/ContentType;

    return-void
.end method

.method public blacklist setDuration(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/vekit/Content/Content;->duration:J

    return-void
.end method

.method public blacklist setFd(Ljava/io/FileDescriptor;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Content/Content;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {p0}, Lcom/samsung/vekit/Content/Content;->invalidateTrackInfos()V

    return-void
.end method

.method public blacklist setFileLength(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/vekit/Content/Content;->fileLength:J

    invoke-virtual {p0}, Lcom/samsung/vekit/Content/Content;->invalidateTrackInfos()V

    return-void
.end method

.method public blacklist setFileOffset(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/vekit/Content/Content;->fileOffset:J

    invoke-virtual {p0}, Lcom/samsung/vekit/Content/Content;->invalidateTrackInfos()V

    return-void
.end method

.method public blacklist setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Content/Content;->height:I

    return-void
.end method

.method public blacklist setWidth(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Content/Content;->width:I

    return-void
.end method
