.class public final synthetic Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

.field public final synthetic blacklist f$1:Landroid/os/ParcelFileDescriptor;

.field public final synthetic blacklist f$2:J

.field public final synthetic blacklist f$3:J

.field public final synthetic blacklist f$4:Lcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/samsung/vekit/Control/VEMediaPlayer;Landroid/os/ParcelFileDescriptor;JJLcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    iput-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$1:Landroid/os/ParcelFileDescriptor;

    iput-wide p3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$2:J

    iput-wide p5, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$3:J

    iput-object p7, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$4:Lcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .locals 7

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$0:Lcom/samsung/vekit/Control/VEMediaPlayer;

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$1:Landroid/os/ParcelFileDescriptor;

    iget-wide v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$2:J

    iget-wide v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$3:J

    iget-object v6, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;->f$4:Lcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/vekit/Control/VEMediaPlayer;->lambda$init$2$com-samsung-vekit-Control-VEMediaPlayer(Landroid/os/ParcelFileDescriptor;JJLcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;)V

    return-void
.end method
