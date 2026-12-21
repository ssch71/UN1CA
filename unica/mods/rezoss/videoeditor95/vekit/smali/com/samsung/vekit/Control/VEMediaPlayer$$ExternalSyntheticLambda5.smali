.class public final synthetic Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

.field public final synthetic blacklist f$1:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/samsung/vekit/Control/VEMediaPlayer;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda5;->f$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    iput-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda5;->f$1:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda5;->f$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda5;->f$1:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0, p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->lambda$new$1$com-samsung-vekit-Control-VEMediaPlayer(Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method
