.class Lcom/samsung/vekit/Control/VEMediaPlayer$4;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"

# interfaces
.implements Lcom/samsung/vekit/Listener/PlayerInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/vekit/Control/VEMediaPlayer;->setListener(Lcom/samsung/vekit/Listener/VEMediaPlayerListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

.field final synthetic blacklist val$listener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;


# direct methods
.method constructor blacklist <init>(Lcom/samsung/vekit/Control/VEMediaPlayer;Lcom/samsung/vekit/Listener/VEMediaPlayerListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    iput-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4;->val$listener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic blacklist lambda$onVideoSizeChanged$0$com-samsung-vekit-Control-VEMediaPlayer$4(II)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1500(Lcom/samsung/vekit/Control/VEMediaPlayer;II)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1600(Lcom/samsung/vekit/Control/VEMediaPlayer;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1700(Lcom/samsung/vekit/Control/VEMediaPlayer;)V

    :cond_1
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1800(Lcom/samsung/vekit/Control/VEMediaPlayer;II)V

    return-void
.end method

.method public blacklist onInfo(II)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4;->val$listener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-interface {p0, p1, p2}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onInfo(II)V

    return-void
.end method

.method public blacklist onVideoSizeChanged(II)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    new-instance v1, Lcom/samsung/vekit/Control/VEMediaPlayer$4$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer$4$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer$4;II)V

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->postToEventThread(Ljava/lang/Runnable;)Z

    return-void
.end method
