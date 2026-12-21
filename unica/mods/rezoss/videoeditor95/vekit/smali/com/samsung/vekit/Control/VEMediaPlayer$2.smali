.class Lcom/samsung/vekit/Control/VEMediaPlayer$2;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"

# interfaces
.implements Lcom/samsung/vekit/Listener/FrameCachingListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/vekit/Control/VEMediaPlayer;->reinitializeForRebound(IILandroid/view/Surface;JJF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;


# direct methods
.method constructor blacklist <init>(Lcom/samsung/vekit/Control/VEMediaPlayer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onDecodingUpdated(J)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$400(Lcom/samsung/vekit/Control/VEMediaPlayer;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$704(Lcom/samsung/vekit/Control/VEMediaPlayer;)I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$500(Lcom/samsung/vekit/Control/VEMediaPlayer;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "startFrameCache onDecodingUpdated "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "ms, "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$700(Lcom/samsung/vekit/Control/VEMediaPlayer;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " frames cached, start rebound playback"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$402(Lcom/samsung/vekit/Control/VEMediaPlayer;Z)Z

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->startReboundPlay()Z

    return-void
.end method

.method public blacklist onFailed()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$500(Lcom/samsung/vekit/Control/VEMediaPlayer;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "startFrameCache onFailed, skip rebound playback"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$402(Lcom/samsung/vekit/Control/VEMediaPlayer;Z)Z

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {p0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$602(Lcom/samsung/vekit/Control/VEMediaPlayer;Z)Z

    return-void
.end method

.method public blacklist onSuccess()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$400(Lcom/samsung/vekit/Control/VEMediaPlayer;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$402(Lcom/samsung/vekit/Control/VEMediaPlayer;Z)Z

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$2;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->startReboundPlay()Z

    return-void
.end method
