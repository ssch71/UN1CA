.class public Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;
.super Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;
.source "ExportAudioTrackInfo.java"


# instance fields
.field private blacklist mime:Ljava/lang/String;

.field private blacklist outAudioFormat:I

.field private blacklist outChannelCount:I

.field private blacklist outSampleRate:I


# direct methods
.method public constructor blacklist <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;-><init>()V

    const v0, 0xbb80

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->outSampleRate:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->outChannelCount:I

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->outAudioFormat:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->mime:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public blacklist getMime()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->mime:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getOutAudioFormat()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->outAudioFormat:I

    return p0
.end method

.method public blacklist getOutChannelCount()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->outChannelCount:I

    return p0
.end method

.method public blacklist getOutSampleRate()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->outSampleRate:I

    return p0
.end method

.method public blacklist setMime(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->mime:Ljava/lang/String;

    return-void
.end method

.method public blacklist setOutAudioFormat(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->outAudioFormat:I

    return-void
.end method

.method public blacklist setOutChannelCount(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->outChannelCount:I

    return-void
.end method

.method public blacklist setOutSampleRate(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportAudioTrackInfo;->outSampleRate:I

    return-void
.end method
