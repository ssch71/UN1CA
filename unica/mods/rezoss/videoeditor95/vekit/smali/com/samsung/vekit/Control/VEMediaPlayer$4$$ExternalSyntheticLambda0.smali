.class public final synthetic Lcom/samsung/vekit/Control/VEMediaPlayer$4$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/samsung/vekit/Control/VEMediaPlayer$4;

.field public final synthetic blacklist f$1:I

.field public final synthetic blacklist f$2:I


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/samsung/vekit/Control/VEMediaPlayer$4;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/vekit/Control/VEMediaPlayer$4;

    iput p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/vekit/Control/VEMediaPlayer$4;

    iget v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4$$ExternalSyntheticLambda0;->f$1:I

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$4$$ExternalSyntheticLambda0;->f$2:I

    invoke-virtual {v0, v1, p0}, Lcom/samsung/vekit/Control/VEMediaPlayer$4;->lambda$onVideoSizeChanged$0$com-samsung-vekit-Control-VEMediaPlayer$4(II)V

    return-void
.end method
