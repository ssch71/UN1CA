.class public Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;
.super Ljava/lang/Object;
.source "MediaTrackInfo.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "TrackInfo"


# instance fields
.field private blacklist channel:I

.field private blacklist codecType:I

.field private blacklist frameRate:I

.field private blacklist hidden:Z

.field private blacklist isAutoselect:I

.field private blacklist isDefault:I

.field private blacklist isForcedSubtitle:I

.field private blacklist language:Ljava/lang/String;

.field private blacklist mime:Ljava/lang/String;

.field private blacklist rotationDegrees:I

.field private blacklist sampleRate:I

.field private blacklist trackIndex:I

.field blacklist trackName:Ljava/lang/String;

.field private blacklist trackType:I

.field private blacklist videoHeight:I

.field private blacklist videoWidth:I


# direct methods
.method public constructor blacklist <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->trackName:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->mime:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->language:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->isAutoselect:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->isDefault:I

    iput v0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->isForcedSubtitle:I

    iput-boolean v0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->hidden:Z

    return-void
.end method

.method public static blacklist createFromParcel(Landroid/os/Parcel;)Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;
    .locals 3

    new-instance v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;

    invoke-direct {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;-><init>()V

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-static {v1}, Lcom/samsung/vekit/Common/Type/TrackType;->fromInt(I)Lcom/samsung/vekit/Common/Type/TrackType;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/vekit/Common/Type/TrackType;->toSemPlayerTrackType(Lcom/samsung/vekit/Common/Type/TrackType;)I

    move-result v2

    iput v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->trackType:I

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->trackIndex:I

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->codecType:I

    const/4 v2, -0x1

    iput v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->rotationDegrees:I

    iput v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->videoWidth:I

    iput v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->videoHeight:I

    iput v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->frameRate:I

    iput v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->sampleRate:I

    iput v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->channel:I

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->hidden:Z

    sget-object v2, Lcom/samsung/vekit/Common/Type/TrackType;->VIDEO:Lcom/samsung/vekit/Common/Type/TrackType;

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->rotationDegrees:I

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->videoWidth:I

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->videoHeight:I

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    iput p0, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->frameRate:I

    return-object v0

    :cond_0
    sget-object v2, Lcom/samsung/vekit/Common/Type/TrackType;->AUDIO:Lcom/samsung/vekit/Common/Type/TrackType;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->sampleRate:I

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    iput p0, v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->channel:I

    :cond_1
    return-object v0
.end method


# virtual methods
.method public blacklist getChannel()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->channel:I

    return p0
.end method

.method public blacklist getCodecType()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->codecType:I

    return p0
.end method

.method public blacklist getFrameRate()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->frameRate:I

    return p0
.end method

.method public blacklist getIsAutoselect()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->isAutoselect:I

    return p0
.end method

.method public blacklist getIsDefault()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->isDefault:I

    return p0
.end method

.method public blacklist getIsForcedSubtitle()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->isForcedSubtitle:I

    return p0
.end method

.method public blacklist getLanguage()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->language:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getMime()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->mime:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getRotationDegrees()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->rotationDegrees:I

    return p0
.end method

.method public blacklist getSampleRate()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->sampleRate:I

    return p0
.end method

.method public blacklist getTrackIndex()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->trackIndex:I

    return p0
.end method

.method public blacklist getTrackName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->trackName:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getTrackType()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->trackType:I

    return p0
.end method

.method public blacklist getVideoHeight()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->videoHeight:I

    return p0
.end method

.method public blacklist getVideoWidth()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->videoWidth:I

    return p0
.end method

.method public blacklist isHidden()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->hidden:Z

    return p0
.end method

.method public blacklist setChannel(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->channel:I

    return-void
.end method

.method public blacklist setCodecType(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->codecType:I

    return-void
.end method

.method public blacklist setFrameRate(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->frameRate:I

    return-void
.end method

.method public blacklist setHidden(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->hidden:Z

    return-void
.end method

.method public blacklist setIsAutoselect(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->isAutoselect:I

    return-void
.end method

.method public blacklist setIsDefault(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->isDefault:I

    return-void
.end method

.method public blacklist setIsForcedSubtitle(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->isForcedSubtitle:I

    return-void
.end method

.method public blacklist setLanguage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->language:Ljava/lang/String;

    return-void
.end method

.method public blacklist setMime(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->mime:Ljava/lang/String;

    return-void
.end method

.method public blacklist setRotationDegrees(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->rotationDegrees:I

    return-void
.end method

.method public blacklist setSampleRate(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->sampleRate:I

    return-void
.end method

.method public blacklist setTrackIndex(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->trackIndex:I

    return-void
.end method

.method public blacklist setTrackName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->trackName:Ljava/lang/String;

    return-void
.end method

.method public blacklist setTrackType(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->trackType:I

    return-void
.end method

.method public blacklist setVideoHeight(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->videoHeight:I

    return-void
.end method

.method public blacklist setVideoWidth(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->videoWidth:I

    return-void
.end method
