.class public Lcom/samsung/vekit/External/OffloadEventCallback;
.super Landroid/media/AudioTrack$StreamEventCallback;
.source "OffloadEventCallback.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "OffloadEventCallback"


# instance fields
.field public blacklist mAJavaAudioTrackPtr:J

.field private volatile blacklist mNativeCallbackEnabled:Z

.field public blacklist mNativeCallbackPtr:J

.field public blacklist mUserDataPtr:J


# direct methods
.method constructor blacklist <init>(JJJ)V
    .locals 1

    invoke-direct {p0}, Landroid/media/AudioTrack$StreamEventCallback;-><init>()V

    const-string/jumbo v0, "OffloadEventCallback"

    invoke-static {v0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-wide p1, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mAJavaAudioTrackPtr:J

    iput-wide p3, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mNativeCallbackPtr:J

    iput-wide p5, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mUserDataPtr:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mNativeCallbackEnabled:Z

    return-void
.end method

.method private static native blacklist native_offload_event_onStreamDataRequest(JJJI)V
.end method

.method private static native blacklist native_offload_event_onStreamPresentationEnd(JJ)V
.end method

.method private static native blacklist native_offload_event_onTearDown(JJ)V
.end method


# virtual methods
.method public whitelist onDataRequest(Landroid/media/AudioTrack;I)V
    .locals 7

    iget-boolean p1, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mNativeCallbackEnabled:Z

    if-eqz p1, :cond_0

    iget-wide v0, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mAJavaAudioTrackPtr:J

    iget-wide v2, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mNativeCallbackPtr:J

    iget-wide v4, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mUserDataPtr:J

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/samsung/vekit/External/OffloadEventCallback;->native_offload_event_onStreamDataRequest(JJJI)V

    :cond_0
    return-void
.end method

.method public whitelist onPresentationEnded(Landroid/media/AudioTrack;)V
    .locals 2

    iget-boolean p1, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mNativeCallbackEnabled:Z

    if-eqz p1, :cond_0

    iget-wide v0, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mNativeCallbackPtr:J

    iget-wide p0, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mUserDataPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/samsung/vekit/External/OffloadEventCallback;->native_offload_event_onStreamPresentationEnd(JJ)V

    :cond_0
    return-void
.end method

.method public whitelist onTearDown(Landroid/media/AudioTrack;)V
    .locals 2

    iget-boolean p1, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mNativeCallbackEnabled:Z

    if-eqz p1, :cond_0

    iget-wide v0, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mNativeCallbackPtr:J

    iget-wide p0, p0, Lcom/samsung/vekit/External/OffloadEventCallback;->mUserDataPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/samsung/vekit/External/OffloadEventCallback;->native_offload_event_onTearDown(JJ)V

    :cond_0
    return-void
.end method
