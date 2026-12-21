.class public Lcom/samsung/vekit/Layer/LayerMode;
.super Ljava/lang/Object;
.source "LayerMode.java"


# instance fields
.field private blacklist enabled:Z

.field private blacklist viewMode:Lcom/samsung/vekit/Common/Type/ViewMode;


# direct methods
.method public constructor blacklist <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/samsung/vekit/Common/Type/ViewMode;->PREVIEW:Lcom/samsung/vekit/Common/Type/ViewMode;

    iput-object v0, p0, Lcom/samsung/vekit/Layer/LayerMode;->viewMode:Lcom/samsung/vekit/Common/Type/ViewMode;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/vekit/Layer/LayerMode;->enabled:Z

    return-void
.end method


# virtual methods
.method public blacklist getViewMode()Lcom/samsung/vekit/Common/Type/ViewMode;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Layer/LayerMode;->viewMode:Lcom/samsung/vekit/Common/Type/ViewMode;

    return-object p0
.end method

.method public blacklist isEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Layer/LayerMode;->enabled:Z

    return p0
.end method

.method public blacklist setEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Layer/LayerMode;->enabled:Z

    return-void
.end method

.method public blacklist setViewMode(Lcom/samsung/vekit/Common/Type/ViewMode;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Layer/LayerMode;->viewMode:Lcom/samsung/vekit/Common/Type/ViewMode;

    return-void
.end method
