.class public Lcom/samsung/vekit/Animation/MaskAnimation;
.super Lcom/samsung/vekit/Animation/TransitionAnimation;
.source "MaskAnimation.java"


# instance fields
.field protected blacklist featherWidth:F

.field protected blacklist mask:Lcom/samsung/vekit/Content/Content;

.field protected blacklist maskAspectRatioType:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

.field protected blacklist maskType:Lcom/samsung/vekit/Common/Type/MaskType;

.field protected blacklist maxZoom:F


# direct methods
.method public constructor blacklist <init>(Lcom/samsung/vekit/Common/VEContext;ILjava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->MASK:Lcom/samsung/vekit/Common/Type/TransitionType;

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/samsung/vekit/Animation/TransitionAnimation;-><init>(Lcom/samsung/vekit/Common/VEContext;ILjava/lang/String;Lcom/samsung/vekit/Common/Type/TransitionType;)V

    sget-object p1, Lcom/samsung/vekit/Common/Type/MaskType;->CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    iput-object p1, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->maskType:Lcom/samsung/vekit/Common/Type/MaskType;

    const/4 p1, 0x0

    iput p1, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->featherWidth:F

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->maxZoom:F

    sget-object p1, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;->PRESERVE_MASK:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    iput-object p1, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->maskAspectRatioType:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    return-void
.end method


# virtual methods
.method public blacklist getFeatherWidth()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->featherWidth:F

    return p0
.end method

.method public blacklist getMask()Lcom/samsung/vekit/Content/Content;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->mask:Lcom/samsung/vekit/Content/Content;

    return-object p0
.end method

.method public blacklist getMaskAspectRatioType()Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->maskAspectRatioType:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    return-object p0
.end method

.method public blacklist getMaskType()Lcom/samsung/vekit/Common/Type/MaskType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->maskType:Lcom/samsung/vekit/Common/Type/MaskType;

    return-object p0
.end method

.method public blacklist getMaxZoom()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->maxZoom:F

    return p0
.end method

.method public blacklist onAnimationCanceled(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "onAnimationCanceled : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0, p1}, Lcom/samsung/vekit/Animation/TransitionAnimation;->onAnimationCanceled(Ljava/lang/Object;)V

    return-void
.end method

.method public blacklist onAnimationFinished(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "onAnimationFinished : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0, p1}, Lcom/samsung/vekit/Animation/TransitionAnimation;->onAnimationFinished(Ljava/lang/Object;)V

    return-void
.end method

.method public blacklist onAnimationStarted(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "onAnimationStarted : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0, p1}, Lcom/samsung/vekit/Animation/TransitionAnimation;->onAnimationStarted(Ljava/lang/Object;)V

    return-void
.end method

.method public blacklist onAnimationUpdated(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "onAnimationUpdated : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0, p1}, Lcom/samsung/vekit/Animation/TransitionAnimation;->onAnimationUpdated(Ljava/lang/Object;)V

    return-void
.end method

.method public blacklist setFeatherWidth(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->featherWidth:F

    return-void
.end method

.method public blacklist setMask(Lcom/samsung/vekit/Content/Content;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->mask:Lcom/samsung/vekit/Content/Content;

    return-void
.end method

.method public blacklist setMaskAspectRatioType(Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->maskAspectRatioType:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    return-void
.end method

.method public blacklist setMaskType(Lcom/samsung/vekit/Common/Type/MaskType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->maskType:Lcom/samsung/vekit/Common/Type/MaskType;

    return-void
.end method

.method public blacklist setMaxZoom(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Animation/MaskAnimation;->maxZoom:F

    return-void
.end method
