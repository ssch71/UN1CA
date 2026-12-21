.class public Lcom/samsung/vekit/Content/Video;
.super Lcom/samsung/vekit/Content/Content;
.source "Video.java"

# interfaces
.implements Lcom/samsung/vekit/Interface/AudioSegmentInterface;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/samsung/vekit/Content/Content;",
        "Lcom/samsung/vekit/Interface/AudioSegmentInterface<",
        "Lcom/samsung/vekit/Content/Video;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist audioSegmentMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/samsung/vekit/Common/Object/AudioSegment;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist filePath:Ljava/lang/String;

.field private blacklist frameRate:I

.field protected blacklist httpServiceBinder:Landroid/os/IBinder;

.field protected blacklist is360:Z

.field private blacklist isSlowMotion:Z

.field private blacklist orientation:I

.field private blacklist recordingMode:I

.field private blacklist slowVideoInfo:Lcom/samsung/vekit/Common/Object/SlowVideoInfo;


# direct methods
.method public constructor blacklist <init>(Lcom/samsung/vekit/Common/VEContext;ILjava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/ContentType;->VIDEO:Lcom/samsung/vekit/Common/Type/ContentType;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/samsung/vekit/Content/Content;-><init>(Lcom/samsung/vekit/Common/VEContext;Lcom/samsung/vekit/Common/Type/ContentType;ILjava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/samsung/vekit/Content/Video;->is360:Z

    iput-boolean p1, p0, Lcom/samsung/vekit/Content/Video;->isSlowMotion:Z

    iput p1, p0, Lcom/samsung/vekit/Content/Video;->recordingMode:I

    const/16 p1, 0x1e

    iput p1, p0, Lcom/samsung/vekit/Content/Video;->frameRate:I

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Content/Video;->audioSegmentMap:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public blacklist addAudioSegment(Ljava/lang/String;Lcom/samsung/vekit/Common/Object/AudioSegment;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Video;->audioSegmentMap:Ljava/util/HashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public blacklist clearAudioSegment()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Video;->audioSegmentMap:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public blacklist getAudioSegment(Ljava/lang/String;)Lcom/samsung/vekit/Common/Object/AudioSegment;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Video;->audioSegmentMap:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Object/AudioSegment;

    return-object p0
.end method

.method public blacklist getAudioSegmentMap()Ljava/util/HashMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/samsung/vekit/Common/Object/AudioSegment;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/vekit/Content/Video;->audioSegmentMap:Ljava/util/HashMap;

    return-object p0
.end method

.method public blacklist getAudioSegmentMapSize()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Video;->audioSegmentMap:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->size()I

    move-result p0

    return p0
.end method

.method public blacklist getFilePath()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Video;->filePath:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getFrameRate()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Content/Video;->frameRate:I

    return p0
.end method

.method public blacklist getHttpServiceBinder()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Video;->httpServiceBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method public blacklist getOrientation()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Content/Video;->orientation:I

    return p0
.end method

.method public blacklist getRecordingMode()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Content/Video;->recordingMode:I

    return p0
.end method

.method public blacklist getSlowVideoInfo()Lcom/samsung/vekit/Common/Object/SlowVideoInfo;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Video;->slowVideoInfo:Lcom/samsung/vekit/Common/Object/SlowVideoInfo;

    return-object p0
.end method

.method public blacklist is360()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Content/Video;->is360:Z

    return p0
.end method

.method public blacklist isFastMotion()Z
    .locals 1

    iget p0, p0, Lcom/samsung/vekit/Content/Video;->recordingMode:I

    sget-object v0, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->FAST:Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->getValueIn()I

    move-result v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist isSlowMotion()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Content/Video;->isSlowMotion:Z

    return p0
.end method

.method protected blacklist loadTrackInfos(Ljava/util/ArrayList;I)V
    .locals 1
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

    iget-object v0, p0, Lcom/samsung/vekit/Content/Video;->filePath:Ljava/lang/String;

    invoke-virtual {p0, v0, p2, p1}, Lcom/samsung/vekit/Content/Video;->readTrackInfosFromSource(Ljava/lang/String;ILjava/util/ArrayList;)V

    return-void
.end method

.method public blacklist removeAudioSegment(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Content/Video;->audioSegmentMap:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public blacklist set360(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Content/Video;->is360:Z

    return-void
.end method

.method public blacklist setAudioSegmentMap(Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/samsung/vekit/Common/Object/AudioSegment;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/vekit/Content/Video;->audioSegmentMap:Ljava/util/HashMap;

    return-void
.end method

.method public blacklist setFilePath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Content/Video;->filePath:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/samsung/vekit/Content/Video;->invalidateTrackInfos()V

    return-void
.end method

.method public blacklist setFrameRate(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Content/Video;->frameRate:I

    return-void
.end method

.method public blacklist setHttpServiceBinder(Landroid/os/IBinder;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Content/Video;->httpServiceBinder:Landroid/os/IBinder;

    return-void
.end method

.method public blacklist setOrientation(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Content/Video;->orientation:I

    return-void
.end method

.method public blacklist setRecordingMode(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Content/Video;->recordingMode:I

    return-void
.end method

.method public blacklist setSlowMotion(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Content/Video;->isSlowMotion:Z

    return-void
.end method

.method public blacklist setSlowVideoInfo(Lcom/samsung/vekit/Common/Object/SlowVideoInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Content/Video;->slowVideoInfo:Lcom/samsung/vekit/Common/Object/SlowVideoInfo;

    return-void
.end method
