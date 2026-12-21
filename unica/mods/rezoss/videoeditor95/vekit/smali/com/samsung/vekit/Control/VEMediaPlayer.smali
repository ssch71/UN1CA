.class public Lcom/samsung/vekit/Control/VEMediaPlayer;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/vekit/Control/VEMediaPlayer$State;,
        Lcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;,
        Lcom/samsung/vekit/Control/VEMediaPlayer$CodecInfosHolder;,
        Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;,
        Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;,
        Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;
    }
.end annotation


# static fields
.field private static final blacklist AUDIO_TIMESTRETCH_PITCH_MAX:F = 4.0f

.field private static final blacklist AUDIO_TIMESTRETCH_PITCH_MIN:F = 0.25f

.field private static final blacklist AUDIO_TIMESTRETCH_SPEED_MAX:F = 20.0f

.field private static final blacklist AUDIO_TIMESTRETCH_SPEED_MIN:F = 0.01f

.field private static final blacklist INFO_BGM_SET_COMPLETED:I = 0x2adf

.field private static final blacklist INSTANT_SLOW_MO_AUDIO_PITCH:F = 0.7f

.field private static final blacklist INSTANT_SLOW_MO_AUDIO_VOLUME:F = 0.4f

.field private static final blacklist KEY_PARAMETER_ADAPTIVE_ACCURATE_SEEK_THRESHOLD:I = 0x88bd

.field private static final blacklist KEY_PARAMETER_ENABLE_ALL_SUPER_SLOW_REGION:I = 0x8ca0

.field private static final blacklist KEY_PARAMETER_ENABLE_AUDIO_ERASER:I = 0x8ca1

.field private static final blacklist KEY_PARAMETER_ENABLE_HDR_TO_SDR_FHD_DOWNSCALE:I = 0x9470

.field private static final blacklist KEY_PARAMETER_EXCLUDE_AUDIO_TRACK:I = 0x88bc

.field private static final blacklist KEY_PARAMETER_HOVERING_TYPE:I = 0x7cce

.field private static final blacklist KEY_PARAMETER_NON_REALTIME:I = 0x9858

.field private static final blacklist KEY_PARAMETER_TIMED_TEXT_TRACK_TIME_SYNC:I = 0x7b0d

.field private static final blacklist KEY_PARAMETER_USE_SKIP_SILENCE_VAD:I = 0x80e9

.field private static final blacklist KEY_PARAMETER_USE_SW_AUDIO_DECODER:I = 0x80e8

.field private static final blacklist MAX_CAPTION_LAYERS:I = 0x2

.field public static final blacklist MEDIA_INFO_NO_AUDIO:I = 0x2adc

.field public static final blacklist MEDIA_INFO_NO_VIDEO:I = 0x2add

.field public static final blacklist MEDIA_INFO_SUPERSLOW_REGION:I = 0x2ade

.field public static final blacklist MEDIA_INFO_UNSUPPORTED_AUDIO:I = 0x2ac6

.field public static final blacklist MEDIA_INFO_UNSUPPORTED_VIDEO:I = 0x2ac7

.field private static final blacklist REBOUND_CACHE_INTERVAL_MS:I = 0x21

.field private static final blacklist REBOUND_PLAY_START_FRAME_COUNT:I = 0x3

.field public static final blacklist UNKNOWN_ERROR:I = -0x80000000

.field private static final blacklist kFilterLimitHeight:I = 0x438

.field private static final blacklist kFilterLimitWidth:I = 0x960


# instance fields
.field private final blacklist TAG:Ljava/lang/String;

.field private blacklist audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

.field private blacklist audioOnlyItem:Lcom/samsung/vekit/Item/Item;

.field private blacklist backwardMediaItem:Lcom/samsung/vekit/Item/VideoItem;

.field private blacklist captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

.field private blacklist captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

.field private blacklist captionTrackSlotMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist captureFrameListener:Lcom/samsung/vekit/Listener/CaptureFrameTaskListener;

.field private final blacklist captureFrameLock:Ljava/lang/Object;

.field private blacklist capturedFrame:Landroid/graphics/Bitmap;

.field private volatile blacklist controller:Lcom/samsung/vekit/Control/VEController;

.field private blacklist controllerCreationError:Ljava/lang/RuntimeException;

.field private blacklist dynamicViewingRepeatCount:I

.field private blacklist eventHandler:Landroid/os/Handler;

.field private blacklist eventThread:Landroid/os/HandlerThread;

.field private blacklist hasFragmentBgm:Z

.field private blacklist inbandTrackInfo:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist intParameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist isDynamicViewingActive:Z

.field private blacklist isReboundMode:Z

.field private blacklist layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

.field private blacklist mFilterLevel:I

.field private blacklist mFilterPath:Ljava/lang/String;

.field private blacklist mFrcEnabled:Z

.field private blacklist mIframeAvgInterval:J

.field private blacklist mIsPlaying:Z

.field private blacklist mLeftVolume:F

.field private blacklist mLooping:Z

.field private blacklist mMultimediaOnly:Z

.field private blacklist mNeedFrcSetup:Z

.field private blacklist mPlaybackDirection:I

.field private blacklist mPlaybackEffect:I

.field private blacklist mPlaybackParams:Landroid/media/PlaybackParams;

.field private blacklist mPreviousSeekType:Lcom/samsung/vekit/Common/Type/SeekType;

.field private volatile blacklist mRangeEndMs:I

.field private volatile blacklist mRangeEndReached:Z

.field private volatile blacklist mRangeStartMs:I

.field private blacklist mRightVolume:F

.field private final blacklist mSubtitleNotifyTimes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mVideoHeight:I

.field private blacklist mVideoWidth:I

.field private blacklist mediaItem:Lcom/samsung/vekit/Item/Item;

.field private blacklist mediaItemPfd:Landroid/os/ParcelFileDescriptor;

.field private blacklist mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

.field private blacklist outbandTextPfd:Landroid/os/ParcelFileDescriptor;

.field private blacklist outbandTrackInfo:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist pendingDynamicViewingConfigurations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist pendingDynamicViewingDelegatePlaybackControl:Z

.field private blacklist pendingDynamicViewingRepeatCount:I

.field private volatile blacklist playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

.field private blacklist reboundCachedFrameCount:I

.field private blacklist reboundCaching:Z

.field private final blacklist speedRegions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist state:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

.field private final blacklist stateLock:Ljava/lang/Object;

.field private final blacklist stringParameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist subtitleDataListener:Lcom/samsung/vekit/Listener/SubtitleDataListener;

.field private final blacklist subtitleNotificationRunnable:Ljava/lang/Runnable;

.field private blacklist superSlowRegions:[Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;

.field private blacklist surface:Landroid/view/Surface;

.field private blacklist timedTextListener:Lcom/samsung/vekit/Listener/TimedTextListener;


# direct methods
.method public static synthetic blacklist $r8$lambda$6oUJ-xrqGVdEZxen_N7xls6RvgM(Lcom/samsung/vekit/Control/VEMediaPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->processSubtitleNotifications()V

    return-void
.end method

.method public constructor blacklist <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;-><init>(Z)V

    return-void
.end method

.method public constructor blacklist <init>(Z)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventThread:Landroid/os/HandlerThread;

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventHandler:Landroid/os/Handler;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captureFrameLock:Ljava/lang/Object;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    sget-object v1, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->state:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const/4 v1, 0x2

    new-array v2, v1, [Lcom/samsung/vekit/Layer/CaptionLayer;

    iput-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

    new-array v1, v1, [Lcom/samsung/vekit/Item/CaptionItem;

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->speedRegions:Ljava/util/ArrayList;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLooping:Z

    const/4 v2, -0x1

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingRepeatCount:I

    new-instance v3, Landroid/media/PlaybackParams;

    invoke-direct {v3}, Landroid/media/PlaybackParams;-><init>()V

    invoke-virtual {v3}, Landroid/media/PlaybackParams;->allowDefaults()Landroid/media/PlaybackParams;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLeftVolume:F

    iput v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRightVolume:F

    iput v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackDirection:I

    iput v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackEffect:I

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeStartMs:I

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndMs:I

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndReached:Z

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isReboundMode:Z

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCaching:Z

    iput v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCachedFrameCount:I

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->hasFragmentBgm:Z

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFrcEnabled:Z

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mNeedFrcSetup:Z

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterLevel:I

    iput-boolean v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mMultimediaOnly:Z

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->stringParameters:Ljava/util/Map;

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->dynamicViewingRepeatCount:I

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isDynamicViewingActive:Z

    const-wide/16 v4, -0x1

    iput-wide v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mIframeAvgInterval:J

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mIsPlaying:Z

    sget-object v1, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPreviousSeekType:Lcom/samsung/vekit/Common/Type/SeekType;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    new-instance v1, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda3;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;)V

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->subtitleNotificationRunnable:Ljava/lang/Runnable;

    new-instance v1, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda4;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;)V

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captureFrameListener:Lcom/samsung/vekit/Listener/CaptureFrameTaskListener;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    if-nez p1, :cond_1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-eqz p1, :cond_0

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventThread:Landroid/os/HandlerThread;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventHandler:Landroid/os/Handler;

    new-instance p1, Lcom/samsung/vekit/Control/VEController;

    invoke-direct {p1}, Lcom/samsung/vekit/Control/VEController;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->create()V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo p1, "VEMediaPlayer must be created on a thread with a Looper"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p1, Landroid/os/HandlerThread;

    const-string/jumbo v0, "VEMediaPlayer"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventThread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    new-instance p1, Landroid/os/Handler;

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventHandler:Landroid/os/Handler;

    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p1, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda5;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :try_start_0
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controllerCreationError:Ljava/lang/RuntimeException;

    if-nez p1, :cond_2

    return-void

    :cond_2
    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventThread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->quit()Z

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controllerCreationError:Ljava/lang/RuntimeException;

    throw p0

    :catch_0
    move-exception p1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventThread:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quit()Z

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo v0, "Failed to create VEMediaPlayer"

    invoke-direct {p0, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0
.end method

.method static synthetic blacklist access$1100(Lcom/samsung/vekit/Control/VEMediaPlayer;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndMs:I

    return p0
.end method

.method static synthetic blacklist access$1202(Lcom/samsung/vekit/Control/VEMediaPlayer;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndReached:Z

    return p1
.end method

.method static synthetic blacklist access$1300(Lcom/samsung/vekit/Control/VEMediaPlayer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLooping:Z

    return p0
.end method

.method static synthetic blacklist access$1400(Lcom/samsung/vekit/Control/VEMediaPlayer;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->dynamicViewingRepeatCount:I

    return p0
.end method

.method static synthetic blacklist access$1410(Lcom/samsung/vekit/Control/VEMediaPlayer;)I
    .locals 2

    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->dynamicViewingRepeatCount:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->dynamicViewingRepeatCount:I

    return v0
.end method

.method static synthetic blacklist access$1500(Lcom/samsung/vekit/Control/VEMediaPlayer;II)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updateReportedVideoSizeIfChanged(II)Z

    move-result p0

    return p0
.end method

.method static synthetic blacklist access$1600(Lcom/samsung/vekit/Control/VEMediaPlayer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mMultimediaOnly:Z

    return p0
.end method

.method static synthetic blacklist access$1700(Lcom/samsung/vekit/Control/VEMediaPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updateVideoLayout()V

    return-void
.end method

.method static synthetic blacklist access$1800(Lcom/samsung/vekit/Control/VEMediaPlayer;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->dispatchVideoSizeChanged(II)V

    return-void
.end method

.method static synthetic blacklist access$200(Lcom/samsung/vekit/Control/VEMediaPlayer;Lcom/samsung/vekit/Common/Type/ItemErrorType;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->notifyItemError(Lcom/samsung/vekit/Common/Type/ItemErrorType;I)V

    return-void
.end method

.method static synthetic blacklist access$300(Lcom/samsung/vekit/Control/VEMediaPlayer;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->notifyItemInfo(II)V

    return-void
.end method

.method static synthetic blacklist access$400(Lcom/samsung/vekit/Control/VEMediaPlayer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCaching:Z

    return p0
.end method

.method static synthetic blacklist access$402(Lcom/samsung/vekit/Control/VEMediaPlayer;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCaching:Z

    return p1
.end method

.method static synthetic blacklist access$500(Lcom/samsung/vekit/Control/VEMediaPlayer;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic blacklist access$602(Lcom/samsung/vekit/Control/VEMediaPlayer;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isReboundMode:Z

    return p1
.end method

.method static synthetic blacklist access$700(Lcom/samsung/vekit/Control/VEMediaPlayer;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCachedFrameCount:I

    return p0
.end method

.method static synthetic blacklist access$704(Lcom/samsung/vekit/Control/VEMediaPlayer;)I
    .locals 1

    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCachedFrameCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCachedFrameCount:I

    return v0
.end method

.method private blacklist applyContentRange(Lcom/samsung/vekit/Item/Item;JJ)V
    .locals 10

    sub-long v0, p4, p2

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-virtual {v2}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v8

    invoke-virtual {p1, p2, p3}, Lcom/samsung/vekit/Item/Item;->setPadding(J)V

    instance-of v2, p1, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz v2, :cond_0

    move-object v2, p1

    check-cast v2, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v2, p2, p3}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    invoke-virtual {v2, p4, p5}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    invoke-virtual {v2, v0, v1}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->clearRegions()Lcom/samsung/vekit/Item/VideoItem;

    new-instance v3, Lcom/samsung/vekit/Common/Object/Region;

    iget-boolean v9, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFrcEnabled:Z

    move-wide v4, p2

    move-wide v6, p4

    invoke-direct/range {v3 .. v9}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    goto :goto_0

    :cond_0
    move-wide v4, p2

    move-wide v6, p4

    instance-of p2, p1, Lcom/samsung/vekit/Item/AudioItem;

    if-eqz p2, :cond_1

    move-object p0, p1

    check-cast p0, Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {p0, v4, v5}, Lcom/samsung/vekit/Item/AudioItem;->setStartContentTime(J)V

    invoke-virtual {p0, v6, v7}, Lcom/samsung/vekit/Item/AudioItem;->setEndContentTime(J)V

    invoke-virtual {p0, v0, v1}, Lcom/samsung/vekit/Item/AudioItem;->setDuration(J)V

    invoke-virtual {p0}, Lcom/samsung/vekit/Item/AudioItem;->clearRegions()Lcom/samsung/vekit/Item/AudioItem;

    new-instance v3, Lcom/samsung/vekit/Common/Object/Region;

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {p0, v3}, Lcom/samsung/vekit/Item/AudioItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/AudioItem;

    :goto_0
    invoke-virtual {p1}, Lcom/samsung/vekit/Item/Item;->update()V

    return-void

    :cond_1
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "applyContentRange, unsupported item type : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/Item;->getItemType()Lcom/samsung/vekit/Common/Type/ItemType;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist applyDynamicViewingConfigurations(Ljava/util/List;ZI)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;",
            ">;ZI)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    iget-object v3, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    instance-of v4, v3, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz v4, :cond_8

    check-cast v3, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v3}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v4

    check-cast v4, Lcom/samsung/vekit/Content/Video;

    if-eqz v4, :cond_7

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz p2, :cond_1

    if-lez v2, :cond_0

    iput v2, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->dynamicViewingRepeatCount:I

    iput-boolean v5, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLooping:Z

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    iput v2, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->dynamicViewingRepeatCount:I

    iput-boolean v6, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLooping:Z

    :cond_1
    :goto_0
    iput-boolean v6, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isDynamicViewingActive:Z

    iget-object v2, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    const v7, 0x88bc

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3}, Lcom/samsung/vekit/Item/VideoItem;->clearRegions()Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v4}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v2

    invoke-virtual {v3, v2}, Lcom/samsung/vekit/Item/VideoItem;->setTargetFps(I)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v7, 0x2

    if-ne v2, v7, :cond_2

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;

    invoke-virtual {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getStartTime()I

    move-result v8

    invoke-virtual {v7}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getEndTime()I

    move-result v9

    if-ne v8, v9, :cond_2

    invoke-virtual {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getEndTime()I

    move-result v8

    invoke-virtual {v7}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getStartTime()I

    move-result v7

    if-ne v8, v7, :cond_2

    iget-object v3, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->surface:Landroid/view/Surface;

    invoke-virtual {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getStartTime()I

    move-result v1

    int-to-long v4, v1

    invoke-virtual {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getEndTime()I

    move-result v1

    int-to-long v6, v1

    invoke-virtual {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getSpeedRate()F

    move-result v8

    const/16 v1, 0x780

    const/16 v2, 0x438

    invoke-virtual/range {v0 .. v8}, Lcom/samsung/vekit/Control/VEMediaPlayer;->reinitializeForRebound(IILandroid/view/Surface;JJF)V

    return-void

    :cond_2
    invoke-virtual {v4}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v2

    invoke-virtual {v4}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v7

    invoke-virtual {v4}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v8

    invoke-direct {v0, v2, v7, v8}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isAiFrcSupported(III)Z

    move-result v2

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;

    if-eqz v2, :cond_3

    invoke-virtual {v7}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getSpeedRate()F

    move-result v8

    const/high16 v9, 0x3f000000    # 0.5f

    cmpg-float v8, v8, v9

    if-gtz v8, :cond_3

    move v15, v6

    goto :goto_2

    :cond_3
    move v15, v5

    :goto_2
    if-eqz v15, :cond_4

    invoke-virtual {v4}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v5

    goto :goto_3

    :cond_4
    invoke-virtual {v4}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v7}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getSpeedRate()F

    move-result v8

    mul-float/2addr v5, v8

    float-to-int v5, v5

    :goto_3
    move/from16 v16, v5

    new-instance v9, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v7}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getStartTime()I

    move-result v5

    int-to-long v10, v5

    invoke-virtual {v7}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getEndTime()I

    move-result v5

    int-to-long v12, v5

    invoke-virtual {v7}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getSpeedRate()F

    move-result v14

    invoke-direct/range {v9 .. v16}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZI)V

    invoke-virtual {v3, v9}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    move v5, v15

    goto :goto_1

    :cond_5
    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Item/VideoItem;->setEnableFRC(Z)V

    invoke-virtual {v3}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v2

    sget-object v3, Lcom/samsung/vekit/Common/Type/ExtensionType;->EXCLUDE_AUDIO_TRACK:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v6}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    iget-object v0, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    :cond_6
    return-void

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "Dynamic viewing requires video content"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "Dynamic viewing requires a video media item"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist applyPendingDynamicViewingConfigurations()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingConfigurations:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingDelegatePlaybackControl:Z

    iget v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingRepeatCount:I

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingConfigurations:Ljava/util/List;

    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->applyDynamicViewingConfigurations(Ljava/util/List;ZI)V

    return-void
.end method

.method private blacklist clearAllParameters()V
    .locals 5

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLooping:Z

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

    aput-object v0, v3, v2

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    aput-object v0, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->hasFragmentBgm:Z

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFrcEnabled:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mNeedFrcSetup:Z

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterPath:Ljava/lang/String;

    const/4 v2, -0x1

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterLevel:I

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->backwardMediaItem:Lcom/samsung/vekit/Item/VideoItem;

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isReboundMode:Z

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCaching:Z

    iput v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCachedFrameCount:I

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mIsPlaying:Z

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeStartMs:I

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndMs:I

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndReached:Z

    sget-object v3, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    iput-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPreviousSeekType:Lcom/samsung/vekit/Common/Type/SeekType;

    new-instance v3, Landroid/media/PlaybackParams;

    invoke-direct {v3}, Landroid/media/PlaybackParams;-><init>()V

    invoke-virtual {v3}, Landroid/media/PlaybackParams;->allowDefaults()Landroid/media/PlaybackParams;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLeftVolume:F

    iput v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRightVolume:F

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->stringParameters:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->dynamicViewingRepeatCount:I

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isDynamicViewingActive:Z

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingConfigurations:Ljava/util/List;

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingDelegatePlaybackControl:Z

    iput v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingRepeatCount:I

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->speedRegions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->superSlowRegions:[Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItemPfd:Landroid/os/ParcelFileDescriptor;

    if-eqz v1, :cond_1

    :try_start_0
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "release, failed to close mediaItemPfd: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItemPfd:Landroid/os/ParcelFileDescriptor;

    :cond_1
    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->closeOutbandTextPfd()V

    return-void
.end method

.method private blacklist closeOutbandTextPfd()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTextPfd:Landroid/os/ParcelFileDescriptor;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "Failed to close outband text FD"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTextPfd:Landroid/os/ParcelFileDescriptor;

    return-void
.end method

.method private static blacklist copyPlaybackParams(Landroid/media/PlaybackParams;)Landroid/media/PlaybackParams;
    .locals 2

    new-instance v0, Landroid/media/PlaybackParams;

    invoke-direct {v0}, Landroid/media/PlaybackParams;-><init>()V

    invoke-virtual {p0}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/media/PlaybackParams;->getPitch()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/PlaybackParams;->setPitch(F)Landroid/media/PlaybackParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/media/PlaybackParams;->getAudioFallbackMode()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/media/PlaybackParams;->setAudioFallbackMode(I)Landroid/media/PlaybackParams;

    move-result-object p0

    return-object p0
.end method

.method private blacklist createItemStatusListener()Lcom/samsung/vekit/Listener/ItemStatusListener;
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->createItemStatusListener(Lcom/samsung/vekit/Item/Item;)Lcom/samsung/vekit/Listener/ItemStatusListener;

    move-result-object p0

    return-object p0
.end method

.method private blacklist createItemStatusListener(Lcom/samsung/vekit/Item/Item;)Lcom/samsung/vekit/Listener/ItemStatusListener;
    .locals 1

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$1;

    invoke-direct {v0, p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer$1;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;Lcom/samsung/vekit/Item/Item;)V

    return-object v0
.end method

.method private blacklist createPreviewInfo(Lcom/samsung/vekit/Common/Type/ContentColorType;)Lcom/samsung/vekit/Common/Object/PreviewInfo;
    .locals 5

    new-instance v0, Lcom/samsung/vekit/Common/Object/PreviewInfo;

    invoke-direct {v0, p1}, Lcom/samsung/vekit/Common/Object/PreviewInfo;-><init>(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    const v1, 0x88bd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v1

    sget-object v2, Lcom/samsung/vekit/Common/Type/ExtensionType;->ADAPTIVE_SEEK_THRESHOLD_MS:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_0
    const/16 p1, 0x3e8

    :goto_0
    invoke-virtual {v1, v2, p1}, Lcom/samsung/vekit/Common/Object/Extensions;->setInteger(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    const v1, 0x88bc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v3

    sget-object v4, Lcom/samsung/vekit/Common/Type/ExtensionType;->EXCLUDE_AUDIO_TRACK:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v4}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v2, :cond_1

    move p1, v2

    goto :goto_1

    :cond_1
    move p1, v1

    :goto_1
    invoke-virtual {v3, v4, p1}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    :cond_2
    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    const v3, 0x80e9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_4

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v3

    sget-object v4, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_SKIP_SILENCE_VAD:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v4}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v2, :cond_3

    move v1, v2

    :cond_3
    invoke-virtual {v3, v4, v1}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    :cond_4
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    const v3, 0x9470

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    sget-object p1, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->setColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    :cond_5
    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    const/16 v1, 0x7b0d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_6

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v1

    sget-object v3, Lcom/samsung/vekit/Common/Type/ExtensionType;->TIMED_TEXT_TRACK_TIME_SYNC:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, v3, p1}, Lcom/samsung/vekit/Common/Object/Extensions;->setInteger(Ljava/lang/String;I)V

    :cond_6
    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    const v1, 0x9858

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_7

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v1

    sget-object v3, Lcom/samsung/vekit/Common/Type/ExtensionType;->NON_REALTIME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, v3, p1}, Lcom/samsung/vekit/Common/Object/Extensions;->setInteger(Ljava/lang/String;I)V

    :cond_7
    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object p1

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-virtual {v1}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_8

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYBACK_SPEED:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-virtual {v4}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v4

    invoke-virtual {p1, v1, v4}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    :cond_8
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-virtual {v1}, Landroid/media/PlaybackParams;->getPitch()F

    move-result v1

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_9

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYBACK_PITCH:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-virtual {v4}, Landroid/media/PlaybackParams;->getPitch()F

    move-result v4

    invoke-virtual {p1, v1, v4}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    :cond_9
    iget v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLeftVolume:F

    cmpl-float v1, v1, v3

    if-nez v1, :cond_a

    iget v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRightVolume:F

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_b

    :cond_a
    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->LEFT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLeftVolume:F

    invoke-virtual {p1, v1, v3}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->RIGHT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRightVolume:F

    invoke-virtual {p1, v1, p0}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    :cond_b
    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object p0

    sget-object p1, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYER_PREVIEW:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    return-object v0
.end method

.method private blacklist deSelectInbandTrack(I)V
    .locals 5

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "deSelectInbandTrack: inbandTrackInfo element at index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackType()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "deSelectInbandTrack: unsupported track type "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " at index "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackIndex()I

    move-result v0

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "deSelectInbandTrack: index="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", trackId = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", type="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->deselectCaptionTrack(I)V

    return-void
.end method

.method private blacklist deSelectOutbandTrack(I)V
    .locals 5

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "deSelectOutbandTrack: outbandTrackInfo element at index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackType()I

    move-result v1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "deSelectOutbandTrack: unsupported track type "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " at index "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackIndex()I

    move-result v0

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "deSelectOutbandTrack: index="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", trackId = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", type="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->deselectCaptionTrack(I)V

    return-void
.end method

.method private blacklist deselectCaptionTrack(I)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->removeCaptionByTrackId(I)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "deselectCaptionTrack: track "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " was not selected"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private blacklist detachAndRemoveLayer(Lcom/samsung/vekit/Layer/Layer;)V
    .locals 6

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/samsung/vekit/Layer/Layer;->getChildren()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/samsung/vekit/Item/Item;

    invoke-virtual {p1, v4}, Lcom/samsung/vekit/Layer/Layer;->detach(Lcom/samsung/vekit/Item/Item;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v5

    invoke-virtual {v4}, Lcom/samsung/vekit/Item/Item;->getId()I

    move-result v4

    invoke-virtual {v5, v4}, Lcom/samsung/vekit/Manager/ItemManager;->remove(I)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Layer/LayerGroup;->detach(Lcom/samsung/vekit/Layer/Layer;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getLayerManager()Lcom/samsung/vekit/Manager/LayerManager;

    move-result-object p0

    invoke-virtual {p1}, Lcom/samsung/vekit/Layer/Layer;->getId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Manager/LayerManager;->remove(I)V

    return-void
.end method

.method public static blacklist determineFilterOutputSize(IIII)[I
    .locals 7

    const/4 v0, 0x2

    if-lez p2, :cond_8

    if-lez p3, :cond_8

    if-lez p0, :cond_8

    if-gtz p1, :cond_0

    goto :goto_4

    :cond_0
    int-to-long v1, p2

    int-to-long v3, p3

    mul-long/2addr v1, v3

    int-to-long v3, p0

    int-to-long v5, p1

    mul-long/2addr v3, v5

    cmp-long v1, v1, v3

    if-lez v1, :cond_7

    const/4 v1, 0x1

    if-ge p2, p3, :cond_1

    move v2, p3

    move p3, p2

    move p2, v2

    move v2, v1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    int-to-float v3, p2

    int-to-float v4, p3

    div-float/2addr v3, v4

    if-le p2, p0, :cond_4

    if-le p3, p1, :cond_3

    int-to-float p2, p0

    div-float/2addr p2, v3

    float-to-int p2, p2

    shr-int/2addr p2, v1

    shl-int/2addr p2, v1

    if-le p2, p1, :cond_2

    goto :goto_1

    :cond_2
    move p1, p2

    goto :goto_2

    :cond_3
    int-to-float p1, p0

    div-float/2addr p1, v3

    float-to-int p1, p1

    shr-int/2addr p1, v1

    shl-int/2addr p1, v1

    goto :goto_2

    :cond_4
    if-le p3, p1, :cond_5

    :goto_1
    int-to-float p0, p1

    mul-float/2addr p0, v3

    float-to-int p0, p0

    shr-int/2addr p0, v1

    shl-int/2addr p0, v1

    goto :goto_2

    :cond_5
    move p0, p2

    move p1, p3

    :goto_2
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-eqz v2, :cond_6

    move p3, p2

    move p2, p0

    goto :goto_3

    :cond_6
    move p3, p0

    :cond_7
    :goto_3
    filled-new-array {p2, p3}, [I

    move-result-object p0

    return-object p0

    :cond_8
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "Invalid dimensions input: Limit("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p0, "x"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "), Video("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo p1, "VEMediaPlayer"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method private blacklist dispatchSuperSlowRegionInfo()V
    .locals 2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    if-eqz p0, :cond_0

    const/16 v0, 0x2ade

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onInfo(II)V

    :cond_0
    return-void
.end method

.method private blacklist dispatchVideoSizeChanged(II)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onVideoSizeChanged(II)V

    :cond_0
    return-void
.end method

.method private blacklist dupMediaItemFd(Ljava/io/FileDescriptor;)Ljava/io/FileDescriptor;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItemPfd:Landroid/os/ParcelFileDescriptor;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V

    :cond_1
    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItemPfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setMediaItem, failed to dup fd: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_2

    :try_start_1
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_2
    return-object p1
.end method

.method private blacklist hasDecoderForMime(Ljava/lang/String;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    :cond_0
    invoke-static {}, Lcom/samsung/vekit/Control/VEMediaPlayer$CodecInfosHolder;->access$100()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v1, v3

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v7, v0

    :goto_1
    if-ge v7, v6, :cond_3

    aget-object v8, v5, v7

    invoke-virtual {p1, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "hasDecoderForMime: decoder="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "hasDecoderForMime: decoder not found, mime="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_3
    return v0
.end method

.method private blacklist initializeElements()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getLayerManager()Lcom/samsung/vekit/Manager/LayerManager;

    move-result-object v1

    sget-object v2, Lcom/samsung/vekit/Common/Type/LayerType;->MEDIA:Lcom/samsung/vekit/Common/Type/LayerType;

    const-string/jumbo v3, "MediaLayer"

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Manager/LayerManager;->create(Lcom/samsung/vekit/Common/Type/LayerType;Ljava/lang/String;)Lcom/samsung/vekit/Layer/Layer;

    move-result-object v1

    check-cast v1, Lcom/samsung/vekit/Layer/MediaLayer;

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getLayerManager()Lcom/samsung/vekit/Manager/LayerManager;

    move-result-object v1

    sget-object v2, Lcom/samsung/vekit/Common/Type/LayerType;->AUDIO:Lcom/samsung/vekit/Common/Type/LayerType;

    const-string v3, "AudioOnlyLayer"

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Manager/LayerManager;->create(Lcom/samsung/vekit/Common/Type/LayerType;Ljava/lang/String;)Lcom/samsung/vekit/Layer/Layer;

    move-result-object v1

    check-cast v1, Lcom/samsung/vekit/Layer/AudioLayer;

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getLayerGroup()Lcom/samsung/vekit/Layer/LayerGroup;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Layer/LayerGroup;->attach(Lcom/samsung/vekit/Layer/Layer;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    invoke-virtual {v0, p0}, Lcom/samsung/vekit/Layer/LayerGroup;->attach(Lcom/samsung/vekit/Layer/Layer;)V

    return-void
.end method

.method private blacklist isAiFrcSupported(III)Z
    .locals 12

    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object v0

    const-string/jumbo v1, "SEC_FLOATING_FEATURE_CAMERA_CONFIG_AIFRC_SPEC"

    invoke-virtual {v0, v1}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, ","

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x6

    if-ge v2, v3, :cond_1

    return v1

    :cond_1
    :try_start_0
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x2

    aget-object v5, v0, v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x3

    aget-object v6, v0, v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x4

    aget-object v7, v0, v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x5

    aget-object v0, v0, v8

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v8, p1

    int-to-long p1, p2

    mul-long/2addr v8, p1

    int-to-long p1, v2

    int-to-long v10, v4

    mul-long/2addr p1, v10

    cmp-long p1, v8, p1

    if-ltz p1, :cond_2

    int-to-long p1, v5

    int-to-long v4, v6

    mul-long/2addr p1, v4

    cmp-long p1, v8, p1

    if-gtz p1, :cond_2

    if-lt p3, v7, :cond_2

    if-gt p3, p0, :cond_2

    return v3

    :cond_2
    return v1

    :catch_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "isAiFrcSupported: invalid playback spec"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return v1
.end method

.method private blacklist isDoublingAiFrcSupported(III)Z
    .locals 12

    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object v0

    const-string/jumbo v1, "SEC_FLOATING_FEATURE_CAMERA_CONFIG_AIFRC_EXTENSIONS"

    invoke-virtual {v0, v1}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v2, 0x3a

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_4

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "MP_PLAYBACK_SPEC"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, ","

    const/4 v4, -0x1

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v4, 0x6

    if-ge v2, v4, :cond_2

    return v1

    :cond_2
    :try_start_0
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x2

    aget-object v5, v0, v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x3

    aget-object v6, v0, v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x4

    aget-object v7, v0, v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x5

    aget-object v0, v0, v8

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v8, p1

    int-to-long p1, p2

    mul-long/2addr v8, p1

    int-to-long p1, v2

    int-to-long v10, v4

    mul-long/2addr p1, v10

    cmp-long p1, v8, p1

    if-ltz p1, :cond_3

    int-to-long p1, v5

    int-to-long v4, v6

    mul-long/2addr p1, v4

    cmp-long p1, v8, p1

    if-gtz p1, :cond_3

    if-lt p3, v7, :cond_3

    if-gt p3, p0, :cond_3

    return v3

    :cond_3
    return v1

    :catch_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "isDoublingAiFrcSupported: invalid playback spec"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return v1
.end method

.method private blacklist isFrcScaleUpRateValid(IF)Z
    .locals 6

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v0, :cond_3

    const/4 v1, 0x2

    const-wide/high16 v2, 0x3fd0000000000000L    # 0.25

    if-eq p1, v1, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    float-to-double v4, p2

    cmpl-double v1, v4, v2

    if-nez v1, :cond_2

    goto :goto_1

    :cond_1
    float-to-double v4, p2

    cmpl-double v1, v4, v2

    if-eqz v1, :cond_3

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    cmpl-double v1, v4, v1

    if-eqz v1, :cond_3

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    cmpl-double v1, v4, v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "can not support given playbackRate("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, ")/scaleUp("

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_1
    return v0
.end method

.method private blacklist isSupportedAudioTrack(Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getMime()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/vekit/Common/Type/CodecType;->fromMime(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/CodecType;

    move-result-object v2

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->isHasAudioError()Z

    move-result p1

    if-nez p1, :cond_2

    sget-object p1, Lcom/samsung/vekit/Common/Type/CodecType;->AUDIO_CODEC_INVALID:Lcom/samsung/vekit/Common/Type/CodecType;

    if-eq v2, p1, :cond_2

    sget-object p1, Lcom/samsung/vekit/Common/Type/CodecType;->CODEC_TYPE_NONE:Lcom/samsung/vekit/Common/Type/CodecType;

    if-ne v2, p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->hasDecoderForMime(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method private blacklist isSupportedVideoTrack(Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getMime()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/vekit/Common/Type/CodecType;->fromMime(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/CodecType;

    move-result-object v2

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->isHasVideoError()Z

    move-result p1

    if-nez p1, :cond_2

    sget-object p1, Lcom/samsung/vekit/Common/Type/CodecType;->VIDEO_CODEC_INVALID:Lcom/samsung/vekit/Common/Type/CodecType;

    if-eq v2, p1, :cond_2

    sget-object p1, Lcom/samsung/vekit/Common/Type/CodecType;->CODEC_TYPE_NONE:Lcom/samsung/vekit/Common/Type/CodecType;

    if-ne v2, p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->hasDecoderForMime(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method private blacklist makeVideoClockAnchor()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "makeVideoClockAnchor, previewInfo is null"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v1

    sget-object v2, Lcom/samsung/vekit/Common/Type/ExtensionType;->EXCLUDE_AUDIO_TRACK:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    return-void
.end method

.method private blacklist notifyItemError(Lcom/samsung/vekit/Common/Type/ItemErrorType;I)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-interface {p0, p1, p2}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onItemError(Lcom/samsung/vekit/Common/Type/ItemErrorType;I)V

    :cond_0
    return-void
.end method

.method private blacklist notifyItemInfo(II)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    invoke-interface {p0, p1, p2}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onInfo(II)V

    :cond_0
    return-void
.end method

.method private blacklist postInitialVideoSize()V
    .locals 1

    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda2;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;)V

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->postToEventThread(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private blacklist processSubtitleNotifications()V
    .locals 15

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->subtitleNotificationRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getCurrentMediaPosition()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-virtual {v2}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    monitor-enter v4

    :try_start_0
    iget-object v5, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide v6, 0x7fffffffffffffffL

    move-wide v8, v6

    :cond_2
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    sub-long/2addr v11, v0

    const-wide/16 v13, 0x0

    cmp-long v13, v11, v13

    if-gtz v13, :cond_3

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    const/4 v10, 0x0

    cmpl-float v10, v2, v10

    if-lez v10, :cond_2

    long-to-double v10, v11

    const-wide v12, 0x408f400000000000L    # 1000.0

    div-double/2addr v10, v12

    float-to-double v12, v2

    div-double/2addr v10, v12

    double-to-long v10, v10

    cmp-long v12, v10, v8

    if-gez v12, :cond_2

    move-wide v8, v10

    goto :goto_0

    :cond_4
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    if-eqz v0, :cond_5

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_5

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Ljava/lang/Long;

    iget-object v5, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-interface {v0}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onSubtitleTimeNotification()V

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_6

    cmp-long v0, v8, v6

    if-gez v0, :cond_6

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventHandler:Landroid/os/Handler;

    if-eqz v0, :cond_6

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->subtitleNotificationRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_6
    :goto_2
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private blacklist reloadVideoFilterForSurface(Landroid/view/Surface;)V
    .locals 2

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mMultimediaOnly:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterPath:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "reloadVideoFilterForSurface"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->loadGraphics()V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/VEContext;->getFilterManager()Lcom/samsung/vekit/Manager/FilterManager;

    move-result-object p1

    const-string/jumbo v0, "filter"

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterPath:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/samsung/vekit/Manager/FilterManager;->create(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/vekit/Common/Object/Filter;

    move-result-object p1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/Item/Item;->setFilter(Lcom/samsung/vekit/Common/Object/Filter;)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterLevel:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Lcom/samsung/vekit/Item/Item;->setFilterIntensity(F)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {p0}, Lcom/samsung/vekit/Item/Item;->update()V

    :cond_1
    :goto_0
    return-void
.end method

.method private blacklist requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V
    .locals 1

    sget-object p0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RELEASED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq p2, p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not allowed in state "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private blacklist requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;IZ)Z

    move-result p0

    return p0
.end method

.method private blacklist requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;IZ)Z
    .locals 1

    invoke-static {p2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v0

    and-int/2addr p3, v0

    if-eqz p3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-string p3, " is not allowed in state "

    if-eqz p4, :cond_2

    iget-object p4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    if-eqz p0, :cond_1

    sget-object p1, Lcom/samsung/vekit/Common/Type/ErrorType;->PLAYER_START_FAILED:Lcom/samsung/vekit/Common/Type/ErrorType;

    const-wide/16 p2, 0x0

    invoke-interface {p0, p1, p2, p3}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onError(Lcom/samsung/vekit/Common/Type/ErrorType;J)V

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private blacklist resetInternal()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->state:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZING:Lcom/samsung/vekit/Control/VEMediaPlayer$State;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, v2, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string/jumbo v2, "reset interrupted"

    invoke-direct {v1, v2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->state:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RESET_IN_PROGRESS:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq v1, v2, :cond_3

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->state:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RESET_IN_PROGRESS:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    iput-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->state:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->clearAllParameters()V

    if-nez v1, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "reset state is IDLE"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    :try_start_3
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->finalizeController()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->release()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    return-void

    :catch_1
    move-exception v0

    sget-object v1, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->ERROR:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {p0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    throw v0

    :cond_3
    :try_start_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "reset is already in progress"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method private blacklist resetReportedVideoSize()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    iput v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    return-void
.end method

.method private blacklist selectInbandTrack(I)V
    .locals 7

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "selectInbandTrack: inbandTrackInfo element at index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_1

    const/4 v3, 0x4

    if-eq v1, v3, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "selectInbandTrack: unsupported track type "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " at index "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getMediaItem()Lcom/samsung/vekit/Item/Item;

    move-result-object v3

    if-nez v3, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "selectInbandTrack: media item is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackIndex()I

    move-result v0

    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "selectInbandTrack: index="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", trackId = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", type="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ne v1, v2, :cond_3

    invoke-virtual {v3, v0}, Lcom/samsung/vekit/Item/Item;->setAudioTrackIndex(I)V

    invoke-virtual {v3}, Lcom/samsung/vekit/Item/Item;->update()V

    return-void

    :cond_3
    invoke-virtual {v3}, Lcom/samsung/vekit/Item/Item;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v2

    if-nez v2, :cond_4

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "selectInbandTrack: content is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->prepareCaption(I)Z

    invoke-static {}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->builder()Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/samsung/vekit/Content/Content;->getFd()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->fd(Ljava/io/FileDescriptor;)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/samsung/vekit/Content/Content;->getFileOffset()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->fileOffset(J)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/samsung/vekit/Content/Content;->getFileLength()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->fileLength(J)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->trackId(I)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v0

    invoke-static {v1}, Lcom/samsung/vekit/Common/Type/CaptionTrackType;->fromSemPlayerTrackType(I)Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->captionTrackType(Lcom/samsung/vekit/Common/Type/CaptionTrackType;)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getDuration()I

    move-result v1

    int-to-long v3, v1

    invoke-virtual {v0, v3, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->duration(J)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v0

    instance-of v1, v2, Lcom/samsung/vekit/Content/Video;

    if-eqz v1, :cond_5

    check-cast v2, Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v2}, Lcom/samsung/vekit/Content/Video;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->filePath(Ljava/lang/String;)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    goto :goto_0

    :cond_5
    instance-of v1, v2, Lcom/samsung/vekit/Content/Audio;

    if-eqz v1, :cond_6

    check-cast v2, Lcom/samsung/vekit/Content/Audio;

    invoke-virtual {v2}, Lcom/samsung/vekit/Content/Audio;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->filePath(Ljava/lang/String;)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    :cond_6
    :goto_0
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->build()Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->createItemStatusListener()Lcom/samsung/vekit/Listener/ItemStatusListener;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setCaptionItem(Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->timedTextListener:Lcom/samsung/vekit/Listener/TimedTextListener;

    invoke-virtual {p0, p1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setTimedTextListener(ILcom/samsung/vekit/Listener/TimedTextListener;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->subtitleDataListener:Lcom/samsung/vekit/Listener/SubtitleDataListener;

    invoke-virtual {p0, p1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setSubtitleDataListener(ILcom/samsung/vekit/Listener/SubtitleDataListener;)V

    return-void
.end method

.method private blacklist selectOutbandTrack(I)V
    .locals 5

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "selectOutbandTrack: outbandTrackInfo element at index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackType()I

    move-result v1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "selectOutbandTrack: unsupported track type "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " at index "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackIndex()I

    move-result v0

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "selectOutbandTrack: index="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", trackId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", type="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->prepareCaption(I)Z

    invoke-static {}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->builder()Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTextPfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->fd(Ljava/io/FileDescriptor;)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->fileOffset(J)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v2

    const-wide v3, 0x7ffffffffffffffL

    invoke-virtual {v2, v3, v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->fileLength(J)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->trackId(I)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v0

    invoke-static {v1}, Lcom/samsung/vekit/Common/Type/CaptionTrackType;->fromSemPlayerTrackType(I)Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->captionTrackType(Lcom/samsung/vekit/Common/Type/CaptionTrackType;)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getDuration()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->duration(J)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->build()Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->createItemStatusListener()Lcom/samsung/vekit/Listener/ItemStatusListener;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setCaptionItem(Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->timedTextListener:Lcom/samsung/vekit/Listener/TimedTextListener;

    invoke-virtual {p0, p1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setTimedTextListener(ILcom/samsung/vekit/Listener/TimedTextListener;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->subtitleDataListener:Lcom/samsung/vekit/Listener/SubtitleDataListener;

    invoke-virtual {p0, p1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setSubtitleDataListener(ILcom/samsung/vekit/Listener/SubtitleDataListener;)V

    return-void
.end method

.method private blacklist setMediaItem(Lcom/samsung/vekit/Common/Type/ContentType;Lcom/samsung/vekit/ContentExtractor/Parameter/Params;Lcom/samsung/vekit/Listener/ItemStatusListener;Z)V
    .locals 6

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Control/VEMediaPlayer$5;->$SwitchMap$com$samsung$vekit$Common$Type$ContentType:[I

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Type/ContentType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    const-string/jumbo v3, "DefaultContent"

    if-eq v1, v2, :cond_2

    const/4 p4, 0x2

    if-eq v1, p4, :cond_0

    return-void

    :cond_0
    check-cast p2, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object p4

    invoke-virtual {p4, p1, v3}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object p1

    check-cast p1, Lcom/samsung/vekit/Content/Audio;

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getFilePath()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Lcom/samsung/vekit/Content/Audio;->setFilePath(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getFd()Ljava/io/FileDescriptor;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/samsung/vekit/Control/VEMediaPlayer;->dupMediaItemFd(Ljava/io/FileDescriptor;)Ljava/io/FileDescriptor;

    move-result-object p4

    invoke-virtual {p1, p4}, Lcom/samsung/vekit/Content/Audio;->setFd(Ljava/io/FileDescriptor;)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getFileOffset()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/samsung/vekit/Content/Audio;->setFileOffset(J)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getFileLength()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/samsung/vekit/Content/Audio;->setFileLength(J)V

    invoke-virtual {p1}, Lcom/samsung/vekit/Content/Audio;->update()V

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object p4

    sget-object v0, Lcom/samsung/vekit/Common/Type/ItemType;->AUDIO:Lcom/samsung/vekit/Common/Type/ItemType;

    const-string v1, "AudioItem"

    invoke-virtual {p4, v0, v1}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object p4

    check-cast p4, Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {p4, p1}, Lcom/samsung/vekit/Item/AudioItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getDuration()J

    move-result-wide p1

    invoke-virtual {p4, p1, p2}, Lcom/samsung/vekit/Item/AudioItem;->setDuration(J)V

    if-eqz p3, :cond_1

    invoke-virtual {p4, p3}, Lcom/samsung/vekit/Item/AudioItem;->setStatusListener(Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    :cond_1
    invoke-virtual {p4}, Lcom/samsung/vekit/Item/AudioItem;->update()V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    invoke-virtual {p1, p4}, Lcom/samsung/vekit/Layer/AudioLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    iput-object p4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    return-void

    :cond_2
    check-cast p2, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v1

    invoke-virtual {v1, p1, v3}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object p1

    check-cast p1, Lcom/samsung/vekit/Content/Video;

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/samsung/vekit/Content/Video;->setFilePath(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFd()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->dupMediaItemFd(Ljava/io/FileDescriptor;)Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/samsung/vekit/Content/Video;->setFd(Ljava/io/FileDescriptor;)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFileOffset()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/samsung/vekit/Content/Video;->setFileOffset(J)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFileLength()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/samsung/vekit/Content/Video;->setFileLength(J)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/samsung/vekit/Content/Video;->setWidth(I)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/samsung/vekit/Content/Video;->setHeight(I)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getContentColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/samsung/vekit/Content/Video;->setColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/samsung/vekit/Content/Video;->setFrameRate(I)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/samsung/vekit/Content/Video;->setDuration(J)V

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "colorType previewInfo : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v3}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " contentColorType : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getContentColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " contentFrameRate : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " contentDuration : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Lcom/samsung/vekit/Content/Video;->update()V

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v1

    sget-object v2, Lcom/samsung/vekit/Common/Type/ItemType;->VIDEO:Lcom/samsung/vekit/Common/Type/ItemType;

    const-string/jumbo v3, "VideoItem"

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v1

    check-cast v1, Lcom/samsung/vekit/Item/VideoItem;

    if-nez p4, :cond_3

    const/16 p4, -0xa

    invoke-virtual {v1, p4}, Lcom/samsung/vekit/Item/VideoItem;->setAudioTrackIndex(I)V

    :cond_3
    invoke-virtual {v1, p1}, Lcom/samsung/vekit/Item/VideoItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object p1

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p1, p4}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object p1

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p1, p4}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setPadding(J)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/samsung/vekit/Item/VideoItem;->setTargetFps(I)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterPath:Ljava/lang/String;

    if-eqz p1, :cond_4

    iget p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterLevel:I

    if-lez p1, :cond_4

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getFilterManager()Lcom/samsung/vekit/Manager/FilterManager;

    move-result-object p1

    const-string/jumbo p4, "filter"

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterPath:Ljava/lang/String;

    invoke-virtual {p1, p4, v0}, Lcom/samsung/vekit/Manager/FilterManager;->create(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/vekit/Common/Object/Filter;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/samsung/vekit/Item/VideoItem;->setFilter(Lcom/samsung/vekit/Common/Object/Filter;)V

    iget p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterLevel:I

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Lcom/samsung/vekit/Item/VideoItem;->setFilterIntensity(F)V

    :cond_4
    if-eqz p3, :cond_5

    invoke-virtual {v1, p3}, Lcom/samsung/vekit/Item/VideoItem;->setStatusListener(Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    :cond_5
    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {p1}, Lcom/samsung/vekit/Layer/MediaLayer;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object p1

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1, p3}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {p1}, Lcom/samsung/vekit/Layer/MediaLayer;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object p1

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {p1}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {p1, v1}, Lcom/samsung/vekit/Layer/MediaLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    iput-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    return-void
.end method

.method private static blacklist toPlayerSuperSlowRegions([Lcom/samsung/vekit/Common/Object/SuperSlowRegion;)[Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;

    const/4 v2, 0x0

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    aget-object v3, p0, v2

    new-instance v4, Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;->getRegionType()I

    move-result v5

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;->getStartTime()I

    move-result v6

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;->getEndTime()I

    move-result v3

    invoke-direct {v4, v5, v6, v3, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;-><init>(IIILcom/samsung/vekit/Control/VEMediaPlayer$1;)V

    aput-object v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private blacklist updateReportedVideoSizeIfChanged(II)Z
    .locals 2

    const/4 v0, 0x0

    if-lez p1, :cond_2

    if-gtz p2, :cond_0

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    if-ne v1, p1, :cond_1

    iget v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    if-ne v1, p2, :cond_1

    return v0

    :cond_1
    iput p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    iput p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "updateReportedVideoSizeIfChanged (w "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", h "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method private blacklist updateVideoLayout()V
    .locals 8

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    iget v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    iget v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    const/4 v4, -0x1

    if-eq v2, v4, :cond_2

    if-ne v3, v4, :cond_3

    :cond_2
    invoke-virtual {v1}, Lcom/samsung/vekit/Content/Content;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Lcom/samsung/vekit/Content/Content;->getHeight()I

    move-result v3

    :cond_3
    iget-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isReboundMode:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "updateVideoLayout rebound mode"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/VEContext;->getNativeInterface()Lcom/samsung/vekit/Common/NativeInterfaceWrapper;

    move-result-object v1

    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->surface:Landroid/view/Surface;

    invoke-virtual {v1, v4, v2, v3}, Lcom/samsung/vekit/Common/NativeInterfaceWrapper;->setSurfaceGeometry(Landroid/view/Surface;II)V

    new-instance v1, Lcom/samsung/vekit/Common/Object/Vector4;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v1, v5, v4, v6, v7}, Lcom/samsung/vekit/Common/Object/Vector4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V

    invoke-virtual {p0, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setVideoBufferSize(II)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object p0

    int-to-float v1, v2

    int-to-float v2, v3

    invoke-virtual {p0, v1, v2}, Lcom/samsung/vekit/Panel/Panel;->setSize(FF)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->update()V

    return-void

    :cond_4
    invoke-direct {p0, v0, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updateVideoLayoutForFilter(Lcom/samsung/vekit/Item/Item;II)V

    return-void
.end method

.method private blacklist updateVideoLayoutForFilter(Lcom/samsung/vekit/Item/Item;II)V
    .locals 8

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateVideoLayout filter mode"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x438

    if-ge p2, p3, :cond_0

    const/16 v1, 0x780

    goto :goto_0

    :cond_0
    if-ne p2, p3, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    const/16 v1, 0x260

    :goto_0
    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->surface:Landroid/view/Surface;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v2}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/VEContext;->getNativeInterface()Lcom/samsung/vekit/Common/NativeInterfaceWrapper;

    move-result-object v2

    iget-object v5, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->surface:Landroid/view/Surface;

    invoke-virtual {v2, v5}, Lcom/samsung/vekit/Common/NativeInterfaceWrapper;->getSurfaceSize(Landroid/view/Surface;)[I

    move-result-object v2

    if-eqz v2, :cond_2

    array-length v5, v2

    const/4 v6, 0x2

    if-lt v5, v6, :cond_2

    aget v5, v2, v4

    if-lez v5, :cond_2

    aget v2, v2, v3

    if-lez v2, :cond_2

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "updateVideoLayout: using Surface size - width: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", height: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v1, v2

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "updateVideoLayout: failed to get valid Surface size, using fallback 1080x"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    move v5, v0

    :goto_1
    const/16 v2, 0x960

    invoke-static {v2, v0, p2, p3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->determineFilterOutputSize(IIII)[I

    move-result-object p2

    new-instance p3, Lcom/samsung/vekit/Common/Object/Vector4;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {p3, v0, v2, v6, v7}, Lcom/samsung/vekit/Common/Object/Vector4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V

    aget p3, p2, v4

    aget p2, p2, v3

    invoke-virtual {p0, p3, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setVideoBufferSize(II)V

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/Item;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object p0

    int-to-float p2, v5

    int-to-float p3, v1

    invoke-virtual {p0, p2, p3}, Lcom/samsung/vekit/Panel/Panel;->setSize(FF)V

    instance-of p0, p1, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz p0, :cond_4

    move-object p0, p1

    check-cast p0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {p0}, Lcom/samsung/vekit/Item/VideoItem;->getTargetFps()I

    move-result p2

    const/16 p3, 0x3c

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/samsung/vekit/Item/VideoItem;->setTargetFps(I)V

    :cond_4
    invoke-virtual {p1}, Lcom/samsung/vekit/Item/Item;->update()V

    return-void
.end method

.method private blacklist validateDynamicViewingConfigurations(Ljava/util/List;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;",
            ">;ZI)V"
        }
    .end annotation

    if-eqz p1, :cond_6

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5

    if-ltz p3, :cond_4

    const/16 p0, 0x64

    if-gt p3, p0, :cond_4

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getStartTime()I

    move-result p3

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->getEndTime()I

    move-result p1

    if-ge p3, p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "DynamicViewingConfiguration startTimeMs is equal or greater than endTimeMs in not delegated"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/NullPointerException;

    const-string/jumbo p1, "dynamicViewingConfigs contains null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    return-void

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "repeatCount must be between 0 and 100"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "dynamicViewingConfigs is empty."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/NullPointerException;

    const-string/jumbo p1, "dynamicViewingConfigs can not be null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static blacklist validatePlaybackRange(II)V
    .locals 3

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    if-ltz p0, :cond_2

    if-ltz p1, :cond_2

    if-gt p0, p1, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setPlaybackRange, startTimeMs : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is bigger than endTimeMs : "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "setPlaybackRange, startTimeMs and endTimeMs must be both non-negative or both -1"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public blacklist addRegion(IIII)V
    .locals 6

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->speedRegions:Ljava/util/ArrayList;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;

    const/4 v5, 0x0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;-><init>(IIIILcom/samsung/vekit/Control/VEMediaPlayer$1;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public blacklist addTimedTextSource(Ljava/io/FileDescriptor;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "addTimedTextSource"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZING:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->closeOutbandTextPfd()V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTextPfd:Landroid/os/ParcelFileDescriptor;

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "addTimedTextSource mimeType = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->builder()Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTextPfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->fd(Ljava/io/FileDescriptor;)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->fileOffset(J)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object p1

    const-wide v0, 0x7ffffffffffffffL

    invoke-virtual {p1, v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->fileLength(J)Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams$CaptionParamsBuilder;->build()Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;

    move-result-object p1

    new-instance p2, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-direct {p2, p1, v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;-><init>(Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;Ljava/util/ArrayList;)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;->execute()Z

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    iget-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    if-eqz p1, :cond_1

    const-string/jumbo p0, "addTimedTextSource: Failed to get track info from file"

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "addTimedTextSource: found "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " tracks"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist applyRegion(II)Z
    .locals 8

    const/4 p1, 0x1

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eq p2, v1, :cond_0

    move v2, p1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    :try_start_0
    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->speedRegions:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v0

    :cond_1
    if-ge v5, v4, :cond_3

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string/jumbo v7, "Mismatched input of data."

    if-eqz v2, :cond_2

    :try_start_1
    invoke-static {v6}, Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;->access$900(Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;)I

    move-result v6

    if-ne v6, v1, :cond_1

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    invoke-static {p1, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->speedRegions:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return v0

    :cond_2
    :try_start_2
    invoke-static {v6}, Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;->access$900(Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;)I

    move-result v6

    if-eq v6, v1, :cond_1

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    invoke-static {p1, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_3
    if-eqz v2, :cond_5

    if-lt p2, p1, :cond_4

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->speedRegions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-le p2, v1, :cond_5

    :cond_4
    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "Invalid representative Super Slow region index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :cond_5
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->speedRegions:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return p1

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->speedRegions:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    throw p1
.end method

.method public blacklist create()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->create()V

    return-void
.end method

.method public blacklist deselectTrack(I)V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "deselectTrack"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/2addr v0, v1

    if-ltz p1, :cond_3

    if-lt p1, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    invoke-direct {p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->deSelectInbandTrack(I)V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->deSelectOutbandTrack(I)V

    return-void

    :cond_3
    :goto_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "deselectTrack: index "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " out of range [0, "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "]"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public whitelist test-api finalize()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->finalizeController()V

    return-void
.end method

.method public blacklist generateAudioItem(Ljava/io/FileDescriptor;JJ)Lcom/samsung/vekit/Item/AudioItem;
    .locals 7

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Common/Type/ContentType;->AUDIO:Lcom/samsung/vekit/Common/Type/ContentType;

    const-string/jumbo v2, "DefaultBgmAudio"

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Content/Audio;

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/Content/Audio;->setFd(Ljava/io/FileDescriptor;)V

    invoke-virtual {v0, p2, p3}, Lcom/samsung/vekit/Content/Audio;->setFileOffset(J)V

    invoke-virtual {v0, p4, p5}, Lcom/samsung/vekit/Content/Audio;->setFileLength(J)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Audio;->update()V

    invoke-virtual {p0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object p0

    sget-object v1, Lcom/samsung/vekit/Common/Type/ItemType;->AUDIO:Lcom/samsung/vekit/Common/Type/ItemType;

    const-string/jumbo v2, "DefaultBgmAudioItem"

    invoke-virtual {p0, v1, v2}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Item/AudioItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    new-instance v1, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/io/FileDescriptor;JJ)V

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getDuration()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/samsung/vekit/Item/AudioItem;->setDuration(J)V

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/vekit/Item/AudioItem;->update()V

    return-object p0
.end method

.method public blacklist generateAudioItem(Ljava/lang/String;)Lcom/samsung/vekit/Item/AudioItem;
    .locals 3

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Common/Type/ContentType;->AUDIO:Lcom/samsung/vekit/Common/Type/ContentType;

    const-string/jumbo v2, "DefaultBgmAudio"

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Content/Audio;

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/Content/Audio;->setFilePath(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Audio;->update()V

    invoke-virtual {p0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object p0

    sget-object v1, Lcom/samsung/vekit/Common/Type/ItemType;->AUDIO:Lcom/samsung/vekit/Common/Type/ItemType;

    const-string/jumbo v2, "DefaultBgmAudioItem"

    invoke-virtual {p0, v1, v2}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Item/AudioItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    new-instance v0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    invoke-direct {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getDuration()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/vekit/Item/AudioItem;->setDuration(J)V

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/vekit/Item/AudioItem;->update()V

    return-object p0
.end method

.method public blacklist generateAudioItem(Ljava/io/FileDescriptor;)V
    .locals 6

    const-wide/16 v2, 0x0

    const-wide v4, 0x7ffffffffffffffL

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/vekit/Control/VEMediaPlayer;->generateAudioItem(Ljava/io/FileDescriptor;JJ)Lcom/samsung/vekit/Item/AudioItem;

    return-void
.end method

.method public blacklist generateFragmentAudioItem(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)Lcom/samsung/vekit/Item/FragmentAudioItem;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/samsung/vekit/Item/FragmentAudioItem;"
        }
    .end annotation

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v1

    sget-object v2, Lcom/samsung/vekit/Common/Type/ContentType;->FRAGMENT_AUDIO:Lcom/samsung/vekit/Common/Type/ContentType;

    const-string/jumbo v3, "DefaultFragmentAudio"

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/samsung/vekit/Content/FragmentAudio;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x1

    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x2

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x3

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, p1, v1, p3}, Lcom/samsung/vekit/Content/FragmentAudio;->setPaths(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)V

    new-instance p2, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    invoke-direct {p2, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;)V

    new-instance p1, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    invoke-direct {p1, p3}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p2

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p2, :cond_4

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_0
    if-ge v3, v4, :cond_3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v3, v3, 0x1

    check-cast v6, Ljava/lang/String;

    new-instance v7, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    invoke-direct {v7, v6}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v7}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object v9

    if-nez v9, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v7}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object v6

    invoke-virtual {v6}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getDuration()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "Failed to retrieve fragment body audio information: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p3

    :cond_3
    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getDuration()J

    move-result-wide v3

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;->getDuration()J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, Lcom/samsung/vekit/Content/FragmentAudio;->setDurations(JLjava/util/ArrayList;J)V

    invoke-virtual {v2}, Lcom/samsung/vekit/Content/FragmentAudio;->update()V

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object p0

    sget-object p1, Lcom/samsung/vekit/Common/Type/ItemType;->FRAGMENT_AUDIO:Lcom/samsung/vekit/Common/Type/ItemType;

    const-string/jumbo p2, "DefaultFragmentAudioItem"

    invoke-virtual {p0, p1, p2}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Item/FragmentAudioItem;

    invoke-virtual {p0, v2}, Lcom/samsung/vekit/Item/FragmentAudioItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    invoke-virtual {p0, v8}, Lcom/samsung/vekit/Item/FragmentAudioItem;->setEnableAutoDuration(Z)V

    invoke-virtual {p0}, Lcom/samsung/vekit/Item/FragmentAudioItem;->update()V

    return-object p0

    :cond_4
    :goto_2
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "Failed to retrieve fragment audio information"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p3
.end method

.method public blacklist getAudioSessionId()I
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RELEASED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "getAudioSessionId called after release"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->getAudioSessionId()I

    move-result p0

    return p0
.end method

.method public blacklist getBackgroundMusicItem()Lcom/samsung/vekit/Item/Item;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    return-object p0
.end method

.method public blacklist getController()Lcom/samsung/vekit/Control/VEController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    return-object p0
.end method

.method public blacklist getCurrentFrame()Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, -0x1

    invoke-virtual {p0, v0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getCurrentFrame(II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getCurrentFrame(II)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getCurrentFrame(IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getCurrentFrame(IIZ)Landroid/graphics/Bitmap;
    .locals 10

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "getCurrentFrame"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    const-string/jumbo v1, "getCurrentFrame"

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "attempt to perform getCurrentFrame in wrong state : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_0
    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    iget p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    :cond_1
    if-ne p2, v0, :cond_2

    iget p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    :cond_2
    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    if-gt p1, v0, :cond_3

    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    if-le p2, v0, :cond_4

    :cond_3
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "getCurrentFrame: requested "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "x"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " exceeds video size; using "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "x"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    iget p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    :cond_4
    move v4, p1

    move v5, p2

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captureFrameLock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iput-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->capturedFrame:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    if-eqz p3, :cond_5

    :try_start_1
    sget-object v8, Lcom/samsung/vekit/Task/CaptureFrameTask$CaptureType;->SUPERHDR_FRAME:Lcom/samsung/vekit/Task/CaptureFrameTask$CaptureType;

    iget-object v9, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captureFrameListener:Lcom/samsung/vekit/Listener/CaptureFrameTaskListener;

    const/4 v6, -0x1

    const/4 v7, -0x1

    invoke-virtual/range {v3 .. v9}, Lcom/samsung/vekit/Control/VEController;->captureSuperHDRFrame(IIIILcom/samsung/vekit/Task/CaptureFrameTask$CaptureType;Lcom/samsung/vekit/Listener/CaptureFrameTaskListener;)V

    goto :goto_0

    :cond_5
    iget-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captureFrameListener:Lcom/samsung/vekit/Listener/CaptureFrameTaskListener;

    invoke-virtual {v3, v4, v5, p2}, Lcom/samsung/vekit/Control/VEController;->captureLatestFrame(IILcom/samsung/vekit/Listener/CaptureFrameTaskListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    :try_start_2
    iget-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captureFrameLock:Ljava/lang/Object;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p2, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    :try_start_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    :goto_1
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->capturedFrame:Landroid/graphics/Bitmap;

    monitor-exit p1

    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public blacklist getCurrentMediaPosition()J
    .locals 2

    const-string/jumbo v0, "getCurrentMediaPosition"

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->getCurrentMediaPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getDuration()I
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "getDuration"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getMediaItem()Lcom/samsung/vekit/Item/Item;

    move-result-object v0

    if-eqz v0, :cond_2

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndMs:I

    if-ltz p0, :cond_1

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/vekit/Content/Content;->getDuration()J

    move-result-wide v0

    :goto_0
    long-to-int p0, v0

    return p0

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->getDuration()J

    move-result-wide v0

    goto :goto_0

    :cond_2
    return v1
.end method

.method public blacklist getLastRenderedVideoPosition()J
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "getLastRenderedVideoPosition"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    const/4 v3, 0x1

    invoke-direct {p0, v1, v0, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;IZ)Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->getLastRenderedVideoPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getMediaItem()Lcom/samsung/vekit/Item/Item;
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    return-object p0
.end method

.method public blacklist getPlaybackDirection()I
    .locals 2

    const-string/jumbo v0, "getPlaybackDirection"

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "getPlaybackDirection unsupported"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackDirection:I

    return p0
.end method

.method public blacklist getPlaybackEffect()I
    .locals 2

    const-string/jumbo v0, "getPlaybackEffect()"

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "getPlaybackEffect unsupported"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackEffect:I

    return p0
.end method

.method public blacklist getPlaybackParams()Landroid/media/PlaybackParams;
    .locals 2

    const-string/jumbo v0, "getPlaybackParams"

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-static {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->copyPlaybackParams(Landroid/media/PlaybackParams;)Landroid/media/PlaybackParams;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->state:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public blacklist getSelectedTrack(I)I
    .locals 6

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "getSelectedTrack"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "getSelectedTrack trackType = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    move v3, v0

    :goto_0
    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackType()I

    move-result v4

    if-ne v4, v2, :cond_1

    return v3

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x2

    if-ne p1, v3, :cond_7

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getMediaItem()Lcom/samsung/vekit/Item/Item;

    move-result-object p1

    if-nez p1, :cond_3

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "getSelectedTrack, item is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_3
    invoke-virtual {p1}, Lcom/samsung/vekit/Item/Item;->getAudioTrackIndex()I

    move-result p1

    if-eq p1, v1, :cond_4

    return p1

    :cond_4
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    :cond_5
    if-ge v0, p1, :cond_6

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    check-cast v2, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackType()I

    move-result v4

    if-ne v4, v3, :cond_5

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;->getTrackIndex()I

    move-result p0

    return p0

    :cond_6
    return v1

    :cond_7
    const/4 v0, 0x3

    if-lt p1, v0, :cond_d

    const/4 v0, 0x6

    if-gt p1, v0, :cond_d

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_3

    :cond_8
    invoke-static {p1}, Lcom/samsung/vekit/Common/Type/CaptionTrackType;->fromSemPlayerTrackType(I)Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    move-result-object p1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v4, :cond_9

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ltz v5, :cond_9

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-le v5, v2, :cond_a

    goto :goto_1

    :cond_a
    iget-object v5, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v3, v5, v3

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/samsung/vekit/Item/CaptionItem;->getCaptionTrackType()Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    move-result-object v3

    if-ne v3, p1, :cond_9

    sget-object v0, Lcom/samsung/vekit/Common/Type/CaptionTrackType;->SUBTITLE:Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    if-eq p1, v0, :cond_c

    sget-object v0, Lcom/samsung/vekit/Common/Type/CaptionTrackType;->TIMEDTEXT:Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    if-ne p1, v0, :cond_b

    goto :goto_2

    :cond_b
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/2addr p1, p0

    return p1

    :cond_c
    :goto_2
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_d
    :goto_3
    return v1
.end method

.method public blacklist getState()Lcom/samsung/vekit/Common/State/VEKitState;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->getState()Lcom/samsung/vekit/Common/State/VEKitState;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getSuperSlowRegions()[Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->superSlowRegions:[Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;

    return-object p0
.end method

.method public blacklist getTrackInfo()Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "getTrackInfo"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "getTrackInfo: inband size = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", outband size = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public blacklist hasCaptionLayer(I)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public blacklist init(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "init"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    if-eqz p1, :cond_2

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZING:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    new-instance v1, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;

    move-object v2, p0

    move-wide v4, p2

    move-wide v6, p4

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda1;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;Landroid/os/ParcelFileDescriptor;JJLcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;)V

    invoke-virtual {v2, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->postToEventThread(Ljava/lang/Runnable;)Z

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo p1, "VEMediaPlayer event thread is not running"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "init FileDescriptor is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist initialize(Lcom/samsung/vekit/Common/Type/FrameworkLoadType;Lcom/samsung/vekit/Common/Type/ViewMode;Landroid/view/Surface;IIII)V
    .locals 8

    :try_start_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/samsung/vekit/Control/VEController;->initializeController(Lcom/samsung/vekit/Common/Type/FrameworkLoadType;Lcom/samsung/vekit/Common/Type/ViewMode;Landroid/view/Surface;IIII)V

    sget-object p1, Lcom/samsung/vekit/Common/Type/FrameworkLoadType;->MULTIMEDIA_ONLY:Lcom/samsung/vekit/Common/Type/FrameworkLoadType;

    if-ne v1, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mMultimediaOnly:Z

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->initializeElements()V

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object p1

    sget-object p2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-ne p1, p2, :cond_1

    sget-object p1, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->ERROR:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {p0, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    throw p1
.end method

.method public blacklist isCaptionEnabled(I)Z
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object p0, p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist isLooping()Z
    .locals 2

    const-string/jumbo v0, "isLooping"

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-boolean p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLooping:Z

    return p0
.end method

.method public blacklist isPlaying()Z
    .locals 2

    const-string/jumbo v0, "isPlaying"

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-boolean v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCaching:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    iget-boolean p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mIsPlaying:Z

    return p0
.end method

.method public blacklist isVideoDeflickerSupported()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "isVideoDeflickerSupported"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Content/Video;

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "isVideoDeflickerSupported, video is null"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_1
    new-instance v1, Lcom/samsung/android/media/SemMediaPostProcessor$ProcessingFormat;

    invoke-direct {v1}, Lcom/samsung/android/media/SemMediaPostProcessor$ProcessingFormat;-><init>()V

    const-string/jumbo v2, "width"

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/media/SemMediaPostProcessor$ProcessingFormat;->setInteger(Ljava/lang/String;I)V

    const-string/jumbo v2, "height"

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/media/SemMediaPostProcessor$ProcessingFormat;->setInteger(Ljava/lang/String;I)V

    const-string/jumbo v2, "fps"

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/media/SemMediaPostProcessor$ProcessingFormat;->setInteger(Ljava/lang/String;I)V

    const-string/jumbo v2, "input-color"

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/media/SemMediaPostProcessor$ProcessingFormat;->setInteger(Ljava/lang/String;I)V

    const-string/jumbo v2, "output-color"

    invoke-virtual {v1, v2, v3}, Lcom/samsung/android/media/SemMediaPostProcessor$ProcessingFormat;->setInteger(Ljava/lang/String;I)V

    invoke-static {v3, v1}, Lcom/samsung/android/media/SemMediaPostProcessor;->isSupported(ILcom/samsung/android/media/SemMediaPostProcessor$ProcessingFormat;)Z

    move-result v1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "isVideoDeflickerSupported() width : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", height : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", fps : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isSupported : "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "isVideoDeflickerSupported, mediaItem is null"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public blacklist isVideoSuperResolutionSupported()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "isVideoSuperResolutionSupported"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    const/4 p0, 0x0

    return p0
.end method

.method synthetic blacklist lambda$init$2$com-samsung-vekit-Control-VEMediaPlayer(Landroid/os/ParcelFileDescriptor;JJLcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;)V
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v9, p6

    const-string/jumbo v0, "init: no playable audio or video track, trackCount="

    :try_start_0
    invoke-direct {v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->resetReportedVideoSize()V

    new-instance v2, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    invoke-virtual/range {p1 .. p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    sget-object v8, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_IAMF:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    move-wide/from16 v4, p2

    move-wide/from16 v6, p4

    invoke-direct/range {v2 .. v8}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)V

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    move-result v3

    if-eqz v3, :cond_f

    iget-object v3, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getTrackInfos()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v3, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v10

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object v11

    if-eqz v10, :cond_0

    invoke-virtual {v10}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getIFrameAvgInterval()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    invoke-virtual {v10}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getIFrameAvgInterval()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->mIframeAvgInterval:J

    :cond_0
    invoke-direct {v1, v10}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isSupportedVideoTrack(Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;)Z

    move-result v12

    invoke-direct {v1, v11}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isSupportedAudioTrack(Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;)Z

    move-result v13

    if-nez v12, :cond_1

    if-nez v13, :cond_1

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->ERROR:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-object v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/samsung/vekit/Common/Type/ItemErrorType;->CORRUPTED_IN_DECODING:Lcom/samsung/vekit/Common/Type/ItemErrorType;

    const/high16 v2, -0x80000000

    invoke-direct {v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->notifyItemError(Lcom/samsung/vekit/Common/Type/ItemErrorType;I)V

    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-interface {v9, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;->onInitCompleted(Ljava/util/ArrayList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual/range {p1 .. p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception v0

    iget-object v1, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "Failed to close media file descriptor"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_1
    const/4 v0, 0x1

    const/4 v14, 0x0

    if-nez v10, :cond_2

    move v15, v0

    goto :goto_0

    :cond_2
    move v15, v14

    :goto_0
    if-eqz v10, :cond_3

    :try_start_6
    invoke-virtual {v10}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSuperSlow()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v10}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getSuperSlowRegions()[Lcom/samsung/vekit/Common/Object/SuperSlowRegion;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->toPlayerSuperSlowRegions([Lcom/samsung/vekit/Common/Object/SuperSlowRegion;)[Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;

    move-result-object v2

    iput-object v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->superSlowRegions:[Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->superSlowRegions:[Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;

    :goto_1
    if-eqz v15, :cond_4

    sget-object v2, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    goto :goto_2

    :cond_4
    invoke-virtual {v10}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getContentColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v2

    :goto_2
    invoke-direct {v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->createPreviewInfo(Lcom/samsung/vekit/Common/Type/ContentColorType;)Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    sget-object v2, Lcom/samsung/vekit/Common/Type/FrameworkLoadType;->MULTIMEDIA_ONLY:Lcom/samsung/vekit/Common/Type/FrameworkLoadType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/ViewMode;->PREVIEW:Lcom/samsung/vekit/Common/Type/ViewMode;

    iget-object v4, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->surface:Landroid/view/Surface;

    const/16 v7, 0x780

    const/16 v8, 0x438

    const/16 v5, 0x780

    const/16 v6, 0x780

    invoke-virtual/range {v1 .. v8}, Lcom/samsung/vekit/Control/VEMediaPlayer;->initialize(Lcom/samsung/vekit/Common/Type/FrameworkLoadType;Lcom/samsung/vekit/Common/Type/ViewMode;Landroid/view/Surface;IIII)V

    if-eqz v15, :cond_5

    invoke-direct {v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->createItemStatusListener()Lcom/samsung/vekit/Listener/ItemStatusListener;

    move-result-object v0

    invoke-virtual {v1, v11, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getMediaItem()Lcom/samsung/vekit/Item/Item;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Item/AudioItem;

    new-instance v2, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/AudioItem;->getStartContentTime()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/AudioItem;->getEndContentTime()J

    move-result-wide v5

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v0, v2}, Lcom/samsung/vekit/Item/AudioItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/AudioItem;->update()V

    goto :goto_4

    :cond_5
    sget-object v2, Lcom/samsung/vekit/Common/Type/ContentType;->VIDEO:Lcom/samsung/vekit/Common/Type/ContentType;

    invoke-direct {v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->createItemStatusListener()Lcom/samsung/vekit/Listener/ItemStatusListener;

    move-result-object v3

    if-eqz v11, :cond_6

    goto :goto_3

    :cond_6
    move v0, v14

    :goto_3
    invoke-direct {v1, v2, v10, v3, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Lcom/samsung/vekit/Common/Type/ContentType;Lcom/samsung/vekit/ContentExtractor/Parameter/Params;Lcom/samsung/vekit/Listener/ItemStatusListener;Z)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getMediaItem()Lcom/samsung/vekit/Item/Item;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-static {v0, v10}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;->apply(Lcom/samsung/vekit/Item/VideoItem;Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;)Z

    move-result v2

    if-nez v2, :cond_7

    new-instance v15, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v16

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v18

    const/high16 v20, 0x3f800000    # 1.0f

    const/16 v21, 0x0

    invoke-direct/range {v15 .. v21}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v0, v15}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    :cond_7
    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/vekit/Content/Content;->getWidth()I

    move-result v2

    iput v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/vekit/Content/Content;->getHeight()I

    move-result v2

    iput v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    :goto_4
    invoke-direct {v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->applyPendingDynamicViewingConfigurations()V

    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterPath:Ljava/lang/String;

    if-eqz v0, :cond_8

    iget v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterLevel:I

    invoke-virtual {v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setVideoFilter(Ljava/lang/String;I)V

    :cond_8
    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    if-eqz v0, :cond_c

    if-eqz v10, :cond_9

    if-nez v12, :cond_a

    const/16 v2, 0x2ac7

    invoke-interface {v0, v2, v14}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onInfo(II)V

    goto :goto_5

    :cond_9
    const/16 v2, 0x2add

    invoke-interface {v0, v2, v14}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onInfo(II)V

    :cond_a
    :goto_5
    if-eqz v11, :cond_b

    if-nez v13, :cond_c

    const/16 v2, 0x2ac6

    invoke-interface {v0, v2, v14}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onInfo(II)V

    goto :goto_6

    :cond_b
    const/16 v2, 0x2adc

    invoke-interface {v0, v2, v14}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onInfo(II)V

    :cond_c
    :goto_6
    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-interface {v9, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;->onInitCompleted(Ljava/util/ArrayList;)V

    invoke-direct {v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->postInitialVideoSize()V

    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->superSlowRegions:[Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;

    if-eqz v0, :cond_d

    invoke-direct {v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->dispatchSuperSlowRegionInfo()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :cond_d
    :try_start_7
    iget-object v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    :try_start_8
    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    invoke-virtual/range {p1 .. p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_2

    return-void

    :catchall_1
    move-exception v0

    :try_start_a
    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :try_start_b
    throw v0
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_2

    :cond_e
    :try_start_c
    new-instance v0, Ljava/io/IOException;

    const-string/jumbo v2, "No media tracks"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string/jumbo v2, "Failed to retrieve media information"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    goto :goto_8

    :catch_1
    move-exception v0

    :try_start_d
    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->ERROR:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    invoke-interface {v9, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;->onError(Ljava/lang/Exception;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :try_start_e
    iget-object v2, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_2

    :try_start_f
    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    :try_start_10
    invoke-virtual/range {p1 .. p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_2

    goto :goto_7

    :catchall_3
    move-exception v0

    :try_start_11
    monitor-exit v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    :try_start_12
    throw v0
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_2

    :catch_2
    move-exception v0

    iget-object v1, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "Failed to close media file descriptor"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_7
    return-void

    :goto_8
    :try_start_13
    iget-object v3, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_3

    :try_start_14
    iget-object v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_4

    :try_start_15
    invoke-virtual/range {p1 .. p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_3

    goto :goto_9

    :catchall_4
    move-exception v0

    :try_start_16
    monitor-exit v3
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_4

    :try_start_17
    throw v0
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_3

    :catch_3
    move-exception v0

    iget-object v1, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "Failed to close media file descriptor"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_9
    throw v2
.end method

.method synthetic blacklist lambda$new$0$com-samsung-vekit-Control-VEMediaPlayer(ILandroid/graphics/Bitmap;)V
    .locals 0

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captureFrameLock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iput-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->capturedFrame:Landroid/graphics/Bitmap;

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captureFrameLock:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method synthetic blacklist lambda$new$1$com-samsung-vekit-Control-VEMediaPlayer(Ljava/util/concurrent/CountDownLatch;)V
    .locals 1

    :try_start_0
    new-instance v0, Lcom/samsung/vekit/Control/VEController;

    invoke-direct {v0}, Lcom/samsung/vekit/Control/VEController;-><init>()V

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->create()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_1
    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controllerCreationError:Ljava/lang/RuntimeException;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :goto_0
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    throw p0
.end method

.method synthetic blacklist lambda$postInitialVideoSize$4$com-samsung-vekit-Control-VEMediaPlayer()V
    .locals 2

    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoWidth:I

    iget v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mVideoHeight:I

    invoke-direct {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->dispatchVideoSizeChanged(II)V

    return-void
.end method

.method synthetic blacklist lambda$seekTo$3$com-samsung-vekit-Control-VEMediaPlayer(J)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/samsung/vekit/Listener/VEMediaPlayerListener;->onShowCompleted(J)V

    :cond_0
    return-void
.end method

.method public blacklist loadGraphics()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->loadGraphics()V

    return-void
.end method

.method public blacklist loadMultimedia()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->loadMultimedia()V

    return-void
.end method

.method public blacklist pause()V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "pause"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    const/4 v3, 0x1

    invoke-direct {p0, v1, v0, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;IZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->pause()V

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updatePlayStatus()V

    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    return-void
.end method

.method public blacklist play()V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "play"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    const/4 v3, 0x1

    invoke-direct {p0, v1, v0, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;IZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCaching:Z

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "play, deferred until frame caching starts"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndReached:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "play, restart from playback range start : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeStartMs:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeStartMs:I

    int-to-long v0, v0

    sget-object v2, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {p0, v0, v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)V

    :cond_2
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->play()V

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updatePlayStatus()V

    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->processSubtitleNotifications()V

    return-void
.end method

.method public blacklist postToEventThread(Ljava/lang/Runnable;)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public blacklist prepareCaption(I)Z
    .locals 7

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "prepareCaption: already prepared for trackId: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " at slotIndex: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    const/4 v3, 0x2

    const/4 v4, -0x1

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

    aget-object v3, v3, v2

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    move v2, v4

    :goto_1
    if-ne v2, v4, :cond_3

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "prepareCaption: no available slotIndex for trackId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", max 2 layers reached"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_3
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "prepareCaption: captionLayer at slotIndex "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " for trackId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getLayerManager()Lcom/samsung/vekit/Manager/LayerManager;

    move-result-object v3

    sget-object v4, Lcom/samsung/vekit/Common/Type/LayerType;->CAPTION:Lcom/samsung/vekit/Common/Type/LayerType;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "CaptionLayer_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/samsung/vekit/Manager/LayerManager;->create(Lcom/samsung/vekit/Common/Type/LayerType;Ljava/lang/String;)Lcom/samsung/vekit/Layer/Layer;

    move-result-object v3

    check-cast v3, Lcom/samsung/vekit/Layer/CaptionLayer;

    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    invoke-virtual {v4, v3}, Lcom/samsung/vekit/Layer/LayerGroup;->attach(Lcom/samsung/vekit/Layer/Layer;)V

    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

    aput-object v3, v4, v2

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v0

    sget-object v4, Lcom/samsung/vekit/Common/Type/ItemType;->CAPTION:Lcom/samsung/vekit/Common/Type/ItemType;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "CaptionItem_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {v3, v0}, Lcom/samsung/vekit/Layer/CaptionLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    aput-object v0, v3, v2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v1
.end method

.method public blacklist reinitializeForRebound(IILandroid/view/Surface;JJF)V
    .locals 22

    move-object/from16 v0, p0

    const/4 v1, 0x0

    cmpg-float v1, p8, v1

    if-lez v1, :cond_3

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->backwardMediaItem:Lcom/samsung/vekit/Item/VideoItem;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v3, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v3, v1}, Lcom/samsung/vekit/Layer/MediaLayer;->detach(Lcom/samsung/vekit/Item/Item;)V

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v1}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v1

    iget-object v3, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->backwardMediaItem:Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v3}, Lcom/samsung/vekit/Item/VideoItem;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/samsung/vekit/Manager/ItemManager;->remove(I)V

    iput-object v2, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->backwardMediaItem:Lcom/samsung/vekit/Item/VideoItem;

    :cond_0
    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    instance-of v3, v1, Lcom/samsung/vekit/Item/VideoItem;

    if-nez v3, :cond_1

    iget-object v0, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "reinitializeForRebound, mediaItem is null or not a VideoItem"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    move-object v8, v1

    check-cast v8, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v8}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/samsung/vekit/Content/Video;

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->pause()V

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v10

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-direct {v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->detachAndRemoveLayer(Lcom/samsung/vekit/Layer/Layer;)V

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    invoke-direct {v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->detachAndRemoveLayer(Lcom/samsung/vekit/Layer/Layer;)V

    iput-object v2, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {v10}, Lcom/samsung/vekit/Common/VEContext;->getNativeInterface()Lcom/samsung/vekit/Common/NativeInterfaceWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/NativeInterfaceWrapper;->finalizeFramework()V

    sget-object v1, Lcom/samsung/vekit/Common/Type/FrameworkLoadType;->BOTH:Lcom/samsung/vekit/Common/Type/FrameworkLoadType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/ViewMode;->PREVIEW:Lcom/samsung/vekit/Common/Type/ViewMode;

    move/from16 v6, p1

    move/from16 v7, p2

    move/from16 v4, p1

    move/from16 v5, p2

    move-object/from16 v3, p3

    invoke-virtual/range {v0 .. v7}, Lcom/samsung/vekit/Control/VEMediaPlayer;->initialize(Lcom/samsung/vekit/Common/Type/FrameworkLoadType;Lcom/samsung/vekit/Common/Type/ViewMode;Landroid/view/Surface;IIII)V

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/VEContext;->getNativeInterface()Lcom/samsung/vekit/Common/NativeInterfaceWrapper;

    move-result-object v1

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v2

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v4

    invoke-virtual {v1, v3, v2, v4}, Lcom/samsung/vekit/Common/NativeInterfaceWrapper;->setSurfaceGeometry(Landroid/view/Surface;II)V

    invoke-virtual {v0, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setSurface(Landroid/view/Surface;)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v1

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setVideoBufferSize(II)V

    new-instance v1, Lcom/samsung/vekit/Common/Object/Vector4;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v1, v3, v4, v5, v6}, Lcom/samsung/vekit/Common/Object/Vector4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v1

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v3

    invoke-virtual {v10}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v4

    sget-object v5, Lcom/samsung/vekit/Common/Type/ContentType;->CACHED_VIDEO:Lcom/samsung/vekit/Common/Type/ContentType;

    const-string v6, "CachedContent"

    invoke-virtual {v4, v5, v6}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object v4

    check-cast v4, Lcom/samsung/vekit/Content/CachedVideo;

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getFilePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setFilePath(Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getFd()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setFd(Ljava/io/FileDescriptor;)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getFileOffset()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/samsung/vekit/Content/CachedVideo;->setFileOffset(J)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getFileLength()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/samsung/vekit/Content/CachedVideo;->setFileLength(J)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setWidth(I)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setHeight(I)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getDuration()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/samsung/vekit/Content/CachedVideo;->setDuration(J)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getDuration()J

    move-result-wide v5

    const-wide/16 v11, 0x0

    cmp-long v5, v5, v11

    if-gtz v5, :cond_2

    iget-object v5, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "source duration is "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getDuration()J

    move-result-wide v13

    invoke-virtual {v6, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ", source length may have been lost by rebound re-entry"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setFrameRate(I)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getOrientation()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setOrientation(I)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->is360()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->set360(Z)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->isSlowMotion()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setSlowMotion(Z)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getSlowVideoInfo()Lcom/samsung/vekit/Common/Object/SlowVideoInfo;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setSlowVideoInfo(Lcom/samsung/vekit/Common/Object/SlowVideoInfo;)V

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getRecordingMode()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setRecordingMode(I)V

    new-instance v13, Lcom/samsung/vekit/Content/CachedVideo$FrameCachingInfo;

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v18

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v19

    const/16 v20, 0x21

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v21

    move-wide/from16 v14, p4

    move-wide/from16 v16, p6

    invoke-direct/range {v13 .. v21}, Lcom/samsung/vekit/Content/CachedVideo$FrameCachingInfo;-><init>(JJIIILcom/samsung/vekit/Common/Type/ContentColorType;)V

    invoke-virtual {v4, v13}, Lcom/samsung/vekit/Content/CachedVideo;->setFrameCachingInfo(Lcom/samsung/vekit/Content/CachedVideo$FrameCachingInfo;)V

    invoke-virtual {v4}, Lcom/samsung/vekit/Content/CachedVideo;->update()V

    sub-long v5, p6, p4

    long-to-float v7, v5

    div-float v7, v7, p8

    float-to-long v13, v7

    iget-object v7, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v7}, Lcom/samsung/vekit/Layer/MediaLayer;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v7

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v7, v15}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    iget-object v7, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v7}, Lcom/samsung/vekit/Layer/MediaLayer;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v7

    invoke-virtual {v9}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v7, v9}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    iget-object v7, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v7}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    invoke-virtual {v10}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v7

    sget-object v9, Lcom/samsung/vekit/Common/Type/ItemType;->VIDEO:Lcom/samsung/vekit/Common/Type/ItemType;

    invoke-virtual {v8}, Lcom/samsung/vekit/Item/VideoItem;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v7, v9, v15}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v7

    check-cast v7, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v7, v4}, Lcom/samsung/vekit/Item/VideoItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    sget-object v9, Lcom/samsung/vekit/Common/Type/PlaybackType;->FORWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    invoke-virtual {v7, v9}, Lcom/samsung/vekit/Item/VideoItem;->setPlaybackType(Lcom/samsung/vekit/Common/Type/PlaybackType;)V

    invoke-virtual {v7}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v9

    int-to-float v1, v1

    invoke-virtual {v9, v1}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v7}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v9

    int-to-float v3, v3

    invoke-virtual {v9, v3}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    move v15, v3

    invoke-virtual {v8}, Lcom/samsung/vekit/Item/VideoItem;->getPadding()J

    move-result-wide v2

    invoke-virtual {v7, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setPadding(J)V

    invoke-virtual {v8}, Lcom/samsung/vekit/Item/VideoItem;->getTargetFps()I

    move-result v2

    invoke-virtual {v7, v2}, Lcom/samsung/vekit/Item/VideoItem;->setTargetFps(I)V

    invoke-virtual {v7, v11, v12}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    invoke-virtual {v7, v5, v6}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    new-instance v2, Lcom/samsung/vekit/Common/Object/Region;

    const-wide/16 v16, 0x0

    const/4 v3, 0x0

    move/from16 p6, p8

    move-object/from16 p1, v2

    move/from16 p7, v3

    move-wide/from16 p4, v5

    move-wide/from16 p2, v16

    invoke-direct/range {p1 .. p7}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    move-object/from16 v5, p1

    move-wide/from16 v2, p4

    invoke-virtual {v7, v5}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v7, v13, v14}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    invoke-virtual {v7}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    invoke-virtual {v10}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v5

    sget-object v6, Lcom/samsung/vekit/Common/Type/ItemType;->VIDEO:Lcom/samsung/vekit/Common/Type/ItemType;

    invoke-virtual {v8}, Lcom/samsung/vekit/Item/VideoItem;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v6, v10}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v5

    check-cast v5, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v5, v4}, Lcom/samsung/vekit/Item/VideoItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    sget-object v4, Lcom/samsung/vekit/Common/Type/PlaybackType;->BACKWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    invoke-virtual {v5, v4}, Lcom/samsung/vekit/Item/VideoItem;->setPlaybackType(Lcom/samsung/vekit/Common/Type/PlaybackType;)V

    invoke-virtual {v5}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v5}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v1

    invoke-virtual {v1, v15}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    invoke-virtual {v5, v11, v12}, Lcom/samsung/vekit/Item/VideoItem;->setPadding(J)V

    invoke-virtual {v8}, Lcom/samsung/vekit/Item/VideoItem;->getTargetFps()I

    move-result v1

    invoke-virtual {v5, v1}, Lcom/samsung/vekit/Item/VideoItem;->setTargetFps(I)V

    invoke-virtual {v5, v11, v12}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    invoke-virtual {v5, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    new-instance v1, Lcom/samsung/vekit/Common/Object/Region;

    const-wide/16 v10, 0x0

    const/4 v4, 0x0

    move-object/from16 p1, v1

    move/from16 p7, v4

    move-wide/from16 p2, v10

    invoke-direct/range {p1 .. p7}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v5, v1}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v5, v13, v14}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    invoke-virtual {v5}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iput-object v7, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    iput-object v5, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->backwardMediaItem:Lcom/samsung/vekit/Item/VideoItem;

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v1, v7}, Lcom/samsung/vekit/Layer/MediaLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v1, v5}, Lcom/samsung/vekit/Layer/MediaLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v1}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCaching:Z

    const/4 v9, 0x0

    iput v9, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->reboundCachedFrameCount:I

    iput-boolean v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isReboundMode:Z

    new-instance v1, Lcom/samsung/vekit/Control/VEMediaPlayer$2;

    invoke-direct {v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer$2;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;)V

    invoke-virtual {v7, v1}, Lcom/samsung/vekit/Item/VideoItem;->startFrameCache(Lcom/samsung/vekit/Listener/FrameCachingListener;)V

    return-void

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "playbackSpeed must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist release()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "release"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RELEASED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq v0, v1, :cond_1

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->resetInternal()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->release()V

    :goto_0
    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RELEASED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventHandler:Landroid/os/Handler;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_2
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->eventThread:Landroid/os/HandlerThread;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quit()Z

    :cond_3
    :goto_1
    return-void
.end method

.method public blacklist removeAllCaptions()V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

    aget-object v1, v1, v0

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    aget-object v2, v2, v0

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Layer/CaptionLayer;->detach(Lcom/samsung/vekit/Item/Item;)V

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    aput-object v3, v1, v0

    :cond_0
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Layer/LayerGroup;->detach(Lcom/samsung/vekit/Layer/Layer;)V

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

    aput-object v3, v1, v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    invoke-virtual {v0}, Lcom/samsung/vekit/Layer/LayerGroup;->update()V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "removeAllCaptions: all caption layers removed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist removeCaptionByTrackId(I)V
    .locals 6

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "removeCaption: trackId "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not found, nothing to detach"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    iget-object v3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "removeCaption: detaching captionItem from captionLayer for trackId: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " at slotIndex: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Layer/CaptionLayer;->detach(Lcom/samsung/vekit/Item/Item;)V

    :cond_1
    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    invoke-virtual {v2, v1}, Lcom/samsung/vekit/Layer/LayerGroup;->detach(Lcom/samsung/vekit/Layer/Layer;)V

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    invoke-virtual {v1}, Lcom/samsung/vekit/Layer/LayerGroup;->update()V

    :cond_2
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionLayers:[Lcom/samsung/vekit/Layer/CaptionLayer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x0

    aput-object v3, v1, v2

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput-object v3, v1, v0

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "removeCaption: captionLayer removed successfully for trackId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist removeCaptionByTrackType(I)V
    .locals 7

    invoke-static {p1}, Lcom/samsung/vekit/Common/Type/CaptionTrackType;->fromSemPlayerTrackType(I)Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    move-result-object p1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "removeCaption: removing all captions with type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v3, :cond_0

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ltz v4, :cond_0

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    array-length v6, v5

    if-ge v4, v6, :cond_0

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object v2, v5, v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/CaptionItem;->getCaptionTrackType()Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    move-result-object v2

    if-ne v2, p1, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "removeCaption: marked trackId "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " for removal (type: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->removeCaptionByTrackId(I)V

    goto :goto_1

    :cond_2
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "removeCaption: completed removal of captions with type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist removeOutbandTimedTextSources()V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "removeOutbandTimedTextSources"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->removeCaptionByTrackType(I)V

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->closeOutbandTextPfd()V

    return-void
.end method

.method public blacklist reset()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "reset"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->resetInternal()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->create()V

    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    return-void
.end method

.method public blacklist scheduleSubtitleNotifyAt(J)V
    .locals 5

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "scheduleSubtitleNotifyAt"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    const-string/jumbo v1, "scheduleSubtitleNotifyAt"

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v3, v3, p1

    if-gtz v3, :cond_1

    const/4 v0, 0x0

    :cond_2
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mSubtitleNotifyTimes:Ljava/util/List;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->processSubtitleNotifications()V

    :cond_4
    :goto_1
    return-void
.end method

.method public blacklist seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)V
    .locals 7

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "seekTo"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    const/4 v3, 0x1

    invoke-direct {p0, v1, v0, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;IZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isReboundMode:Z

    if-eqz v0, :cond_1

    iget-object p3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "ignore seek while rebound"

    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p3, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;J)V

    invoke-virtual {p0, p3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->postToEventThread(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndReached:Z

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPreviousSeekType:Lcom/samsung/vekit/Common/Type/SeekType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/SeekType;->VIDEO_PREVIEW:Lcom/samsung/vekit/Common/Type/SeekType;

    if-eq v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updatePlayStatus()V

    :cond_2
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->pause()V

    :cond_3
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getMediaItem()Lcom/samsung/vekit/Item/Item;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->getItemStartTime()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->getItemEndTime()J

    move-result-wide v5

    goto :goto_0

    :cond_4
    const-wide/16 v5, -0x1

    move-wide v3, v1

    :goto_0
    cmp-long v0, p1, v3

    if-gez v0, :cond_5

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Attempt to seek to before start of playable range seekTimeMs : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", startTimeMs : "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-wide p1, v3

    goto :goto_1

    :cond_5
    cmp-long v0, v5, v1

    if-ltz v0, :cond_7

    cmp-long v0, p1, v5

    if-lez v0, :cond_7

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Attempt to seek to past end of playable range seekTimeMs : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", endTimeMs : "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p1, Lcom/samsung/vekit/Common/Type/SeekType;->VIDEO_PREVIEW:Lcom/samsung/vekit/Common/Type/SeekType;

    if-eq p3, p1, :cond_6

    move-wide p1, v5

    goto :goto_1

    :cond_6
    const-wide/16 p1, 0x1

    sub-long p1, v5, p1

    :cond_7
    :goto_1
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0, p1, p2, p3}, Lcom/samsung/vekit/Control/VEController;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)Lcom/samsung/vekit/Control/VEController;

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->show()V

    iget-boolean p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mIsPlaying:Z

    if-eqz p1, :cond_8

    sget-object p1, Lcom/samsung/vekit/Common/Type/SeekType;->VIDEO_PREVIEW:Lcom/samsung/vekit/Common/Type/SeekType;

    if-eq p3, p1, :cond_8

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->play()V

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updatePlayStatus()V

    :cond_8
    iput-object p3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPreviousSeekType:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->processSubtitleNotifications()V

    return-void
.end method

.method public blacklist selectTrack(I)V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "selectTrack"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->outbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/2addr v0, v1

    if-ltz p1, :cond_3

    if-lt p1, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    invoke-direct {p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->selectInbandTrack(I)V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->selectOutbandTrack(I)V

    return-void

    :cond_3
    :goto_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "selectTrack: index "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " out of range [0, "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "]"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist setAudioAttributes(Landroid/media/AudioAttributes;)V
    .locals 3

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setAudioAttributes"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEController;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    return-void
.end method

.method public blacklist setAudioEraserConfig(FFFF)V
    .locals 23

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v1

    const-string/jumbo v2, "setAudioEraserConfig"

    invoke-direct {v0, v2, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    sget-object v4, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v4}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v4

    or-int/2addr v3, v4

    sget-object v4, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v4}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v4

    or-int/2addr v3, v4

    invoke-direct {v0, v2, v1, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-ltz v2, :cond_4

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, p1, v2

    if-gtz v3, :cond_4

    cmpg-float v3, p2, v1

    if-ltz v3, :cond_4

    cmpl-float v3, p2, v2

    if-gtz v3, :cond_4

    cmpg-float v3, p3, v1

    if-ltz v3, :cond_4

    cmpl-float v3, p3, v2

    if-gtz v3, :cond_4

    cmpg-float v1, p4, v1

    if-ltz v1, :cond_4

    cmpl-float v1, p4, v2

    if-gtz v1, :cond_4

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-nez v1, :cond_1

    iget-object v0, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "setAudioEraserConfig, mediaItem is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lcom/samsung/vekit/Common/Object/AudioRegion;

    iget-object v3, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {v3}, Lcom/samsung/vekit/Item/Item;->getDuration()J

    move-result-wide v5

    const/high16 v12, 0x42c80000    # 100.0f

    mul-float v7, p1, v12

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v3, 0x0

    invoke-direct/range {v2 .. v11}, Lcom/samsung/vekit/Common/Object/AudioRegion;-><init>(JJFJJ)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Lcom/samsung/vekit/Common/Object/AudioRegion;

    iget-object v3, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {v3}, Lcom/samsung/vekit/Item/Item;->getDuration()J

    move-result-wide v16

    mul-float v18, p2, v12

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v14, 0x0

    invoke-direct/range {v13 .. v22}, Lcom/samsung/vekit/Common/Object/AudioRegion;-><init>(JJFJJ)V

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Lcom/samsung/vekit/Common/Object/AudioRegion;

    iget-object v4, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {v4}, Lcom/samsung/vekit/Item/Item;->getDuration()J

    move-result-wide v16

    mul-float v18, p3, v12

    invoke-direct/range {v13 .. v22}, Lcom/samsung/vekit/Common/Object/AudioRegion;-><init>(JJFJJ)V

    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Lcom/samsung/vekit/Common/Object/AudioRegion;

    iget-object v5, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {v5}, Lcom/samsung/vekit/Item/Item;->getDuration()J

    move-result-wide v16

    mul-float v18, p4, v12

    invoke-direct/range {v13 .. v22}, Lcom/samsung/vekit/Common/Object/AudioRegion;-><init>(JJFJJ)V

    invoke-virtual {v4, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Lcom/samsung/vekit/Common/Object/AudioSegment;

    const-string/jumbo v6, "Voice"

    invoke-direct {v5, v6, v1}, Lcom/samsung/vekit/Common/Object/AudioSegment;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance v1, Lcom/samsung/vekit/Common/Object/AudioSegment;

    const-string/jumbo v7, "Music"

    invoke-direct {v1, v7, v2}, Lcom/samsung/vekit/Common/Object/AudioSegment;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance v2, Lcom/samsung/vekit/Common/Object/AudioSegment;

    const-string/jumbo v8, "Wind"

    invoke-direct {v2, v8, v3}, Lcom/samsung/vekit/Common/Object/AudioSegment;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance v3, Lcom/samsung/vekit/Common/Object/AudioSegment;

    const-string/jumbo v9, "Others"

    invoke-direct {v3, v9, v4}, Lcom/samsung/vekit/Common/Object/AudioSegment;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    instance-of v10, v4, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz v10, :cond_2

    check-cast v4, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v4}, Lcom/samsung/vekit/Item/VideoItem;->clearAudioSegment()V

    invoke-virtual {v4, v6, v5}, Lcom/samsung/vekit/Item/VideoItem;->addAudioSegment(Ljava/lang/String;Lcom/samsung/vekit/Common/Object/AudioSegment;)V

    invoke-virtual {v4, v7, v1}, Lcom/samsung/vekit/Item/VideoItem;->addAudioSegment(Ljava/lang/String;Lcom/samsung/vekit/Common/Object/AudioSegment;)V

    invoke-virtual {v4, v8, v2}, Lcom/samsung/vekit/Item/VideoItem;->addAudioSegment(Ljava/lang/String;Lcom/samsung/vekit/Common/Object/AudioSegment;)V

    invoke-virtual {v4, v9, v3}, Lcom/samsung/vekit/Item/VideoItem;->addAudioSegment(Ljava/lang/String;Lcom/samsung/vekit/Common/Object/AudioSegment;)V

    goto :goto_0

    :cond_2
    instance-of v10, v4, Lcom/samsung/vekit/Item/AudioItem;

    if-eqz v10, :cond_3

    check-cast v4, Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {v4}, Lcom/samsung/vekit/Item/AudioItem;->clearAudioSegment()V

    invoke-virtual {v4, v6, v5}, Lcom/samsung/vekit/Item/AudioItem;->addAudioSegment(Ljava/lang/String;Lcom/samsung/vekit/Common/Object/AudioSegment;)V

    invoke-virtual {v4, v7, v1}, Lcom/samsung/vekit/Item/AudioItem;->addAudioSegment(Ljava/lang/String;Lcom/samsung/vekit/Common/Object/AudioSegment;)V

    invoke-virtual {v4, v8, v2}, Lcom/samsung/vekit/Item/AudioItem;->addAudioSegment(Ljava/lang/String;Lcom/samsung/vekit/Common/Object/AudioSegment;)V

    invoke-virtual {v4, v9, v3}, Lcom/samsung/vekit/Item/AudioItem;->addAudioSegment(Ljava/lang/String;Lcom/samsung/vekit/Common/Object/AudioSegment;)V

    :cond_3
    :goto_0
    iget-object v0, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->update()V

    return-void

    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "Illegal value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setAudioEraserEnabled(Z)V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setAudioEraserEnabled"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setAudioEraserEnabled, mediaItem is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    instance-of v1, v0, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getAudioSegmentMap()Ljava/util/HashMap;

    move-result-object v0

    goto :goto_0

    :cond_2
    instance-of v1, v0, Lcom/samsung/vekit/Item/AudioItem;

    if-eqz v1, :cond_3

    check-cast v0, Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/AudioItem;->getAudioSegmentMap()Ljava/util/HashMap;

    move-result-object v0

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_5

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3dcccccd    # 0.1f

    invoke-virtual {p0, v0, v0, v1, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setAudioEraserConfig(FFFF)V

    :cond_5
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v1

    sget-object v2, Lcom/samsung/vekit/Common/Type/ExtensionType;->AUDIO_ERASER_ENABLED:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    return-void
.end method

.method public blacklist setAudioVolumeFade(IIIII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setAudioVolumeFade"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "mode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", fadeInStart : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", fadeInDuration : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", fadeOutStart : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", fadeOutDuration : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/samsung/vekit/Common/Type/AudioVolumeFadeType;->getType(I)Lcom/samsung/vekit/Common/Type/AudioVolumeFadeType;

    move-result-object p1

    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$5;->$SwitchMap$com$samsung$vekit$Common$Type$AudioVolumeFadeType:[I

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Type/AudioVolumeFadeType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_7

    const/4 v0, 0x2

    if-eq p1, v0, :cond_5

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    if-ltz p2, :cond_1

    if-lez p3, :cond_1

    if-ltz p4, :cond_1

    if-lez p5, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "Incorrect setup for Audio Volume FadeInOut."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Attempt to setAudioVolumeFade with nonexistent mode"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    if-ltz p4, :cond_4

    if-lez p5, :cond_4

    if-gez p2, :cond_4

    if-gez p3, :cond_4

    move p3, v1

    goto :goto_0

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "Incorrect setup for Audio Volume FadeOutOnly."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    if-ltz p2, :cond_6

    if-lez p3, :cond_6

    if-gez p4, :cond_6

    if-gez p5, :cond_6

    move p5, v1

    goto :goto_0

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "Incorrect setup for Audio Volume FadeInOnly."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    if-gez p2, :cond_a

    if-gez p3, :cond_a

    if-gez p4, :cond_a

    if-gez p5, :cond_a

    move p3, v1

    move p5, p3

    :goto_0
    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    if-nez p1, :cond_8

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setAudioVolumeFade backgroundMusicItem is null"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_8
    iget-boolean p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->hasFragmentBgm:Z

    if-eqz p2, :cond_9

    check-cast p1, Lcom/samsung/vekit/Item/FragmentAudioItem;

    int-to-long p2, p3

    invoke-virtual {p1, p2, p3}, Lcom/samsung/vekit/Item/FragmentAudioItem;->setFadeInDuration(J)V

    int-to-long p2, p5

    invoke-virtual {p1, p2, p3}, Lcom/samsung/vekit/Item/FragmentAudioItem;->setFadeOutDuration(J)V

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/FragmentAudioItem;->update()V

    goto :goto_1

    :cond_9
    check-cast p1, Lcom/samsung/vekit/Item/AudioItem;

    int-to-long p2, p3

    invoke-virtual {p1, p2, p3}, Lcom/samsung/vekit/Item/AudioItem;->setFadeInDuration(J)V

    int-to-long p2, p5

    invoke-virtual {p1, p2, p3}, Lcom/samsung/vekit/Item/AudioItem;->setFadeOutDuration(J)V

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/AudioItem;->update()V

    :goto_1
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setAudioVolumeFade success"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "Incorrect setup for Audio Volume NoFade."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setBackgroundMusic(Lcom/samsung/android/media/SemBackgroundMusic;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setBackgroundMusic"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_6

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/samsung/android/media/SemBackgroundMusic;->writeToParcel(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "semBackgroundMusic in parcel size : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->dataSize()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "setBackgroundMusic disable current bgm"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Layer/AudioLayer;->detach(Lcom/samsung/vekit/Item/Item;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    iput-boolean v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->hasFragmentBgm:Z

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Lcom/samsung/vekit/Layer/MediaLayer;->setVolume(I)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {p0}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    :cond_2
    :goto_0
    return-void

    :cond_3
    const/4 v0, 0x1

    if-ne v1, v0, :cond_4

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setSingleBgm(Landroid/os/Parcel;)V

    goto :goto_1

    :cond_4
    invoke-virtual {p0, p1, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMultiBgm(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz p1, :cond_5

    const/16 v0, -0xa

    invoke-virtual {p1, v0}, Lcom/samsung/vekit/Item/Item;->setAudioTrackIndex(I)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/Item;->update()V

    :cond_5
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "semBackgroundMusic out"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    :try_start_1
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/NullPointerException;

    const-string/jumbo p1, "semBackgroundMusic parameter can not be null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setBackgroundMusicItem(Lcom/samsung/vekit/Item/Item;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$5;->$SwitchMap$com$samsung$vekit$Common$Type$ItemType:[I

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/Item;->getItemType()Lcom/samsung/vekit/Common/Type/ItemType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ItemType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    :goto_0
    return-void

    :cond_1
    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Layer/AudioLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    return-void
.end method

.method public blacklist setCaptionItem(Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setCaptionItem(Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    return-void
.end method

.method public blacklist setCaptionItem(Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V
    .locals 8

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setCaptionItem: params is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getTrackId()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    iget-object v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget-object v2, v2, v3

    const-string v3, " at slotIndex: "

    if-nez v2, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "setCaptionItem: captionItem is null for trackId: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFd()Ljava/io/FileDescriptor;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFilePath()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setCaptionItem: Both fd and filePath are null, cannot create CaptionContent"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    iget-object v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v4}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v4

    invoke-virtual {v4}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v4

    sget-object v5, Lcom/samsung/vekit/Common/Type/ContentType;->CAPTION:Lcom/samsung/vekit/Common/Type/ContentType;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "CaptionContent_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object v4

    check-cast v4, Lcom/samsung/vekit/Content/Caption;

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFd()Ljava/io/FileDescriptor;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFd()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Caption;->setFd(Ljava/io/FileDescriptor;)V

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFileOffset()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/samsung/vekit/Content/Caption;->setFileOffset(J)V

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFileLength()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/samsung/vekit/Content/Caption;->setFileLength(J)V

    :cond_3
    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFilePath()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFilePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Caption;->setFilePath(Ljava/lang/String;)V

    :cond_4
    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getDuration()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/samsung/vekit/Content/Caption;->setDuration(J)V

    invoke-virtual {v4}, Lcom/samsung/vekit/Content/Caption;->update()V

    invoke-virtual {v2, v4}, Lcom/samsung/vekit/Item/CaptionItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v4, v5}, Lcom/samsung/vekit/Item/CaptionItem;->setPadding(J)V

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getDuration()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Lcom/samsung/vekit/Item/CaptionItem;->setDuration(J)V

    invoke-virtual {v2, v4, v5}, Lcom/samsung/vekit/Item/CaptionItem;->setStartContentTime(J)V

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getDuration()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lcom/samsung/vekit/Item/CaptionItem;->setEndContentTime(J)V

    invoke-virtual {v2, v0}, Lcom/samsung/vekit/Item/CaptionItem;->setTrackId(I)V

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getCaptionTrackType()Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/samsung/vekit/Item/CaptionItem;->setCaptionTrackType(Lcom/samsung/vekit/Common/Type/CaptionTrackType;)V

    if-eqz p2, :cond_5

    invoke-virtual {v2, p2}, Lcom/samsung/vekit/Item/CaptionItem;->setStatusListener(Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    :cond_5
    invoke-virtual {v2}, Lcom/samsung/vekit/Item/CaptionItem;->update()V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "setCaptionItem successfully for trackId: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist setDynamicViewingConfigurations(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setDynamicViewingConfigurations(Ljava/util/List;ZI)V

    return-void
.end method

.method public blacklist setDynamicViewingConfigurations(Ljava/util/List;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;",
            ">;Z)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setDynamicViewingConfigurations(Ljava/util/List;ZI)V

    return-void
.end method

.method public blacklist setDynamicViewingConfigurations(Ljava/util/List;ZI)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;",
            ">;ZI)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->validateDynamicViewingConfigurations(Ljava/util/List;ZI)V

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setDynamicViewingConfigurations"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    if-nez p2, :cond_1

    sget-object p2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-ne v0, p2, :cond_0

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingConfigurations:Ljava/util/List;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingDelegatePlaybackControl:Z

    iput p3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->pendingDynamicViewingRepeatCount:I

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo p1, "setDynamicViewingConfigurations must be called before init()"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    sget-object p2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq v0, p2, :cond_3

    sget-object p2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq v0, p2, :cond_3

    sget-object p2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-ne v0, p2, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo p1, "Delegated dynamic viewing configuration requires an initialized player"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_0
    const/4 p2, 0x1

    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->applyDynamicViewingConfigurations(Ljava/util/List;ZI)V

    return-void
.end method

.method public blacklist setListener(Lcom/samsung/vekit/Listener/VEMediaPlayerListener;)V
    .locals 2

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->playerListener:Lcom/samsung/vekit/Listener/VEMediaPlayerListener;

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    new-instance v1, Lcom/samsung/vekit/Control/VEMediaPlayer$3;

    invoke-direct {v1, p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer$3;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;Lcom/samsung/vekit/Listener/VEMediaPlayerListener;)V

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEController;->setPlayerStatusListener(Lcom/samsung/vekit/Listener/PlayerStatusListener;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    new-instance v1, Lcom/samsung/vekit/Control/VEMediaPlayer$4;

    invoke-direct {v1, p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer$4;-><init>(Lcom/samsung/vekit/Control/VEMediaPlayer;Lcom/samsung/vekit/Listener/VEMediaPlayerListener;)V

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEController;->setPlayerInfoListener(Lcom/samsung/vekit/Listener/PlayerInfoListener;)V

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda6;-><init>(Lcom/samsung/vekit/Listener/VEMediaPlayerListener;)V

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->timedTextListener:Lcom/samsung/vekit/Listener/TimedTextListener;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer$$ExternalSyntheticLambda7;-><init>(Lcom/samsung/vekit/Listener/VEMediaPlayerListener;)V

    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->subtitleDataListener:Lcom/samsung/vekit/Listener/SubtitleDataListener;

    return-void
.end method

.method public blacklist setLooping(Z)V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setLooping"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLooping:Z

    return-void
.end method

.method public blacklist setMediaItem(Lcom/samsung/vekit/Common/Type/ContentType;Lcom/samsung/vekit/ContentExtractor/Parameter/Params;Lcom/samsung/vekit/Listener/ItemStatusListener;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Lcom/samsung/vekit/Common/Type/ContentType;Lcom/samsung/vekit/ContentExtractor/Parameter/Params;Lcom/samsung/vekit/Listener/ItemStatusListener;Z)V

    return-void
.end method

.method public blacklist setMediaItem(Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/ContentType;->AUDIO:Lcom/samsung/vekit/Common/Type/ContentType;

    invoke-virtual {p0, v0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Lcom/samsung/vekit/Common/Type/ContentType;Lcom/samsung/vekit/ContentExtractor/Parameter/Params;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    return-void
.end method

.method public blacklist setMediaItem(Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/ContentType;->VIDEO:Lcom/samsung/vekit/Common/Type/ContentType;

    invoke-virtual {p0, v0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Lcom/samsung/vekit/Common/Type/ContentType;Lcom/samsung/vekit/ContentExtractor/Parameter/Params;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    return-void
.end method

.method public blacklist setMediaItem(Ljava/io/FileDescriptor;)V
    .locals 7

    const-wide v4, 0x7ffffffffffffffL

    const/4 v6, 0x0

    const-wide/16 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/Listener/ItemStatusListener;)V

    return-void
.end method

.method public blacklist setMediaItem(Ljava/io/FileDescriptor;JJ)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/Listener/ItemStatusListener;)V

    return-void
.end method

.method public blacklist setMediaItem(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/Listener/ItemStatusListener;)V
    .locals 6

    new-instance v0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/io/FileDescriptor;JJ)V

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "Failed to retrieve media information from file descriptor"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getTrackInfos()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object p1

    invoke-virtual {p0, p1, p6}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    invoke-virtual {p0, p1, p6}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    :cond_2
    return-void
.end method

.method public blacklist setMediaItem(Ljava/io/FileDescriptor;Lcom/samsung/vekit/Listener/ItemStatusListener;)V
    .locals 7

    const-wide/16 v2, 0x0

    const-wide v4, 0x7ffffffffffffffL

    move-object v0, p0

    move-object v1, p1

    move-object v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/Listener/ItemStatusListener;)V

    return-void
.end method

.method public blacklist setMediaItem(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Ljava/lang/String;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    return-void
.end method

.method public blacklist setMediaItem(Ljava/lang/String;Lcom/samsung/vekit/Listener/ItemStatusListener;)V
    .locals 2

    new-instance v0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    invoke-direct {v0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "Failed to retrieve media information: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->inbandTrackInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getTrackInfos()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getAudioParams()Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setMediaItem(Lcom/samsung/vekit/ContentExtractor/Parameter/AudioParams;Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    :cond_2
    return-void
.end method

.method public blacklist setMultiBgm(Landroid/os/Parcel;I)V
    .locals 34
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "setMultiBgm audioCount : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v2}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v3

    sget-object v4, Lcom/samsung/vekit/Common/Type/ContentType;->FRAGMENT_AUDIO:Lcom/samsung/vekit/Common/Type/ContentType;

    const-string/jumbo v5, "DefaultFragmentAudio"

    invoke-virtual {v3, v4, v5}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/samsung/vekit/Content/FragmentAudio;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v1, :cond_0

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v9

    invoke-static {v9}, Landroid/os/ParcelFileDescriptor;->fromFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v9

    invoke-virtual {v9}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v9

    int-to-long v13, v9

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v13

    iget-object v14, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "setMultiBgm mode : "

    invoke-direct {v15, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bodyCycle : "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lastIndex : "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", useOutro : "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/FileDescriptor;

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Long;

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Long;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Integer;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Integer;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Long;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    const/4 v1, 0x1

    if-ne v13, v1, :cond_1

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v20

    move/from16 p2, v1

    add-int/lit8 v1, v20, -0x1

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Ljava/io/FileDescriptor;

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Long;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Ljava/lang/Long;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Long;->longValue()J

    move-result-wide v23

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v25

    add-long v27, v18, v25

    goto :goto_1

    :cond_1
    move/from16 p2, v1

    const-wide/16 v21, 0x0

    const/16 v20, 0x0

    move-wide/from16 v27, v18

    move-wide/from16 v23, v21

    move-wide/from16 v25, v23

    :goto_1
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_2
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_2

    move-object/from16 v29, v2

    int-to-long v2, v3

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v30

    add-long v2, v2, v30

    long-to-int v3, v2

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v2, v29

    goto :goto_2

    :cond_2
    move-object/from16 v29, v2

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt v9, v1, :cond_7

    if-lez v8, :cond_3

    int-to-long v1, v3

    move-wide/from16 v30, v1

    int-to-long v1, v8

    mul-long v1, v1, v30

    add-long v27, v27, v1

    :cond_3
    move-wide/from16 v1, v27

    const/4 v3, 0x0

    :goto_3
    if-gt v3, v9, :cond_4

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v27

    add-long v1, v1, v27

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_4
    move-object v5, v7

    move/from16 v33, v13

    move-wide/from16 v8, v16

    move-object/from16 v13, v20

    move-wide/from16 v16, v23

    const/4 v3, 0x0

    move-object/from16 v20, v6

    move-wide v6, v14

    move-wide/from16 v14, v21

    invoke-virtual/range {v4 .. v17}, Lcom/samsung/vekit/Content/FragmentAudio;->setFds(Ljava/io/FileDescriptor;JJLjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/io/FileDescriptor;JJ)Lcom/samsung/vekit/Content/FragmentAudio;

    move-wide/from16 v5, v18

    move-object/from16 v7, v20

    move-wide/from16 v8, v25

    invoke-virtual/range {v4 .. v9}, Lcom/samsung/vekit/Content/FragmentAudio;->setDurations(JLjava/util/ArrayList;J)V

    invoke-virtual {v4}, Lcom/samsung/vekit/Content/FragmentAudio;->update()V

    invoke-virtual/range {v29 .. v29}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v5

    sget-object v6, Lcom/samsung/vekit/Common/Type/ItemType;->FRAGMENT_AUDIO:Lcom/samsung/vekit/Common/Type/ItemType;

    const-string/jumbo v7, "DefaultFragmentAudioItem"

    invoke-virtual {v5, v6, v7}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v5

    check-cast v5, Lcom/samsung/vekit/Item/FragmentAudioItem;

    invoke-virtual {v5, v1, v2}, Lcom/samsung/vekit/Item/FragmentAudioItem;->setDuration(J)V

    invoke-virtual {v5, v4}, Lcom/samsung/vekit/Item/FragmentAudioItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    invoke-virtual {v5, v3}, Lcom/samsung/vekit/Item/FragmentAudioItem;->setEnableAutoDuration(Z)V

    move/from16 v2, p2

    move/from16 v1, v33

    if-ne v1, v2, :cond_5

    const/4 v7, 0x1

    goto :goto_4

    :cond_5
    move v7, v3

    :goto_4
    invoke-virtual {v5, v7}, Lcom/samsung/vekit/Item/FragmentAudioItem;->setEnableOutro(Z)V

    invoke-direct {v0, v5}, Lcom/samsung/vekit/Control/VEMediaPlayer;->createItemStatusListener(Lcom/samsung/vekit/Item/Item;)Lcom/samsung/vekit/Listener/ItemStatusListener;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/samsung/vekit/Item/FragmentAudioItem;->setStatusListener(Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    invoke-virtual {v5}, Lcom/samsung/vekit/Item/FragmentAudioItem;->update()V

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v1, :cond_6

    iget-object v2, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    invoke-virtual {v2, v1}, Lcom/samsung/vekit/Layer/AudioLayer;->detach(Lcom/samsung/vekit/Item/Item;)V

    :cond_6
    iput-object v5, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    iget-object v1, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    invoke-virtual {v1, v5}, Lcom/samsung/vekit/Layer/AudioLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/samsung/vekit/Control/VEMediaPlayer;->hasFragmentBgm:Z

    return-void

    :cond_7
    move-object/from16 v20, v6

    move/from16 v32, v9

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "lastIndex "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v2, v32

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > durationList "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v20 .. v20}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setParameter(II)Z
    .locals 8

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setParameter"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    const/4 v1, 0x0

    if-gez p1, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "setParameter: invalid key "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    const v2, 0x88bc

    const/4 v3, 0x1

    if-ne p1, v2, :cond_1

    iget-boolean v4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isDynamicViewingActive:Z

    if-eqz v4, :cond_1

    if-nez p2, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setParameter: EXCLUDE_AUDIO_TRACK is locked during dynamic viewing"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_1
    const v4, 0x9858

    if-ne p1, v4, :cond_2

    if-eqz p2, :cond_2

    if-eq p2, v3, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setParameter: KEY_PARAMETER_NON_REALTIME invalid value"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2
    iget-object v5, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->intParameters:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq v0, v5, :cond_3

    sget-object v5, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq v0, v5, :cond_3

    sget-object v5, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq v0, v5, :cond_3

    return v3

    :cond_3
    if-eq p1, v2, :cond_a

    const v0, 0x80e9

    if-ne p1, v0, :cond_4

    goto :goto_0

    :cond_4
    const v0, 0x8ca1

    if-ne p1, v0, :cond_6

    if-ne p2, v3, :cond_5

    move v1, v3

    :cond_5
    invoke-virtual {p0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setAudioEraserEnabled(Z)V

    goto :goto_2

    :cond_6
    const/16 v0, 0x7b0d

    if-ne p1, v0, :cond_8

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object p1

    if-nez p1, :cond_7

    return v1

    :cond_7
    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->TIMED_TEXT_TRACK_TIME_SYNC:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/samsung/vekit/Common/Object/Extensions;->setInteger(Ljava/lang/String;I)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    goto :goto_2

    :cond_8
    if-ne p1, v4, :cond_e

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object p1

    if-nez p1, :cond_9

    return v1

    :cond_9
    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->NON_REALTIME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/samsung/vekit/Common/Object/Extensions;->setInteger(Ljava/lang/String;I)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    goto :goto_2

    :cond_a
    :goto_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object v0

    if-nez v0, :cond_b

    return v1

    :cond_b
    if-ne p1, v2, :cond_c

    sget-object p1, Lcom/samsung/vekit/Common/Type/ExtensionType;->EXCLUDE_AUDIO_TRACK:Lcom/samsung/vekit/Common/Type/ExtensionType;

    goto :goto_1

    :cond_c
    sget-object p1, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_SKIP_SILENCE_VAD:Lcom/samsung/vekit/Common/Type/ExtensionType;

    :goto_1
    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v2

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object p1

    if-ne p2, v3, :cond_d

    move v1, v3

    :cond_d
    invoke-virtual {v2, p1, v1}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    :cond_e
    :goto_2
    return v3
.end method

.method public blacklist setParameter(ILjava/lang/String;)Z
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setParameter"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    if-gez p1, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "setParameter: invalid key "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->stringParameters:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const/4 p1, 0x1

    if-eq v0, p0, :cond_1

    sget-object p0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-eq v0, p0, :cond_1

    sget-object p0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    :cond_1
    return p1
.end method

.method public blacklist setPlaybackDirection(I)V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setPlaybackDirection"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setPlaybackDirection direction : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is wrong"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "setPlaybackDirection unsupported"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackDirection:I

    return-void
.end method

.method public blacklist setPlaybackEffect(II)V
    .locals 3

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object p2

    const-string/jumbo v0, "setPlaybackEffect"

    invoke-direct {p0, v0, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v1, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v1}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v1

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    or-int/2addr v1, v2

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    or-int/2addr v1, v2

    invoke-direct {p0, v0, p2, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "setPlaybackEffect unsupported"

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ltz p1, :cond_1

    const/4 p2, 0x5

    if-ge p1, p2, :cond_1

    iput p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackEffect:I

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "setPlaybackEffect effect is wrong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setPlaybackParams(Landroid/media/PlaybackParams;)V
    .locals 13

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setPlaybackParams"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    if-eqz p1, :cond_e

    invoke-virtual {p1}, Landroid/media/PlaybackParams;->allowDefaults()Landroid/media/PlaybackParams;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_d

    const v0, 0x3c23d70a    # 0.01f

    cmpg-float v0, v5, v0

    if-ltz v0, :cond_d

    const/high16 v0, 0x41a00000    # 20.0f

    cmpl-float v0, v5, v0

    if-gtz v0, :cond_d

    invoke-virtual {p1}, Landroid/media/PlaybackParams;->getPitch()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_c

    const/high16 v9, 0x3e800000    # 0.25f

    cmpg-float v0, v8, v9

    if-ltz v0, :cond_c

    const/high16 v0, 0x40800000    # 4.0f

    cmpl-float v0, v8, v0

    if-gtz v0, :cond_c

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-virtual {v0}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v0

    cmpl-float v0, v0, v5

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    move v10, v1

    goto :goto_0

    :cond_1
    move v10, v2

    :goto_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-virtual {v0}, Landroid/media/PlaybackParams;->getPitch()F

    move-result v0

    cmpl-float v0, v0, v8

    if-eqz v0, :cond_2

    move v11, v1

    goto :goto_1

    :cond_2
    move v11, v2

    :goto_1
    if-nez v10, :cond_3

    if-nez v11, :cond_3

    goto/16 :goto_4

    :cond_3
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setPlaybackParams: speed="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ", pitch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v10, :cond_5

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v0, :cond_4

    move-object v12, v0

    check-cast v12, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v12}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Video;->isSlowMotion()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Video;->isFastMotion()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v12}, Lcom/samsung/vekit/Item/VideoItem;->clearRegions()Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v5

    float-to-int v7, v0

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setPlaybackParams : speed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ", targetFrameRate "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v12}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v1

    invoke-virtual {v12}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v3

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZI)V

    invoke-virtual {v12, v0}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v12}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v0, :cond_5

    move-object v7, v0

    check-cast v7, Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {v7}, Lcom/samsung/vekit/Item/AudioItem;->clearRegions()Lcom/samsung/vekit/Item/AudioItem;

    new-instance v0, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v7}, Lcom/samsung/vekit/Item/AudioItem;->getStartContentTime()J

    move-result-wide v1

    invoke-virtual {v7}, Lcom/samsung/vekit/Item/AudioItem;->getEndContentTime()J

    move-result-wide v3

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v7, v0}, Lcom/samsung/vekit/Item/AudioItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {v7}, Lcom/samsung/vekit/Item/AudioItem;->update()V

    :cond_5
    :goto_2
    invoke-static {p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->copyPlaybackParams(Landroid/media/PlaybackParams;)Landroid/media/PlaybackParams;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v0

    if-eqz v10, :cond_6

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYBACK_SPEED:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v5}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    :cond_6
    if-eqz v11, :cond_7

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYBACK_PITCH:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v8}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    :cond_7
    iget-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFrcEnabled:Z

    if-eqz v1, :cond_9

    if-eqz v10, :cond_9

    cmpl-float v1, v5, v9

    if-nez v1, :cond_8

    const v1, 0x3f333333    # 0.7f

    cmpl-float v1, v8, v1

    if-nez v1, :cond_8

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->LEFT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    const v2, 0x3ecccccd    # 0.4f

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->RIGHT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    goto :goto_3

    :cond_8
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, v5, v1

    if-nez v2, :cond_9

    cmpl-float v1, v8, v1

    if-nez v1, :cond_9

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->LEFT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLeftVolume:F

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->RIGHT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRightVolume:F

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    :cond_9
    :goto_3
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    :cond_a
    if-eqz v10, :cond_b

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->processSubtitleNotifications()V

    :cond_b
    :goto_4
    return-void

    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "Playback pitch must be finite and within [0.25, 4.0]"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "Playback speed must be finite and within [0.01, 20.0]"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "PlaybackParams must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setPlaybackRange(II)V
    .locals 12

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setPlaybackRange"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->validatePlaybackRange(II)V

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getMediaItem()Lcom/samsung/vekit/Item/Item;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/Item;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_6

    :cond_1
    const/4 v0, 0x0

    const/4 v7, -0x1

    if-ne p1, v7, :cond_2

    if-ne p2, v7, :cond_2

    const/4 v1, 0x1

    move v8, v1

    goto :goto_0

    :cond_2
    move v8, v0

    :goto_0
    invoke-virtual {v2}, Lcom/samsung/vekit/Item/Item;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Content/Content;->getDuration()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    if-eqz v8, :cond_3

    move-wide p1, v3

    move-wide v9, v5

    goto :goto_1

    :cond_3
    int-to-long v9, p1

    int-to-long p1, p2

    :goto_1
    cmp-long v1, v3, v5

    const-string v5, " is past the content duration : "

    if-lez v1, :cond_4

    cmp-long v1, p1, v3

    if-lez v1, :cond_4

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "setPlaybackRange, endTimeMs : "

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", clamped"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-wide p1, v3

    :cond_4
    cmp-long v1, v9, p1

    if-gtz v1, :cond_a

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "setPlaybackRange startTimeMs : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", endTimeMs : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_5

    const-string v4, " (range playback disabled)"

    goto :goto_2

    :cond_5
    const-string v4, ""

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, p0

    move-wide v5, p1

    move-wide v3, v9

    invoke-direct/range {v1 .. v6}, Lcom/samsung/vekit/Control/VEMediaPlayer;->applyContentRange(Lcom/samsung/vekit/Item/Item;JJ)V

    if-eqz v8, :cond_6

    move p0, v7

    goto :goto_3

    :cond_6
    long-to-int p0, v9

    :goto_3
    iput p0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeStartMs:I

    if-eqz v8, :cond_7

    goto :goto_4

    :cond_7
    long-to-int v7, v5

    :goto_4
    iput v7, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndMs:I

    iput-boolean v0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRangeEndReached:Z

    iget-object p0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->getCurrentMediaPosition()J

    move-result-wide p0

    cmp-long p2, p0, v9

    if-ltz p2, :cond_9

    cmp-long p2, p0, v5

    if-lez p2, :cond_8

    goto :goto_5

    :cond_8
    move-wide v9, p0

    :cond_9
    :goto_5
    sget-object p0, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {v1, v9, v10, p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)V

    return-void

    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "setPlaybackRange, startTimeMs : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    :goto_6
    move-object v1, p0

    iget-object p0, v1, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setPlaybackRange, media item is not ready"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->state:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public blacklist setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    return-void
.end method

.method public blacklist setSingleBgm(Landroid/os/Parcel;)V
    .locals 10

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "setSingleBgm"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v1

    sget-object v2, Lcom/samsung/vekit/Common/Type/ContentType;->AUDIO:Lcom/samsung/vekit/Common/Type/ContentType;

    const-string/jumbo v3, "DefaultBgmAudio"

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object v1

    check-cast v1, Lcom/samsung/vekit/Content/Audio;

    :try_start_0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-static {v2}, Landroid/os/ParcelFileDescriptor;->fromFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Content/Audio;->setFd(Ljava/io/FileDescriptor;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    iget-object v7, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "setSingleBgm source: fd="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fileOffset="

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", fileLength="

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1, v3, v4}, Lcom/samsung/vekit/Content/Audio;->setFileOffset(J)V

    invoke-virtual {v1, v5, v6}, Lcom/samsung/vekit/Content/Audio;->setFileLength(J)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Content/Audio;->update()V

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v0

    sget-object v2, Lcom/samsung/vekit/Common/Type/ItemType;->AUDIO:Lcom/samsung/vekit/Common/Type/ItemType;

    const-string/jumbo v3, "DefaultBgmAudioItem"

    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Item/AudioItem;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Item/AudioItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Item/AudioItem;->setStartContentTime(J)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Item/AudioItem;->setEndContentTime(J)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Item/AudioItem;->setDuration(J)V

    invoke-direct {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->createItemStatusListener(Lcom/samsung/vekit/Item/Item;)Lcom/samsung/vekit/Listener/ItemStatusListener;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/Item/AudioItem;->setStatusListener(Lcom/samsung/vekit/Listener/ItemStatusListener;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/AudioItem;->update()V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    if-eqz p1, :cond_0

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    invoke-virtual {v1, p1}, Lcom/samsung/vekit/Layer/AudioLayer;->detach(Lcom/samsung/vekit/Item/Item;)V

    :cond_0
    iput-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioOnlyItem:Lcom/samsung/vekit/Item/Item;

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->audioLayer:Lcom/samsung/vekit/Layer/AudioLayer;

    invoke-virtual {p1, v0}, Lcom/samsung/vekit/Layer/AudioLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->hasFragmentBgm:Z

    return-void

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public blacklist setSubtitleDataListener(ILcom/samsung/vekit/Listener/SubtitleDataListener;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object v1, v1, v2

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v1, p2}, Lcom/samsung/vekit/Item/CaptionItem;->setSubtitleDataListener(Lcom/samsung/vekit/Listener/SubtitleDataListener;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setSubtitleDataListener: Listener set for trackId: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " at slotIndex: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "setSubtitleDataListener: No caption item for trackId: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist setSurface(Landroid/view/Surface;)V
    .locals 4

    const-string/jumbo v0, "setSurface"

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->surface:Landroid/view/Surface;

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "setSurface : previewInfo is nullptr"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v1

    :goto_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setSurface color : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "surface is null"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getMediaItem()Lcom/samsung/vekit/Item/Item;

    move-result-object v0

    instance-of v2, v0, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFrcEnabled:Z

    if-eqz v2, :cond_1

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mNeedFrcSetup:Z

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/samsung/vekit/Item/VideoItem;->setEnableFRC(Z)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    :cond_1
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0, p1, v1}, Lcom/samsung/vekit/Control/VEController;->setSurface(Landroid/view/Surface;Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    invoke-direct {p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->reloadVideoFilterForSurface(Landroid/view/Surface;)V

    return-void
.end method

.method public blacklist setTimedTextListener(ILcom/samsung/vekit/Listener/TimedTextListener;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionTrackSlotMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object v1, v1, v2

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->captionItems:[Lcom/samsung/vekit/Item/CaptionItem;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v1, p2}, Lcom/samsung/vekit/Item/CaptionItem;->setTimedTextListener(Lcom/samsung/vekit/Listener/TimedTextListener;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setTimedTextListener: Listener set for trackId: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " at slotIndex: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "setTimedTextListener: No caption item for trackId: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist setVideoBufferSize(II)V
    .locals 2

    const-string/jumbo v0, "setVideoBufferSize"

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1, p2}, Lcom/samsung/vekit/Control/VEController;->setVideoBufferSize(II)V

    return-void
.end method

.method public blacklist setVideoDeflickerEnabled(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/lang/UnsupportedOperationException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setVideoDeflickerEnabled"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setVideoDeflickerEnabled enabled : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v0, :cond_4

    if-nez p1, :cond_1

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->isEnableDeflicker()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setVideoDeflickerEnabled deflicker is already disabled"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->isEnableDeflicker()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setVideoDeflickerEnabled deflicker is already enabled"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isVideoDeflickerSupported()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/Item/VideoItem;->setEnableDeflicker(Z)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/Item;->update()V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->show()V

    return-void

    :cond_3
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :cond_4
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setVideoDeflickerEnabled, mediaItem is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public blacklist setVideoFilter(Ljava/lang/String;I)V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setVideoFilter"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setVideoFilter, filterPath is null"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    iput-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterPath:Ljava/lang/String;

    iput p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFilterLevel:I

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-nez v0, :cond_2

    :goto_0
    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->pause()V

    :cond_3
    iget-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mMultimediaOnly:Z

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->loadGraphics()V

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updateVideoLayout()V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mMultimediaOnly:Z

    :cond_4
    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/VEContext;->getFilterManager()Lcom/samsung/vekit/Manager/FilterManager;

    move-result-object v1

    const-string/jumbo v2, "filter"

    invoke-virtual {v1, v2, p1}, Lcom/samsung/vekit/Manager/FilterManager;->create(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/vekit/Common/Object/Filter;

    move-result-object p1

    iget-object v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {v1, p1}, Lcom/samsung/vekit/Item/Item;->setFilter(Lcom/samsung/vekit/Common/Object/Filter;)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Lcom/samsung/vekit/Item/Item;->setFilterIntensity(F)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/Item;->update()V

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->play()V

    return-void

    :cond_5
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->show()V

    return-void
.end method

.method public blacklist setVideoFrc(IFZ)V
    .locals 9

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setVideoFrc"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setVideoFrc scaleUp = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " playbackRate = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " enableLowLatency "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0, p1, p2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isFrcScaleUpRateValid(IF)Z

    move-result p3

    if-eqz p3, :cond_f

    const/4 p3, 0x0

    const/4 v0, 0x1

    if-le p1, v0, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, p3

    :goto_0
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getMediaItem()Lcom/samsung/vekit/Item/Item;

    move-result-object v2

    check-cast v2, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v3

    instance-of v3, v3, Lcom/samsung/vekit/Content/Video;

    if-nez v3, :cond_2

    goto/16 :goto_7

    :cond_2
    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v3

    check-cast v3, Lcom/samsung/vekit/Content/Video;

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v5, p2, v4

    if-nez v5, :cond_3

    const/4 v5, 0x2

    if-ne p1, v5, :cond_3

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v5

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v6

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v7

    invoke-direct {p0, v5, v6, v7}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isDoublingAiFrcSupported(III)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "AI FRC for MotionPhoto is not supported ("

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ")@"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result p3

    mul-int/2addr p3, p1

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_3
    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result v5

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result v6

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v7

    invoke-direct {p0, v5, v6, v7}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isAiFrcSupported(III)Z

    move-result v5

    if-nez v5, :cond_4

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "AI FRC for Instant Slow Mo is not supported ("

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getWidth()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " x "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getHeight()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " @ "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result p3

    mul-int/2addr p3, p1

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    if-eqz v1, :cond_6

    iget-boolean v5, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mNeedFrcSetup:Z

    if-nez v5, :cond_5

    iget-wide v5, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mIframeAvgInterval:J

    const-wide/32 v7, 0x4c4b40

    cmp-long v5, v5, v7

    if-gtz v5, :cond_6

    :cond_5
    move v5, v0

    goto :goto_1

    :cond_6
    move v5, p3

    :goto_1
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v6

    sget-object v7, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    if-ne v6, v7, :cond_7

    goto :goto_2

    :cond_7
    move v0, p3

    :goto_2
    if-eqz v5, :cond_9

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->pause()V

    :cond_8
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getLastRenderedVideoPosition()J

    move-result-wide v6

    goto :goto_3

    :cond_9
    const-wide/16 v6, -0x1

    :goto_3
    iget-boolean v8, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFrcEnabled:Z

    or-int/2addr v1, v8

    iput-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFrcEnabled:Z

    if-nez p1, :cond_a

    move v1, v4

    goto :goto_4

    :cond_a
    int-to-float v1, p1

    :goto_4
    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->getFrameRate()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    mul-float/2addr v3, p2

    float-to-int v1, v3

    invoke-virtual {v2, v1}, Lcom/samsung/vekit/Item/VideoItem;->setTargetFps(I)V

    iget-boolean v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mFrcEnabled:Z

    invoke-virtual {v2, v1}, Lcom/samsung/vekit/Item/VideoItem;->setEnableFRC(Z)V

    invoke-virtual {v2, p1}, Lcom/samsung/vekit/Item/VideoItem;->setFrcScaleUp(I)V

    invoke-virtual {v2, p2}, Lcom/samsung/vekit/Item/VideoItem;->setFrcPlaybackRate(F)V

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mPlaybackParams:Landroid/media/PlaybackParams;

    invoke-static {p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->copyPlaybackParams(Landroid/media/PlaybackParams;)Landroid/media/PlaybackParams;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    const/high16 v1, 0x3e800000    # 0.25f

    cmpl-float p2, p2, v1

    if-nez p2, :cond_b

    const p2, 0x3f333333    # 0.7f

    invoke-virtual {p1, p2}, Landroid/media/PlaybackParams;->setPitch(F)Landroid/media/PlaybackParams;

    goto :goto_5

    :cond_b
    invoke-virtual {p1, v4}, Landroid/media/PlaybackParams;->setPitch(F)Landroid/media/PlaybackParams;

    :goto_5
    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    if-eqz v5, :cond_d

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setVideoFrc seek "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms, wasPlaying "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p1, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {p0, v6, v7, p1}, Lcom/samsung/vekit/Control/VEMediaPlayer;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)V

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->play()V

    :cond_c
    iput-boolean p3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mNeedFrcSetup:Z

    :cond_d
    :goto_6
    return-void

    :cond_e
    :goto_7
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setVideoFrc, no video item"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "setVideoFrc() unsupported scaleUp/playbackRate"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setVideoScalingMode(I)V
    .locals 1

    const-string/jumbo p1, "setVideoScalingMode"

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    return-void
.end method

.method public blacklist setVideoSuperResolutionEnabled(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/lang/UnsupportedOperationException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setVideoSuperResolutionEnabled"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setVideoSuperResolutionEnabled enabled : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v0, :cond_4

    if-nez p1, :cond_1

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->isEnableDeflicker()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setVideoSuperResolutionEnabled SR is already disabled"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->isEnableDeflicker()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setVideoSuperResolutionEnabled SR is already enabled"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->isVideoSuperResolutionSupported()Z

    move-result p0

    if-eqz p0, :cond_3

    :goto_0
    return-void

    :cond_3
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :cond_4
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setVideoSuperResolutionEnabled, mediaItem is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public blacklist setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/vekit/Common/Object/Vector4<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEController;->setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V

    return-void
.end method

.method public blacklist setVolume(FF)V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "setVolume"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    invoke-direct {p0, v1, v0, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLeftVolume:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_1

    iget v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRightVolume:F

    cmpl-float v0, v0, p2

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    iput p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLeftVolume:F

    iput p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRightVolume:F

    iget-object p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->getPreviewInfo()Lcom/samsung/vekit/Common/Object/PreviewInfo;

    move-result-object p1

    if-nez p1, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "setVolume: previewInfo is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object p2

    sget-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->LEFT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mLeftVolume:F

    invoke-virtual {p2, v0, v1}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    sget-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->RIGHT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mRightVolume:F

    invoke-virtual {p2, v0, v1}, Lcom/samsung/vekit/Common/Object/Extensions;->setFloat(Ljava/lang/String;F)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    return-void
.end method

.method public blacklist show()V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->getPlayerState()Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    const-string/jumbo v1, "show"

    invoke-direct {p0, v1, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requireNotReleased(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I

    move-result v3

    or-int/2addr v2, v3

    const/4 v3, 0x1

    invoke-direct {p0, v1, v0, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer;->requirePlayerState(Ljava/lang/String;Lcom/samsung/vekit/Control/VEMediaPlayer$State;IZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->show()V

    return-void
.end method

.method public blacklist startReboundPlay()Z
    .locals 4

    iget-boolean v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->isReboundMode:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/Item;->update()V

    :cond_1
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->backwardMediaItem:Lcom/samsung/vekit/Item/VideoItem;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    :cond_2
    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->pause()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    const-wide/16 v1, 0x0

    sget-object v3, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/vekit/Control/VEController;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)Lcom/samsung/vekit/Control/VEController;

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->show()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->play()V

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->updatePlayStatus()V

    invoke-direct {p0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->makeVideoClockAnchor()V

    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Control/VEMediaPlayer;->setPlayerState(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)V

    const/4 p0, 0x1

    return p0
.end method

.method public blacklist unLoadGraphics()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->unloadGraphics()V

    return-void
.end method

.method public blacklist unLoadMultimedia()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->unloadMultimedia()V

    return-void
.end method

.method public blacklist updatePlayStatus()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->isPlaying()Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer;->mIsPlaying:Z

    return-void
.end method
