.class Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;
.super Ljava/lang/Object;
.source "MediaCaptureWrapper.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Control/MediaCaptureWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;


# direct methods
.method constructor blacklist <init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "surfaceChanged format: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", width: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", height: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "MediaCaptureWrapper"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p2

    if-nez p2, :cond_0

    const-string/jumbo p0, "no surface"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result p1

    if-nez p1, :cond_1

    const-string/jumbo p0, "invalid surface"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/4 p1, 0x1

    if-le p3, p1, :cond_8

    if-gt p4, p1, :cond_2

    goto/16 :goto_2

    :cond_2
    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-static {p1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$100(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string/jumbo p0, "cannot update viewport"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_3
    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-static {p1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$200(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)Lcom/samsung/vekit/Control/VEController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object p1

    iget-object p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-static {p2}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$300(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)I

    move-result p2

    const/4 v1, -0x1

    if-ne p2, v1, :cond_4

    const/4 p2, 0x0

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object p2

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-static {v2}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$300(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/samsung/vekit/Item/VideoItem;

    :goto_0
    if-nez p2, :cond_5

    const-string/jumbo p1, "no video item yet: update viewport only"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_5
    invoke-virtual {p2}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v2

    int-to-float v3, p3

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {p2}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v2

    int-to-float v4, p4

    invoke-virtual {v2, v4}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    invoke-virtual {p2}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-static {p2}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$400(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)I

    move-result p2

    const/4 v2, 0x2

    if-ne p2, v2, :cond_6

    iget-object p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-static {p2}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$500(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)I

    move-result p2

    if-eq p2, v1, :cond_6

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object p1

    iget-object p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-static {p2}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$500(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object p2

    invoke-virtual {p2, v3}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object p2

    invoke-virtual {p2, v4}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-static {p1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$200(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)Lcom/samsung/vekit/Control/VEController;

    move-result-object p1

    new-instance p2, Lcom/samsung/vekit/Common/Object/Vector4;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-direct {p2, v2, v1, p3, p4}, Lcom/samsung/vekit/Common/Object/Vector4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Lcom/samsung/vekit/Control/VEController;->setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-static {p1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$600(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string/jumbo p1, "surface changed: playback tried"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->startPlayback()V

    :cond_7
    return-void

    :cond_8
    :goto_2
    const-string/jumbo p0, "invalid surface size"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public whitelist surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "surfacecreated: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "MediaCaptureWrapper"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, p1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$002(Lcom/samsung/vekit/Control/MediaCaptureWrapper;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    return-void
.end method

.method public whitelist surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "surfaceDestroyed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "MediaCaptureWrapper"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;->this$0:Lcom/samsung/vekit/Control/MediaCaptureWrapper;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p0, p1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->access$002(Lcom/samsung/vekit/Control/MediaCaptureWrapper;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    return-void
.end method
