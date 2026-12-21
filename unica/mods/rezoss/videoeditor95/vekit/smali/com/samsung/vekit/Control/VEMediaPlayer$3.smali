.class Lcom/samsung/vekit/Control/VEMediaPlayer$3;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"

# interfaces
.implements Lcom/samsung/vekit/Listener/PlayerStatusListener;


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

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    iput-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->val$listener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onCodecReclaim(J)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->val$listener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-interface {p0, p1, p2}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onCodecReclaim(J)V

    return-void
.end method

.method public blacklist onError(Lcom/samsung/vekit/Common/Type/ErrorType;J)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->val$listener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-interface {p0, p1, p2, p3}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onError(Lcom/samsung/vekit/Common/Type/ErrorType;J)V

    return-void
.end method

.method public blacklist onPaused()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->val$listener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-interface {p0}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onPaused()V

    return-void
.end method

.method public blacklist onPlaybackCompleted()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updatePlayStatus()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1100(Lcom/samsung/vekit/Control/VEMediaPlayer;)I

    move-result v0

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1202(Lcom/samsung/vekit/Control/VEMediaPlayer;Z)Z

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1300(Lcom/samsung/vekit/Control/VEMediaPlayer;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1400(Lcom/samsung/vekit/Control/VEMediaPlayer;)I

    move-result v0

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    sget-object v1, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->val$listener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-interface {p0}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onPlaybackCompleted()V

    return-void

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1400(Lcom/samsung/vekit/Control/VEMediaPlayer;)I

    move-result v0

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$1410(Lcom/samsung/vekit/Control/VEMediaPlayer;)I

    :cond_3
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->startReboundPlay()Z

    move-result v0

    if-eqz v0, :cond_4

    return-void

    :cond_4
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    const-wide/16 v1, 0x0

    sget-object v3, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->play()V

    return-void
.end method

.method public blacklist onShowCompleted(J)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$3;->val$listener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-interface {p0, p1, p2}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onShowCompleted(J)V

    return-void
.end method
