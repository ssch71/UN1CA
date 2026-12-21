.class Lcom/samsung/vekit/Control/VEMediaPlayer$1;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"

# interfaces
.implements Lcom/samsung/vekit/Listener/ItemStatusListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/vekit/Control/VEMediaPlayer;->createItemStatusListener(Lcom/samsung/vekit/Item/Item;)Lcom/samsung/vekit/Listener/ItemStatusListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

.field final synthetic blacklist val$backgroundMusicItem:Lcom/samsung/vekit/Item/Item;


# direct methods
.method constructor blacklist <init>(Lcom/samsung/vekit/Control/VEMediaPlayer;Lcom/samsung/vekit/Item/Item;)V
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

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$1;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    iput-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$1;->val$backgroundMusicItem:Lcom/samsung/vekit/Item/Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onError(Lcom/samsung/vekit/Common/Type/ItemErrorType;)V
    .locals 1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$1;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$200(Lcom/samsung/vekit/Control/VEMediaPlayer;Lcom/samsung/vekit/Common/Type/ItemErrorType;I)V

    return-void
.end method

.method public blacklist onError(Lcom/samsung/vekit/Common/Type/ItemErrorType;I)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$1;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$200(Lcom/samsung/vekit/Control/VEMediaPlayer;Lcom/samsung/vekit/Common/Type/ItemErrorType;I)V

    return-void
.end method

.method public blacklist onInfo(II)V
    .locals 1

    const/16 v0, 0x2adf

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$1;->val$backgroundMusicItem:Lcom/samsung/vekit/Item/Item;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$1;->this$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-static {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->access$300(Lcom/samsung/vekit/Control/VEMediaPlayer;II)V

    :cond_1
    :goto_0
    return-void
.end method
