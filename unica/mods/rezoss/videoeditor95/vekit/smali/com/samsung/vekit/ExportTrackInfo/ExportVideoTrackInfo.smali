.class public Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;
.super Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;
.source "ExportVideoTrackInfo.java"


# instance fields
.field private blacklist bFrameMode:Lcom/samsung/vekit/Common/Type/FrameEncodeType;

.field private blacklist bitDepth:I

.field private blacklist bitRate:I

.field private blacklist contentColorType:Lcom/samsung/vekit/Common/Type/ContentColorType;

.field private blacklist frameRate:I

.field private blacklist height:I

.field private blacklist iFrameInterval:F

.field private blacklist orientation:I

.field private blacklist referenceInfo:Lcom/samsung/vekit/Common/Object/ContentReferenceInfo;

.field private blacklist vfrMode:Z

.field private blacklist videoCodecType:Lcom/samsung/vekit/Common/Type/VideoCodecType;

.field private blacklist width:I


# direct methods
.method public constructor blacklist <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->width:I

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->height:I

    const/16 v1, 0x8

    iput v1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->bitDepth:I

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->frameRate:I

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->orientation:I

    sget-object v1, Lcom/samsung/vekit/Common/Type/VideoCodecType;->AVC:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    iput-object v1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->videoCodecType:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->bitRate:I

    sget-object v1, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    iput-object v1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->contentColorType:Lcom/samsung/vekit/Common/Type/ContentColorType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/FrameEncodeType;->AUTO:Lcom/samsung/vekit/Common/Type/FrameEncodeType;

    iput-object v1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->bFrameMode:Lcom/samsung/vekit/Common/Type/FrameEncodeType;

    new-instance v1, Lcom/samsung/vekit/Common/Object/ContentReferenceInfo;

    invoke-direct {v1}, Lcom/samsung/vekit/Common/Object/ContentReferenceInfo;-><init>()V

    iput-object v1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->referenceInfo:Lcom/samsung/vekit/Common/Object/ContentReferenceInfo;

    iput-boolean v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->vfrMode:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->iFrameInterval:F

    return-void
.end method


# virtual methods
.method public blacklist getBFrameMode()Lcom/samsung/vekit/Common/Type/FrameEncodeType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->bFrameMode:Lcom/samsung/vekit/Common/Type/FrameEncodeType;

    return-object p0
.end method

.method public blacklist getBitDepth()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->bitDepth:I

    return p0
.end method

.method public blacklist getBitRate()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->bitRate:I

    return p0
.end method

.method public blacklist getContentColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->contentColorType:Lcom/samsung/vekit/Common/Type/ContentColorType;

    return-object p0
.end method

.method public blacklist getFrameRate()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->frameRate:I

    return p0
.end method

.method public blacklist getHeight()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->height:I

    return p0
.end method

.method public blacklist getIFrameInterval()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->iFrameInterval:F

    return p0
.end method

.method public blacklist getOrientation()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->orientation:I

    return p0
.end method

.method public blacklist getReferenceInfo()Lcom/samsung/vekit/Common/Object/ContentReferenceInfo;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->referenceInfo:Lcom/samsung/vekit/Common/Object/ContentReferenceInfo;

    return-object p0
.end method

.method public blacklist getVideoCodecType()Lcom/samsung/vekit/Common/Type/VideoCodecType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->videoCodecType:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    return-object p0
.end method

.method public blacklist getWidth()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->width:I

    return p0
.end method

.method public blacklist isVfrMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->vfrMode:Z

    return p0
.end method

.method public blacklist setBFrameMode(Lcom/samsung/vekit/Common/Type/FrameEncodeType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->bFrameMode:Lcom/samsung/vekit/Common/Type/FrameEncodeType;

    return-void
.end method

.method public blacklist setBitDepth(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->bitDepth:I

    return-void
.end method

.method public blacklist setBitRate(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->bitRate:I

    return-void
.end method

.method public blacklist setContentColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->contentColorType:Lcom/samsung/vekit/Common/Type/ContentColorType;

    return-void
.end method

.method public blacklist setFrameRate(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->frameRate:I

    return-void
.end method

.method public blacklist setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->height:I

    return-void
.end method

.method public blacklist setIFrameInterval(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->iFrameInterval:F

    return-void
.end method

.method public blacklist setOrientation(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->orientation:I

    return-void
.end method

.method public blacklist setReferenceInfo(Lcom/samsung/vekit/Common/Object/ContentReferenceInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->referenceInfo:Lcom/samsung/vekit/Common/Object/ContentReferenceInfo;

    return-void
.end method

.method public blacklist setVfrMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->vfrMode:Z

    return-void
.end method

.method public blacklist setVideoCodecType(Lcom/samsung/vekit/Common/Type/VideoCodecType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->videoCodecType:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    return-void
.end method

.method public blacklist setWidth(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportVideoTrackInfo;->width:I

    return-void
.end method
