.class public Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;
.super Ljava/lang/Object;
.source "ExportTrackInfo.java"


# instance fields
.field private blacklist preserveOriginal:Z

.field private blacklist rewriteMode:Z

.field private blacklist sourceLayerList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/Layer/Layer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->preserveOriginal:Z

    iput-boolean v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->rewriteMode:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->sourceLayerList:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public blacklist getSourceLayerList()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/Layer/Layer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->sourceLayerList:Ljava/util/ArrayList;

    return-object p0
.end method

.method public blacklist isPreserveOriginal()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->preserveOriginal:Z

    return p0
.end method

.method public blacklist isRewriteMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->rewriteMode:Z

    return p0
.end method

.method public blacklist setDefaultSourceLayerList(Lcom/samsung/vekit/Layer/LayerGroup;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->sourceLayerList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object p0, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->sourceLayerList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/samsung/vekit/Layer/LayerGroup;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public blacklist setPreserveOriginal(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->preserveOriginal:Z

    return-void
.end method

.method public blacklist setRewriteMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->rewriteMode:Z

    return-void
.end method

.method public blacklist setSourceLayerList(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/Layer/Layer;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/vekit/ExportTrackInfo/ExportTrackInfo;->sourceLayerList:Ljava/util/ArrayList;

    return-void
.end method
