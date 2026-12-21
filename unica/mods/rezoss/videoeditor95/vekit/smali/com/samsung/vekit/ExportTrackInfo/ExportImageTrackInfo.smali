.class public Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;
.super Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;
.source "ExportImageTrackInfo.java"


# instance fields
.field private blacklist height:I

.field private blacklist mime:Ljava/lang/String;

.field private blacklist width:I


# direct methods
.method public constructor blacklist <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;->width:I

    iput v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;->height:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;->mime:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public blacklist getHeight()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;->height:I

    return p0
.end method

.method public blacklist getMime()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;->mime:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getWidth()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;->width:I

    return p0
.end method

.method public blacklist setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;->height:I

    return-void
.end method

.method public blacklist setMime(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;->mime:Ljava/lang/String;

    return-void
.end method

.method public blacklist setWidth(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportImageTrackInfo;->width:I

    return-void
.end method
