.class public final synthetic Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/samsung/vekit/Listener/SubtitleDataListener;


# instance fields
.field public final synthetic blacklist f$0:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/samsung/vekit/Listener/VEMediaPlayerListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda7;->f$0:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    return-void
.end method


# virtual methods
.method public final blacklist onSubtitleData(Landroid/os/Parcel;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda7;->f$0:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-interface {p0, p1}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onSubtitleData(Landroid/os/Parcel;)V

    return-void
.end method
