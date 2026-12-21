.class public final synthetic Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/samsung/vekit/Listener/CaptureFrameTaskListener;


# instance fields
.field public final synthetic blacklist f$0:Lcom/samsung/vekit/Control/VEMediaPlayer;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/samsung/vekit/Control/VEMediaPlayer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda4;->f$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    return-void
.end method


# virtual methods
.method public final blacklist onCaptureFrameReceived(ILandroid/graphics/Bitmap;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda4;->f$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    invoke-virtual {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->lambda$new$0$com-samsung-vekit-Control-VEMediaPlayer(ILandroid/graphics/Bitmap;)V

    return-void
.end method
