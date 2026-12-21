.class public Lcom/samsung/vekit/Control/MediaCaptureWrapper;
.super Ljava/lang/Object;
.source "MediaCaptureWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;,
        Lcom/samsung/vekit/Control/MediaCaptureWrapper$RecordingMode;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MediaCaptureWrapper"


# instance fields
.field private blacklist adjustedStartTimeMs:J

.field private blacklist backwardVideoItemId:I

.field private blacklist controller:Lcom/samsung/vekit/Control/VEController;

.field private blacklist direction:I

.field private blacklist dstHeight:I

.field private blacklist dstWidth:I

.field private blacklist frameCachingListener:Lcom/samsung/vekit/Listener/FrameCachingListener;

.field private blacklist gifFrameRate:I

.field private blacklist hasSurface:Ljava/lang/Boolean;

.field private blacklist isBoomerang:Ljava/lang/Boolean;

.field private blacklist isDv:Ljava/lang/Boolean;

.field private blacklist isFastVideo:Ljava/lang/Boolean;

.field private blacklist isGifSharing:Ljava/lang/Boolean;

.field private blacklist isRebound:Ljava/lang/Boolean;

.field private blacklist isRecording:Ljava/lang/Boolean;

.field private blacklist isSlowVideo:Ljava/lang/Boolean;

.field private blacklist isSlowVideoV2:Ljava/lang/Boolean;

.field private blacklist isSuggestedEditsBoomerang:Ljava/lang/Boolean;

.field private final blacklist kDefaultHeight:I

.field private blacklist kDefaultIntervalMs:I

.field private final blacklist kDefaultWidth:I

.field private final blacklist kDefaultWidthOneToOne:I

.field private blacklist layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

.field private blacklist loop:I

.field private blacklist mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

.field private blacklist mDVInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSurfaceHolder:Landroid/view/SurfaceHolder;

.field private blacklist mediaItem:Lcom/samsung/vekit/Item/Item;

.field private blacklist mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

.field private blacklist outputFormat:I

.field private blacklist outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

.field private blacklist pendingStartPlayback:Ljava/lang/Boolean;

.field private blacklist pendingTrimEndTimeMs:I

.field private blacklist pendingTrimStartTimeMs:I

.field private blacklist playbackSpeed:F

.field private blacklist preserveAudio:Ljava/lang/Boolean;

.field private blacklist recordingMode:I

.field private blacklist regionEndTimeMs:J

.field private blacklist regionStartTimeMs:J

.field private blacklist sdrConversion:Ljava/lang/Boolean;

.field private blacklist sefRegionInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

.field private blacklist speedAppliedRegionInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist surfaceCallback:Landroid/view/SurfaceHolder$Callback;

.field private blacklist video:Lcom/samsung/vekit/Content/Video;

.field private blacklist videoItemId:I


# direct methods
.method public constructor blacklist <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRebound:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->hasSurface:Ljava/lang/Boolean;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    const/4 v2, 0x0

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->direction:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputFormat:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->loop:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->recordingMode:I

    const/16 v3, 0x8

    iput v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->gifFrameRate:I

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->frameCachingListener:Lcom/samsung/vekit/Listener/FrameCachingListener;

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    const/16 v2, 0x28e

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->kDefaultWidth:I

    const/16 v2, 0x170

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->kDefaultHeight:I

    const/16 v2, 0x200

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->kDefaultWidthOneToOne:I

    const/16 v2, 0x42

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->kDefaultIntervalMs:I

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isGifSharing:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRecording:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sdrConversion:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingStartPlayback:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isDv:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->preserveAudio:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mDVInfos:Ljava/util/ArrayList;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSuggestedEditsBoomerang:Ljava/lang/Boolean;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->speedAppliedRegionInfos:Ljava/util/ArrayList;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideo:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isFastVideo:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideoV2:Ljava/lang/Boolean;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionStartTimeMs:J

    iput-wide v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionEndTimeMs:J

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimStartTimeMs:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimEndTimeMs:I

    iput-wide v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->adjustedStartTimeMs:J

    new-instance v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;

    invoke-direct {v0, p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;-><init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)V

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->surfaceCallback:Landroid/view/SurfaceHolder$Callback;

    new-instance v0, Lcom/samsung/vekit/Control/VEController;

    invoke-direct {v0}, Lcom/samsung/vekit/Control/VEController;-><init>()V

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->create()V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/samsung/vekit/Control/VEController;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRebound:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->hasSurface:Ljava/lang/Boolean;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    const/4 v2, 0x0

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->direction:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputFormat:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->loop:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->recordingMode:I

    const/16 v3, 0x8

    iput v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->gifFrameRate:I

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->frameCachingListener:Lcom/samsung/vekit/Listener/FrameCachingListener;

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    const/16 v2, 0x28e

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->kDefaultWidth:I

    const/16 v2, 0x170

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->kDefaultHeight:I

    const/16 v2, 0x200

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->kDefaultWidthOneToOne:I

    const/16 v2, 0x42

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->kDefaultIntervalMs:I

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isGifSharing:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRecording:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sdrConversion:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingStartPlayback:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isDv:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->preserveAudio:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mDVInfos:Ljava/util/ArrayList;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSuggestedEditsBoomerang:Ljava/lang/Boolean;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->speedAppliedRegionInfos:Ljava/util/ArrayList;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideo:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isFastVideo:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideoV2:Ljava/lang/Boolean;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionStartTimeMs:J

    iput-wide v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionEndTimeMs:J

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimStartTimeMs:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimEndTimeMs:I

    iput-wide v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->adjustedStartTimeMs:J

    new-instance v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;

    invoke-direct {v0, p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$1;-><init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)V

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->surfaceCallback:Landroid/view/SurfaceHolder$Callback;

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    return-void
.end method

.method private static blacklist DateToCreationTime(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    const-string/jumbo v1, "MediaCaptureWrapper"

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyyMMdd\'T\'HHmmss\'.\'SSS\'Z\'"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-string/jumbo v3, "UTC"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    :try_start_0
    invoke-virtual {v2, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "failed to parse date: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_1
    :goto_0
    const-string/jumbo p0, "date is null"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method static synthetic blacklist access$002(Lcom/samsung/vekit/Control/MediaCaptureWrapper;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->hasSurface:Ljava/lang/Boolean;

    return-object p1
.end method

.method static synthetic blacklist access$100(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRecording:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic blacklist access$200(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)Lcom/samsung/vekit/Control/VEController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    return-object p0
.end method

.method static synthetic blacklist access$300(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    return p0
.end method

.method static synthetic blacklist access$400(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->direction:I

    return p0
.end method

.method static synthetic blacklist access$500(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    return p0
.end method

.method static synthetic blacklist access$600(Lcom/samsung/vekit/Control/MediaCaptureWrapper;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingStartPlayback:Ljava/lang/Boolean;

    return-object p0
.end method

.method private blacklist adjustSeekTime(IIJJ)J
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "adjustSeekTime: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p1, p2, :cond_0

    const-string/jumbo p0, "no need to adjust seekTime"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-wide p3

    :cond_0
    const/4 v0, 0x1

    if-nez p1, :cond_1

    if-ne p2, v0, :cond_5

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    :goto_0
    sub-long p3, p5, p3

    goto :goto_1

    :cond_2
    const/4 v2, 0x2

    if-ne p1, v2, :cond_5

    if-nez p2, :cond_3

    cmp-long p1, p3, p5

    if-ltz p1, :cond_5

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    invoke-virtual {p0}, Lcom/samsung/vekit/Layer/LayerGroup;->calculateTotalDuration()J

    move-result-wide p0

    sub-long p3, p0, p3

    goto :goto_1

    :cond_3
    if-ne p2, v0, :cond_5

    cmp-long p0, p3, p5

    if-gez p0, :cond_4

    goto :goto_0

    :cond_4
    sub-long/2addr p3, p5

    :cond_5
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo p1, "adjustedSeekTime: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 p0, 0x0

    cmp-long p2, p3, p0

    if-gez p2, :cond_6

    return-wide p0

    :cond_6
    return-wide p3
.end method

.method private blacklist applySEFSlowRegion(Lcom/samsung/vekit/Item/VideoItem;IIF)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-direct {v0, v2}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getOriginalTimestamp(I)I

    move-result v2

    move/from16 v3, p3

    invoke-direct {v0, v3}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getOriginalTimestamp(I)I

    move-result v3

    int-to-long v4, v2

    invoke-virtual {v1, v4, v5}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    int-to-long v9, v3

    invoke-virtual {v1, v9, v10}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v6, v4, v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setStartTimeMs(J)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v4, v9, v10}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setEndTimeMs(J)V

    const-string/jumbo v4, "videoItem region table"

    const-string/jumbo v5, "MediaCaptureWrapper"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x0

    const/4 v7, 0x1

    move v13, v6

    move v14, v7

    :goto_0
    if-ge v6, v4, :cond_2

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    move-object v15, v7

    check-cast v15, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    invoke-virtual {v15}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getStartTime()I

    move-result v7

    if-lt v2, v7, :cond_2

    invoke-virtual {v15}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getEndTime()I

    move-result v7

    const/high16 v16, 0x3f800000    # 1.0f

    const-string v8, ":"

    const-string v11, " ~ "

    const-string/jumbo v12, "] "

    move-object/from16 p0, v12

    const-string/jumbo v12, "["

    if-gt v3, v7, :cond_0

    new-instance v6, Lcom/samsung/vekit/Common/Object/Region;

    move-object v0, v8

    int-to-long v7, v2

    invoke-virtual {v15}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getSpeedRate()F

    move-result v4

    mul-float v4, v4, p4

    move-object/from16 v17, v12

    const/4 v12, 0x1

    move-object v1, v15

    move-object/from16 v15, p0

    move-object/from16 p0, v1

    move-object v1, v11

    move v11, v4

    move-object v4, v1

    move-object/from16 v1, v17

    invoke-direct/range {v6 .. v12}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getSpeedRate()F

    move-result v0

    mul-float v0, v0, p4

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    int-to-float v0, v13

    sub-int/2addr v3, v2

    int-to-float v1, v3

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getSpeedRate()F

    move-result v2

    mul-float v2, v2, p4

    div-float v16, v16, v2

    mul-float v1, v1, v16

    add-float/2addr v0, v1

    float-to-int v13, v0

    move-object/from16 v7, p1

    invoke-virtual {v7, v6}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    goto/16 :goto_1

    :cond_0
    move-object v7, v15

    move-object/from16 v15, p0

    move-object/from16 p0, v7

    move-object v7, v1

    move-object v1, v12

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getEndTime()I

    move-result v12

    if-ge v2, v12, :cond_1

    new-instance v17, Lcom/samsung/vekit/Common/Object/Region;

    move/from16 p3, v3

    move/from16 p2, v4

    int-to-long v3, v2

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getEndTime()I

    move-result v12

    move-wide/from16 v18, v3

    int-to-long v3, v12

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getSpeedRate()F

    move-result v12

    mul-float v22, v12, p4

    const/16 v23, 0x1

    move-wide/from16 v20, v3

    invoke-direct/range {v17 .. v23}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    move-object/from16 v3, v17

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, v14, 0x1

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getEndTime()I

    move-result v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getSpeedRate()F

    move-result v8

    mul-float v8, v8, p4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    int-to-float v4, v13

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getEndTime()I

    move-result v8

    sub-int/2addr v8, v2

    int-to-float v2, v8

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getSpeedRate()F

    move-result v8

    mul-float v8, v8, p4

    div-float v16, v16, v8

    mul-float v2, v2, v16

    add-float/2addr v4, v2

    float-to-int v13, v4

    invoke-virtual {v7, v3}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getEndTime()I

    move-result v2

    move/from16 v4, p2

    move/from16 v3, p3

    move v14, v1

    :cond_1
    move-object v1, v7

    goto/16 :goto_0

    :cond_2
    move-object v7, v1

    :goto_1
    int-to-long v0, v13

    invoke-virtual {v7, v0, v1}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    return-void
.end method

.method private blacklist checkLogVideo(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isLogVideo()Z

    move-result p0

    return p0
.end method

.method private blacklist checkSlowFastVideoType(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;)V
    .locals 1

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isFast()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isFastVideo:Ljava/lang/Boolean;

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isNormalSlow()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideo:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlowV2()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideoV2:Ljava/lang/Boolean;

    :cond_0
    return-void
.end method

.method private blacklist getOriginalTimestamp(I)I
    .locals 9

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    invoke-virtual {v4}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getEndTime()I

    move-result v5

    invoke-virtual {v4}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getStartTime()I

    move-result v6

    sub-int/2addr v5, v6

    int-to-float v6, v5

    invoke-virtual {v4}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getSpeedRate()F

    move-result v7

    div-float/2addr v6, v7

    int-to-float v7, p1

    int-to-float v8, v1

    add-float/2addr v8, v6

    cmpg-float v6, v7, v8

    if-gez v6, :cond_0

    sub-int/2addr p1, v1

    int-to-float p0, v2

    int-to-float p1, p1

    invoke-virtual {v4}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getSpeedRate()F

    move-result v0

    mul-float/2addr p1, v0

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0

    :cond_0
    add-int/2addr v2, v5

    float-to-int v1, v8

    goto :goto_0

    :cond_1
    return v2
.end method

.method private static blacklist getSpeedRate(IZZ)F
    .locals 4

    if-eqz p2, :cond_0

    const/4 p2, 0x2

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x40000000    # 2.0f

    packed-switch p0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "Invalid speedIndex: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    const/high16 p0, 0x42000000    # 32.0f

    return p0

    :pswitch_1
    const/high16 p0, 0x41800000    # 16.0f

    return p0

    :pswitch_2
    return v1

    :pswitch_3
    return v2

    :pswitch_4
    return v3

    :pswitch_5
    if-eqz p1, :cond_1

    int-to-float p0, p2

    div-float/2addr v0, p0

    return v0

    :cond_1
    const/high16 p0, 0x3e000000    # 0.125f

    return p0

    :pswitch_6
    if-eqz p1, :cond_2

    int-to-float p0, p2

    div-float/2addr v3, p0

    return v3

    :cond_2
    const/high16 p0, 0x3e800000    # 0.25f

    return p0

    :pswitch_7
    if-eqz p1, :cond_3

    int-to-float p0, p2

    div-float/2addr v2, p0

    return v2

    :cond_3
    const/high16 p0, 0x3f000000    # 0.5f

    return p0

    :pswitch_8
    if-eqz p1, :cond_4

    int-to-float p0, p2

    div-float/2addr v1, p0

    return v1

    :cond_4
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private blacklist getTargetRecordingMode(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;I)I
    .locals 2

    invoke-static {p2}, Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;->getType(I)Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;

    move-result-object v0

    sget-object v1, Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;->MEDIACAPTURE_INSTANT_SLOMO:Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isHDR10Plus()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sdrConversion:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_0

    sget-object p0, Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;->MEDIACAPTURE_INSTANT_SLOMO_HDR10_PLUS:Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;

    invoke-virtual {p0}, Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;->getValue()I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isLogVideo()Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;->MEDIACAPTURE_INSTANT_SLOMO_LOG_VIDEO:Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;

    invoke-virtual {p0}, Lcom/samsung/vekit/Common/Type/MediaCaptureExportMode;->getValue()I

    move-result p0

    return p0

    :cond_1
    return p2
.end method

.method private blacklist hasValidSurface()Z
    .locals 3

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->hasSurface:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string/jumbo p0, "MediaCaptureWrapper"

    const-string/jumbo v0, "no surface yet"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {p0}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    if-le p0, v2, :cond_1

    return v2

    :cond_1
    return v1
.end method

.method private blacklist initializeExportController()V
    .locals 5

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "initializeExportController"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->updateOutputInfoForExportMode()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEController;->setExportInfo(Lcom/samsung/vekit/Common/Object/ExportInfo;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    sget-object v1, Lcom/samsung/vekit/Common/Type/FrameworkLoadType;->BOTH:Lcom/samsung/vekit/Common/Type/FrameworkLoadType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/ViewMode;->EXPORT:Lcom/samsung/vekit/Common/Type/ViewMode;

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Control/VEController;->initializeController(Lcom/samsung/vekit/Common/Type/FrameworkLoadType;Lcom/samsung/vekit/Common/Type/ViewMode;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Control/VEController;->setVideoBufferSize(II)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    new-instance v1, Lcom/samsung/vekit/Common/Object/Vector4;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v4}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v1, v2, v2, v3, v4}, Lcom/samsung/vekit/Common/Object/Vector4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEController;->setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->initialize()V

    return-void
.end method

.method private blacklist initializePreviewController(Landroid/view/SurfaceHolder;)V
    .locals 5

    const-string/jumbo v0, "initializePreviewController"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/samsung/vekit/Common/Object/ExportInfo;

    const/16 v2, 0x170

    const/4 v3, 0x0

    const/16 v4, 0x28e

    invoke-direct {v0, v4, v2, v3}, Lcom/samsung/vekit/Common/Object/ExportInfo;-><init>(IILjava/io/FileDescriptor;)V

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    const/16 v2, 0x9

    invoke-virtual {v0, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setAuthor(I)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    sget-object v2, Lcom/samsung/vekit/Common/Type/FrameworkLoadType;->BOTH:Lcom/samsung/vekit/Common/Type/FrameworkLoadType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/ViewMode;->PREVIEW:Lcom/samsung/vekit/Common/Type/ViewMode;

    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Control/VEController;->initializeController(Lcom/samsung/vekit/Common/Type/FrameworkLoadType;Lcom/samsung/vekit/Common/Type/ViewMode;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v2

    sget-object v3, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Control/VEController;->setSurface(Landroid/view/Surface;Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0, v4, v4}, Lcom/samsung/vekit/Control/VEController;->setVideoBufferSize(II)V

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "initializePreviewController surface frame: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    new-instance v1, Lcom/samsung/vekit/Common/Object/Vector4;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v1, v2, v2, v3, p1}, Lcom/samsung/vekit/Common/Object/Vector4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEController;->setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->initialize()V

    return-void
.end method

.method public static blacklist isHevcEncodingSupported()Z
    .locals 7

    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-static {v2}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v3

    move v4, v1

    :goto_1
    array-length v5, v3

    if-ge v4, v5, :cond_2

    aget-object v5, v3, v4

    const-string/jumbo v6, "video/hevc"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private static blacklist makeCreationTimeForOutFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    const-string/jumbo v0, "original creation time is too abnormal : "

    const/4 v1, 0x0

    const-string/jumbo v2, "MediaCaptureWrapper"

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long v7, v3, v5

    const-wide v9, 0xfffffffeL

    cmp-long v7, v7, v9

    if-gtz v7, :cond_2

    const-wide/16 v7, 0x0

    cmp-long v7, v3, v7

    if-gez v7, :cond_1

    goto :goto_0

    :cond_1
    add-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    const-string/jumbo p0, "original creation time is not a numeric format"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_3
    :goto_1
    const-string/jumbo p0, "original creation time is null"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private blacklist needPreview()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isGifSharing:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_0

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :cond_0
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private blacklist updateOutputInfoForExportMode()V
    .locals 5

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "updateOutputInfoForExportMode"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    if-nez v1, :cond_0

    new-instance v1, Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v4}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getOutPfd()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/samsung/vekit/Common/Object/ExportInfo;-><init>(IILjava/io/FileDescriptor;)V

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    :cond_0
    iget v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputFormat:I

    if-nez v2, :cond_1

    iget v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->gifFrameRate:I

    invoke-virtual {v1, v0}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setFrameRate(I)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    sget-object v0, Lcom/samsung/vekit/Common/Type/VideoCodecType;->AGIF:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setVideoCodecType(Lcom/samsung/vekit/Common/Type/VideoCodecType;)V

    return-void

    :cond_1
    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setAuthor(I)V

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->preserveAudio:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setPreserveAudio(Z)V

    iget v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->recordingMode:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v2

    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->recordingMode:I

    invoke-direct {p0, v2, v3}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getTargetRecordingMode(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setRecordingMode(I)V

    :cond_2
    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    const-string/jumbo v2, "H.264"

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getCodecVideo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isHevcEncodingSupported()Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/samsung/vekit/Common/Type/VideoCodecType;->HEVC:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    goto :goto_1

    :cond_4
    :goto_0
    sget-object v2, Lcom/samsung/vekit/Common/Type/VideoCodecType;->AVC:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    :goto_1
    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setVideoCodecType(Lcom/samsung/vekit/Common/Type/VideoCodecType;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDateString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->DateToCreationTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->makeCreationTimeForOutFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v2, v1}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setCreationTime(Ljava/lang/String;)V

    :cond_5
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getLocation()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getLocation()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setLocation(Ljava/lang/String;)V

    :cond_6
    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getUtcOffset()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setUtcOffset(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingType()I

    move-result v1

    if-ltz v1, :cond_7

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingType()I

    move-result v1

    const/16 v2, 0x64

    if-gt v1, v2, :cond_7

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getBrandName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setBrandName(Ljava/lang/String;)V

    :cond_7
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getContentColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v2, v1}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setContentColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDepth()I

    move-result v2

    sget-object v3, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    if-eq v1, v3, :cond_8

    const/16 v2, 0xa

    :cond_8
    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setBitDepth(I)V

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isDv:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->checkLogVideo(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    sget-object v2, Lcom/samsung/vekit/Common/Type/ContentColorType;->LOG:Lcom/samsung/vekit/Common/Type/ContentColorType;

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setContentColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    :cond_9
    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setFrameRate(I)V

    :cond_a
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sdrConversion:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    sget-object v1, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setContentColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setBitDepth(I)V

    :cond_b
    return-void
.end method

.method private blacklist updateSEFSpeedRegion(Ljava/lang/String;J)Z
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string/jumbo v4, "MediaCaptureWrapper"

    const/4 v5, 0x0

    if-nez v1, :cond_0

    const-string/jumbo v0, "No SEF Slow Region"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    :cond_0
    const-string/jumbo v6, "\\*"

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v6

    invoke-virtual {v6}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getSlowVideoInfo()Lcom/samsung/vekit/Common/Object/SlowVideoInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Object/SlowVideoInfo;->getCaptureFramerate()I

    move-result v6

    const/16 v7, 0x78

    if-ne v6, v7, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    move v6, v5

    :goto_0
    const-string/jumbo v7, "SEF speed region table"

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    array-length v7, v1

    move v9, v5

    move v10, v9

    const/4 v11, 0x1

    :goto_1
    const-string v12, " ~ "

    const-string/jumbo v13, "] "

    const-string/jumbo v14, "["

    const-string v15, ":"

    if-ge v9, v7, :cond_5

    move/from16 v16, v5

    aget-object v5, v1, v9

    invoke-virtual {v5, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v17, v5, v16

    const/16 p1, 0x1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aget-object v17, v5, p1

    move-object/from16 v18, v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v17, 0x2

    aget-object v5, v5, v17

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    move/from16 v17, v7

    if-le v8, v10, :cond_2

    iget-object v7, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    move/from16 v19, v9

    new-instance v9, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    iget-object v2, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideoV2:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    move/from16 v3, p1

    invoke-static {v3, v2, v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getSpeedRate(IZZ)F

    move-result v2

    invoke-direct {v9, v0, v10, v8, v2}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;-><init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;IIF)V

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v3, v11, 0x1

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideoV2:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    const/4 v9, 0x1

    invoke-static {v9, v7, v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getSpeedRate(IZZ)F

    move-result v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v11, v3

    goto :goto_2

    :cond_2
    move/from16 v19, v9

    :goto_2
    if-ne v8, v1, :cond_3

    const-string/jumbo v1, "abnormal SEF region."

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return v16

    :cond_3
    if-le v1, v8, :cond_4

    iget-object v2, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    new-instance v3, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    iget-object v7, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideoV2:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-static {v5, v7, v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getSpeedRate(IZZ)F

    move-result v7

    invoke-direct {v3, v0, v8, v1, v7}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;-><init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;IIF)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v3, v11, 0x1

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideoV2:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-static {v5, v7, v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getSpeedRate(IZZ)F

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v10, v1

    move v11, v3

    :cond_4
    add-int/lit8 v9, v19, 0x1

    move/from16 v5, v16

    move/from16 v7, v17

    move-object/from16 v1, v18

    goto/16 :goto_1

    :cond_5
    int-to-long v1, v10

    cmp-long v3, v1, p2

    if-gez v3, :cond_6

    cmp-long v1, p2, v1

    if-lez v1, :cond_6

    iget-object v1, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    new-instance v2, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    move-wide/from16 v7, p2

    long-to-int v3, v7

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideoV2:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    const/4 v9, 0x1

    invoke-static {v9, v5, v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getSpeedRate(IZZ)F

    move-result v5

    invoke-direct {v2, v0, v10, v3, v5}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;-><init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;IIF)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideoV2:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v9, 0x1

    invoke-static {v9, v0, v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getSpeedRate(IZZ)F

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :cond_6
    const/4 v9, 0x1

    :goto_3
    return v9
.end method


# virtual methods
.method public blacklist buildSpeedAppliedRegionTable()V
    .locals 10

    const-string/jumbo v0, "speed applied region table"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    move v5, v4

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    invoke-virtual {v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getEndTime()I

    move-result v7

    invoke-virtual {v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getStartTime()I

    move-result v8

    sub-int/2addr v7, v8

    int-to-float v7, v7

    invoke-virtual {v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;->getSpeedRate()F

    move-result v6

    div-float/2addr v7, v6

    float-to-int v6, v7

    add-int/2addr v6, v3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "["

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v8, v5, 0x1

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "] "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " ~ "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ":1"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v5, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->speedAppliedRegionInfos:Ljava/util/ArrayList;

    new-instance v7, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, p0, v3, v6, v9}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;-><init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;IIF)V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v3, v6

    move v5, v8

    goto :goto_0

    :cond_0
    return-void
.end method

.method public blacklist create()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->create()V

    return-void
.end method

.method public blacklist detachBackwardVideoItem()V
    .locals 2

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "detachBackwardVideoItem"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    iget v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Layer/MediaLayer;->detach(I)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v0}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v0

    iget v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Manager/ItemManager;->remove(I)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRebound:Ljava/lang/Boolean;

    return-void
.end method

.method public whitelist test-api finalize()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->finalizeController()V

    return-void
.end method

.method public blacklist generateLoopedContent()V
    .locals 15

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v1

    iget v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v1, v2}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/vekit/Item/VideoItem;

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getLoopCount()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "generateLoopedContent: loopCount="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "MediaCaptureWrapper"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    :goto_0
    mul-int/lit8 v5, v2, 0x2

    add-int/lit8 v5, v5, -0x1

    if-ge v3, v5, :cond_2

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v5

    sget-object v6, Lcom/samsung/vekit/Common/Type/ItemType;->VIDEO:Lcom/samsung/vekit/Common/Type/ItemType;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v8, "_loop_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v5

    check-cast v5, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/samsung/vekit/Item/VideoItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    rem-int/lit8 v6, v3, 0x2

    if-nez v6, :cond_0

    sget-object v7, Lcom/samsung/vekit/Common/Type/PlaybackType;->BACKWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    goto :goto_1

    :cond_0
    sget-object v7, Lcom/samsung/vekit/Common/Type/PlaybackType;->FORWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    :goto_1
    invoke-virtual {v5, v7}, Lcom/samsung/vekit/Item/VideoItem;->setPlaybackType(Lcom/samsung/vekit/Common/Type/PlaybackType;)V

    if-nez v6, :cond_1

    const-string/jumbo v6, "backward"

    goto :goto_2

    :cond_1
    const-string/jumbo v6, "forward"

    :goto_2
    const-string/jumbo v7, "playbacktype: "

    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v6, 0x0

    invoke-virtual {v5, v6, v7}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v6

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v8

    sub-long/2addr v6, v8

    invoke-virtual {v5, v6, v7}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getDuration()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    new-instance v8, Lcom/samsung/vekit/Common/Object/Region;

    iget-object v6, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getStartTimeMs()J

    move-result-wide v9

    iget-object v6, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getEndTimeMs()J

    move-result-wide v11

    iget-object v6, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getSpeedRate()F

    move-result v13

    const/4 v14, 0x0

    invoke-direct/range {v8 .. v14}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v5, v8}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v5}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v6

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v7

    invoke-virtual {v7}, Lcom/samsung/vekit/Panel/Panel;->getWidth()F

    move-result v7

    invoke-virtual {v6, v7}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v5}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v6

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v7

    invoke-virtual {v7}, Lcom/samsung/vekit/Panel/Panel;->getHeight()F

    move-result v7

    invoke-virtual {v6, v7}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPadding()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lcom/samsung/vekit/Item/VideoItem;->setPadding(J)V

    invoke-virtual {v5}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object v6, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v6, v5}, Lcom/samsung/vekit/Layer/MediaLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_2
    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {p0}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Created "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " looped items"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist generateReboundContent()V
    .locals 12

    const-string/jumbo v0, "generateReboundContent"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v2

    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/vekit/Item/VideoItem;

    sget-object v3, Lcom/samsung/vekit/Common/Type/PlaybackType;->FORWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setPlaybackType(Lcom/samsung/vekit/Common/Type/PlaybackType;)V

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v0

    sget-object v3, Lcom/samsung/vekit/Common/Type/ItemType;->VIDEO:Lcom/samsung/vekit/Common/Type/ItemType;

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getId()I

    move-result v3

    iput v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    sget-object v3, Lcom/samsung/vekit/Common/Type/PlaybackType;->BACKWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    invoke-virtual {v0, v3}, Lcom/samsung/vekit/Item/VideoItem;->setPlaybackType(Lcom/samsung/vekit/Common/Type/PlaybackType;)V

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/samsung/vekit/Item/VideoItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v3

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v4

    invoke-virtual {v4}, Lcom/samsung/vekit/Panel/Panel;->getWidth()F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v3

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v4

    invoke-virtual {v4}, Lcom/samsung/vekit/Panel/Panel;->getHeight()F

    move-result v4

    invoke-virtual {v3, v4}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4}, Lcom/samsung/vekit/Item/VideoItem;->setPadding(J)V

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->clearRegions()Lcom/samsung/vekit/Item/VideoItem;

    new-instance v5, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v6

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v8

    iget v10, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    const/4 v11, 0x0

    invoke-direct/range {v5 .. v11}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v0, v5}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v3

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    long-to-float v2, v3

    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    div-float/2addr v2, v3

    float-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "backwardVideoItem : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " ~ "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getDuration()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v1, v0}, Lcom/samsung/vekit/Layer/MediaLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v0}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRebound:Ljava/lang/Boolean;

    return-void
.end method

.method public blacklist getCaptureFrame(I)Landroid/graphics/Bitmap;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "getCaptureFrame: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-nez v0, :cond_0

    const-string/jumbo p0, "no mediaItem yet"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v0

    iget v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    int-to-long v1, p1

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v3

    sub-long/2addr v1, v3

    iget p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    if-nez p1, :cond_2

    :cond_1
    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result p1

    invoke-virtual {p0, v3, p1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->updateToDefaultResolution(II)V

    :cond_2
    iget p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    invoke-virtual {v0, v1, v2, p1, p0}, Lcom/samsung/vekit/Item/VideoItem;->getCachedFrame(JII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getController()Lcom/samsung/vekit/Control/VEController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    return-object p0
.end method

.method public blacklist getMediaItem()Lcom/samsung/vekit/Item/Item;
    .locals 1

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v0

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v0, p0}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Item/Item;

    return-object p0
.end method

.method public blacklist getPositionForPreview()I
    .locals 4

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getCurrentMediaPosition()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->adjustedStartTimeMs:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionStartTimeMs:J

    add-long/2addr v0, v2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "getPositionForPreview : "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v2, "MediaCaptureWrapper"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    long-to-int p0, v0

    return p0
.end method

.method public blacklist getProgressForCapture()F
    .locals 4

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "getProgressForCapture"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    invoke-virtual {v0}, Lcom/samsung/vekit/Layer/LayerGroup;->calculateTotalDuration()J

    move-result-wide v0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->getExportPosition()J

    move-result-wide v2

    long-to-float p0, v2

    long-to-float v0, v0

    div-float/2addr p0, v0

    return p0
.end method

.method public blacklist getState()Lcom/samsung/vekit/Common/State/VEKitState;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->getState()Lcom/samsung/vekit/Common/State/VEKitState;

    move-result-object p0

    return-object p0
.end method

.method public blacklist initialize()V
    .locals 4

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "initialize"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getLayerManager()Lcom/samsung/vekit/Manager/LayerManager;

    move-result-object v1

    sget-object v2, Lcom/samsung/vekit/Common/Type/LayerType;->MEDIA:Lcom/samsung/vekit/Common/Type/LayerType;

    const-string/jumbo v3, "MediaLayer"

    invoke-virtual {v1, v2, v3}, Lcom/samsung/vekit/Manager/LayerManager;->create(Lcom/samsung/vekit/Common/Type/LayerType;Ljava/lang/String;)Lcom/samsung/vekit/Layer/Layer;

    move-result-object v1

    check-cast v1, Lcom/samsung/vekit/Layer/MediaLayer;

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getLayerGroup()Lcom/samsung/vekit/Layer/LayerGroup;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->layerGroup:Lcom/samsung/vekit/Layer/LayerGroup;

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v0, p0}, Lcom/samsung/vekit/Layer/LayerGroup;->attach(Lcom/samsung/vekit/Layer/Layer;)V

    return-void
.end method

.method public blacklist loadGraphics()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->loadGraphics()V

    return-void
.end method

.method public blacklist loadMultimedia()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->loadMultimedia()V

    return-void
.end method

.method public blacklist pausePlayback()V
    .locals 2

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "pausePlayback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->pause()V

    return-void
.end method

.method public blacklist prepare()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const-string/jumbo v0, "prepare"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    if-nez v0, :cond_0

    const-string/jumbo p0, "prepare mSourceInfo is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->setParams()V

    return-void
.end method

.method public blacklist release()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->release()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->release()V

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->surfaceCallback:Landroid/view/SurfaceHolder$Callback;

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    :cond_1
    return-void
.end method

.method public blacklist restart()V
    .locals 4

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "restart"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    const-wide/16 v1, 0x0

    sget-object v3, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/vekit/Control/VEController;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)Lcom/samsung/vekit/Control/VEController;

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->show()V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->play()V

    return-void
.end method

.method public blacklist saveMotionPhotoRebound()V
    .locals 2

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "saveMotionPhotoRebound"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->generateLoopedContent()V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->play()V

    :cond_0
    return-void
.end method

.method public blacklist seekForPreview(I)V
    .locals 11

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->isPlaying()Z

    move-result v0

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->pause()V

    int-to-long v1, p1

    iget-wide v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->adjustedStartTimeMs:J

    sub-long/2addr v1, v3

    iget-wide v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionStartTimeMs:J

    sub-long/2addr v1, v3

    iget-wide v5, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionEndTimeMs:J

    sub-long v7, v5, v3

    const-wide/16 v9, 0x7d

    cmp-long v7, v7, v9

    if-lez v7, :cond_0

    sub-long v7, v5, v3

    sub-long/2addr v7, v9

    cmp-long v7, v1, v7

    if-lez v7, :cond_0

    sub-long/2addr v5, v3

    sub-long v1, v5, v9

    :cond_0
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gez v5, :cond_1

    move-wide v1, v3

    :cond_1
    long-to-float v1, v1

    iget v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    div-float/2addr v1, v2

    float-to-long v1, v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "seekForPreview seekTo dstTimeMs: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", seekTime: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", playbackSpeed: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "MediaCaptureWrapper"

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    sget-object v3, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {p1, v1, v2, v3}, Lcom/samsung/vekit/Control/VEController;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)Lcom/samsung/vekit/Control/VEController;

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->show()V

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->play()V

    :cond_2
    return-void
.end method

.method public blacklist setAudioVolumeFade(IIIII)V
    .locals 4

    const-string/jumbo v0, "setAudioVolumeFade"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->preserveAudio:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-static {p1}, Lcom/samsung/vekit/Common/Type/AudioVolumeFadeType;->getType(I)Lcom/samsung/vekit/Common/Type/AudioVolumeFadeType;

    move-result-object p0

    sget-object p1, Lcom/samsung/vekit/Control/MediaCaptureWrapper$2;->$SwitchMap$com$samsung$vekit$Common$Type$AudioVolumeFadeType:[I

    invoke-virtual {p0}, Lcom/samsung/vekit/Common/Type/AudioVolumeFadeType;->ordinal()I

    move-result p0

    aget p0, p1, p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_6

    const/4 p1, 0x2

    const-string v0, ", fadeInDuration : "

    const-string/jumbo v2, "fadeInStart : "

    if-eq p0, p1, :cond_4

    const/4 p1, 0x3

    const-string v3, ", fadeOutDuration : "

    if-eq p0, p1, :cond_2

    const/4 p1, 0x4

    if-ne p0, p1, :cond_1

    if-ltz p2, :cond_0

    if-lez p3, :cond_0

    if-ltz p4, :cond_0

    if-lez p5, :cond_0

    goto/16 :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", fadeOutStart : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "no argument"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    if-ltz p4, :cond_3

    if-lez p5, :cond_3

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "fadeOutStart : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    if-ltz p2, :cond_5

    if-lez p3, :cond_5

    goto :goto_0

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    if-gez p2, :cond_7

    if-gez p3, :cond_7

    if-gez p4, :cond_7

    if-gez p5, :cond_7

    :goto_0
    const-string/jumbo p0, "setAudioVolumeFade: not supported"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "unnecessary setup: no volume fade"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    const-string/jumbo p0, "point1"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo p1, "setAudioVolumeFade supported only when audio is enabled"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setBackgroundMusic(Lcom/samsung/android/media/SemBackgroundMusic;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    if-eqz p1, :cond_6

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/samsung/android/media/SemBackgroundMusic;->writeToParcel(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/os/Parcel;->setDataPosition(I)V

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const-string/jumbo v1, "MediaCaptureWrapper"

    if-eqz v0, :cond_5

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-long v6, p1

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-long v8, p1

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-long v10, p1

    const-wide/16 v12, 0x0

    cmp-long p1, v2, v12

    if-ltz p1, :cond_0

    cmp-long p1, v4, v12

    if-ltz p1, :cond_0

    cmp-long p1, v6, v12

    if-ltz p1, :cond_0

    cmp-long p1, v8, v12

    if-ltz p1, :cond_0

    cmp-long p1, v10, v12

    if-ltz p1, :cond_0

    cmp-long p1, v6, v8

    if-gtz p1, :cond_0

    goto/16 :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo p1, "invalid bgm info"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    move v9, p1

    :goto_0
    if-ge v9, v0, :cond_2

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v10

    invoke-static {v10}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v10

    invoke-virtual {v10}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v10

    int-to-long v10, v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-virtual {v8, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    if-ne v3, v2, :cond_3

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v2

    invoke-virtual {v8, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    :cond_3
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gt v0, p1, :cond_4

    :goto_1
    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    const-string/jumbo p0, "setBackgroundMusic: not supported"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "lastIndex "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " > durationList "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    const-string/jumbo p0, "invalid Bgm info"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo p1, "bgminfo size: 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "BackgroundMusic param cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setBoomerangInfo(IIFI)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const-string/jumbo v0, "setBoomerangInfo"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ltz p1, :cond_0

    if-ltz p2, :cond_0

    if-eq p1, p2, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p3, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    if-lt p4, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Boomerang config) "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    new-instance v1, Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    int-to-long v2, p1

    int-to-long v4, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;-><init>(JJFI)V

    iput-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "invalid argument for Boomerang config"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setCachedMediaSource()V
    .locals 20

    move-object/from16 v0, p0

    const-string/jumbo v1, "setCachedMediaSource"

    const-string/jumbo v2, "MediaCaptureWrapper"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v3

    sget-object v4, Lcom/samsung/vekit/Common/Type/ContentType;->CACHED_VIDEO:Lcom/samsung/vekit/Common/Type/ContentType;

    const-string/jumbo v5, "DefaultContent"

    invoke-virtual {v3, v4, v5}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object v3

    check-cast v3, Lcom/samsung/vekit/Content/CachedVideo;

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v4}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v4

    new-instance v5, Lcom/samsung/vekit/Common/Object/PreviewInfo;

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getContentColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/samsung/vekit/Common/Object/PreviewInfo;-><init>(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v6

    sget-object v7, Lcom/samsung/vekit/Common/Type/ExtensionType;->ENABLE_UNLIMITED_CODEC_TYPE:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v7}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    invoke-virtual {v6, v7, v8}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    invoke-direct {v0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->needPreview()Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_0

    sget-object v7, Lcom/samsung/vekit/Common/Type/ExtensionType;->EXCLUDE_AUDIO_TRACK:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v7}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v8}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    :cond_0
    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v6, v5}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFilePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setFilePath(Ljava/lang/String;)V

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getFd()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setFd(Ljava/io/FileDescriptor;)V

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFileOffset()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Lcom/samsung/vekit/Content/CachedVideo;->setFileOffset(J)V

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFileLength()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Lcom/samsung/vekit/Content/CachedVideo;->setFileLength(J)V

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHttpServiceBinder()Landroid/os/IBinder;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHttpServiceBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setHttpServiceBinder(Landroid/os/IBinder;)V

    :cond_1
    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setWidth(I)V

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setHeight(I)V

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getContentColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setFrameRate(I)V

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v5

    invoke-virtual {v5}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->getValueIn()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setRecordingMode(I)V

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->checkSlowFastVideoType(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;)V

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideo:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isFastVideo:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    move v5, v8

    :goto_1
    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Content/CachedVideo;->setSlowMotion(Z)V

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    const-string v6, " : "

    const-string v7, " ~ "

    if-eqz v5, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "rebound : "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v9}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getStartTimeMs()J

    move-result-wide v9

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v9}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getEndTimeMs()J

    move-result-wide v9

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v9}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getSpeedRate()F

    move-result v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    iget-object v9, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v9}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getStartTimeMs()J

    move-result-wide v9

    invoke-virtual {v5, v9, v10}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setStartTimeMs(J)V

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    iget-object v9, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v9}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getEndTimeMs()J

    move-result-wide v9

    invoke-virtual {v5, v9, v10}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setEndTimeMs(J)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "source duration : "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v9}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v9

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v9}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getEndTimeMs()J

    move-result-wide v9

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isGifSharing:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_7

    iget v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    if-eqz v5, :cond_5

    iget v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    if-nez v5, :cond_6

    :cond_5
    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v5

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v9

    invoke-virtual {v0, v5, v9}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->updateToDefaultResolution(II)V

    :cond_6
    new-instance v10, Lcom/samsung/vekit/Content/CachedVideo$FrameCachingInfo;

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v11

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getEndTimeMs()J

    move-result-wide v13

    iget v15, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    iget v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    iget v9, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->gifFrameRate:I

    int-to-float v9, v9

    const/high16 v16, 0x447a0000    # 1000.0f

    div-float v9, v16, v9

    float-to-int v9, v9

    sget-object v18, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    move/from16 v16, v5

    move/from16 v17, v9

    invoke-direct/range {v10 .. v18}, Lcom/samsung/vekit/Content/CachedVideo$FrameCachingInfo;-><init>(JJIIILcom/samsung/vekit/Common/Type/ContentColorType;)V

    goto :goto_2

    :cond_7
    new-instance v11, Lcom/samsung/vekit/Content/CachedVideo$FrameCachingInfo;

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v12

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getEndTimeMs()J

    move-result-wide v14

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v16

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v17

    const/16 v18, 0x21

    sget-object v19, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    invoke-direct/range {v11 .. v19}, Lcom/samsung/vekit/Content/CachedVideo$FrameCachingInfo;-><init>(JJIIILcom/samsung/vekit/Common/Type/ContentColorType;)V

    move-object v10, v11

    :goto_2
    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v11

    iput-wide v11, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->adjustedStartTimeMs:J

    invoke-virtual {v3, v10}, Lcom/samsung/vekit/Content/CachedVideo;->setFrameCachingInfo(Lcom/samsung/vekit/Content/CachedVideo$FrameCachingInfo;)V

    invoke-virtual {v3}, Lcom/samsung/vekit/Content/CachedVideo;->update()V

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v1

    sget-object v5, Lcom/samsung/vekit/Common/Type/ItemType;->VIDEO:Lcom/samsung/vekit/Common/Type/ItemType;

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFilePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v5, v9}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v1

    check-cast v1, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getId()I

    move-result v5

    iput v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v1, v3}, Lcom/samsung/vekit/Item/VideoItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    invoke-direct {v0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->hasValidSurface()Z

    move-result v3

    if-eqz v3, :cond_8

    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v3}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "setCachedMediaSource adopt surface size: "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v9, "x"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v5

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v5, v9}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v5

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v5, v3}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    goto :goto_3

    :cond_8
    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v3

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v3

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    :goto_3
    const-wide/16 v9, 0x0

    invoke-virtual {v1, v9, v10}, Lcom/samsung/vekit/Item/VideoItem;->setPadding(J)V

    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isGifSharing:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_9

    iget v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->kDefaultIntervalMs:I

    int-to-long v9, v3

    invoke-virtual {v1, v9, v10}, Lcom/samsung/vekit/Item/VideoItem;->setFrameCachingProgressUpdateInterval(J)V

    goto :goto_4

    :cond_9
    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getCallbackIntervalMs()I

    move-result v3

    int-to-long v9, v3

    invoke-virtual {v1, v9, v10}, Lcom/samsung/vekit/Item/VideoItem;->setFrameCachingProgressUpdateInterval(J)V

    :goto_4
    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    if-eqz v3, :cond_a

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getDurationMs()J

    move-result-wide v9

    long-to-float v3, v9

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getSpeedRate()F

    move-result v5

    div-float/2addr v3, v5

    float-to-long v9, v3

    invoke-virtual {v1, v9, v10}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    new-instance v11, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v12

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v14

    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->getSpeedRate()F

    move-result v16

    const/16 v17, 0x0

    invoke-direct/range {v11 .. v17}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v1, v11}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    goto :goto_5

    :cond_a
    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getDurationMs()J

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    :goto_5
    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getEndTimeMs()J

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iput-object v1, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaItem:Lcom/samsung/vekit/Item/Item;

    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v3}, Lcom/samsung/vekit/Layer/MediaLayer;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v3

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v3}, Lcom/samsung/vekit/Layer/MediaLayer;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v3

    invoke-virtual {v4}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v3}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v3, v1}, Lcom/samsung/vekit/Layer/MediaLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "direction : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->direction:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->direction:I

    if-nez v3, :cond_b

    sget-object v3, Lcom/samsung/vekit/Common/Type/PlaybackType;->FORWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    invoke-virtual {v1, v3}, Lcom/samsung/vekit/Item/VideoItem;->setPlaybackType(Lcom/samsung/vekit/Common/Type/PlaybackType;)V

    goto :goto_6

    :cond_b
    if-ne v3, v8, :cond_c

    sget-object v3, Lcom/samsung/vekit/Common/Type/PlaybackType;->BACKWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    invoke-virtual {v1, v3}, Lcom/samsung/vekit/Item/VideoItem;->setPlaybackType(Lcom/samsung/vekit/Common/Type/PlaybackType;)V

    goto :goto_6

    :cond_c
    const/4 v4, 0x2

    if-ne v3, v4, :cond_d

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->generateReboundContent()V

    :cond_d
    :goto_6
    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "forward videoItem : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getDuration()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->frameCachingListener:Lcom/samsung/vekit/Listener/FrameCachingListener;

    invoke-virtual {v1, v0}, Lcom/samsung/vekit/Item/VideoItem;->startFrameCache(Lcom/samsung/vekit/Listener/FrameCachingListener;)V

    return-void
.end method

.method public blacklist setDataSource(Ljava/io/FileDescriptor;JJ)V
    .locals 4

    if-eqz p1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setDataSource fd: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", offset: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", length: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v2, 0x0

    cmp-long v0, p2, v2

    if-ltz v0, :cond_0

    cmp-long v0, p4, v2

    if-ltz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-direct {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;-><init>()V

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    :try_start_0
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setPfd(Landroid/os/ParcelFileDescriptor;)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {p1, p2, p3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setFdOffset(J)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {p0, p4, p5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setFdLength(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "failed to dup fd: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "fd : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, ", length : "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, ", fd valid : "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->valid()Z

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "fd is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setDataSource(Ljava/lang/String;Landroid/os/IBinder;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setDataSource path. httpService : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-direct {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;-><init>()V

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0, p1}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setFilePath(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {p0, p2}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setHttpServiceBinder(Landroid/os/IBinder;)V

    :cond_0
    return-void
.end method

.method public blacklist setDisplay(Landroid/view/SurfaceHolder;)V
    .locals 2

    const-string/jumbo v0, "setdisplay"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_0

    const-string/jumbo p0, "surfaceHolder is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isGifSharing:Ljava/lang/Boolean;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->hasSurface:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->surfaceCallback:Landroid/view/SurfaceHolder$Callback;

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    const-string/jumbo v0, "added callback to SurfaceHolder"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0, p1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->initializePreviewController(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method public blacklist setDynamicViewingConfiguration(Ljava/util/ArrayList;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const-string/jumbo v0, "setDynamicViewingConfiguration()"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isDv:Ljava/lang/Boolean;

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mDVInfos:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mDVInfos:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "setDVinfo : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getStartTimeMs()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " ~ "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getEndTimeMs()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getSpeedRate()F

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getStartTimeMs()I

    move-result v4

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getEndTimeMs()I

    move-result v5

    if-le v4, v5, :cond_1

    iget-object v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSuggestedEditsBoomerang:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string/jumbo v0, "suggested Edits Boomerang: unsupported"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isDv:Ljava/lang/Boolean;

    new-instance v4, Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getEndTimeMs()I

    move-result v0

    int-to-long v5, v0

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getStartTimeMs()I

    move-result v0

    int-to-long v7, v0

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getSpeedRate()F

    move-result v9

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    div-int/lit8 v10, p1, 0x2

    invoke-direct/range {v4 .. v10}, Lcom/samsung/vekit/Common/Object/BoomerangInfo;-><init>(JJFI)V

    iput-object v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mBoomerangInfo:Lcom/samsung/vekit/Common/Object/BoomerangInfo;

    goto :goto_1

    :cond_1
    iget-object v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->hasSurface:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->setSpeedRate(F)V

    :cond_2
    iget-object v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mDVInfos:Ljava/util/ArrayList;

    new-instance v5, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;

    invoke-direct {v5, v3}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;-><init>(Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->hasSurface:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->setCachedMediaSource()V

    :cond_4
    return-void
.end method

.method public blacklist setExportStatusListener(Lcom/samsung/vekit/Listener/ExportStatusListener;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEController;->setExportStatusListener(Lcom/samsung/vekit/Listener/ExportStatusListener;)V

    return-void
.end method

.method public blacklist setFrameCachingListener(Lcom/samsung/vekit/Listener/FrameCachingListener;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->frameCachingListener:Lcom/samsung/vekit/Listener/FrameCachingListener;

    return-void
.end method

.method public blacklist setMediaSource()V
    .locals 20

    move-object/from16 v0, p0

    const-string/jumbo v1, "setMediaSource"

    const-string/jumbo v2, "MediaCaptureWrapper"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v1}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/VEContext;->getContentManager()Lcom/samsung/vekit/Manager/ContentManager;

    move-result-object v3

    sget-object v4, Lcom/samsung/vekit/Common/Type/ContentType;->VIDEO:Lcom/samsung/vekit/Common/Type/ContentType;

    const-string/jumbo v5, "DefaultContent"

    invoke-virtual {v3, v4, v5}, Lcom/samsung/vekit/Manager/ContentManager;->create(Lcom/samsung/vekit/Common/Type/ContentType;Ljava/lang/String;)Lcom/samsung/vekit/Content/Content;

    move-result-object v3

    check-cast v3, Lcom/samsung/vekit/Content/Video;

    iput-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    iget-object v3, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v4

    invoke-direct {v0, v4}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->checkSlowFastVideoType(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideo:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isFastVideo:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_0
    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideo:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string/jumbo v4, "Slow"

    goto :goto_0

    :cond_1
    const-string/jumbo v4, "Fast"

    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "extractSEFData for "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " Video"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getSlowFastSefSpeedRegionInfo()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v4

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v6

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result v7

    invoke-virtual {v0, v4, v5, v6, v7}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->updateDefaultSpeedRegion(JLcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;I)V

    goto :goto_1

    :cond_2
    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v5

    invoke-direct {v0, v4, v5, v6}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->updateSEFSpeedRegion(Ljava/lang/String;J)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v4

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v6

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result v7

    invoke-virtual {v0, v4, v5, v6, v7}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->updateDefaultSpeedRegion(JLcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;I)V

    :cond_3
    :goto_1
    invoke-virtual {v0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->buildSpeedAppliedRegionTable()V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideo:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Video;->setSlowMotion(Z)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getSlowVideoInfo()Lcom/samsung/vekit/Common/Object/SlowVideoInfo;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Video;->setSlowVideoInfo(Lcom/samsung/vekit/Common/Object/SlowVideoInfo;)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v5

    invoke-virtual {v5}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->getValueIn()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Video;->setRecordingMode(I)V

    :cond_4
    new-instance v4, Lcom/samsung/vekit/Common/Object/PreviewInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getContentColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/samsung/vekit/Common/Object/PreviewInfo;-><init>(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    invoke-virtual {v4}, Lcom/samsung/vekit/Common/Object/PreviewInfo;->getExtensions()Lcom/samsung/vekit/Common/Object/Extensions;

    move-result-object v5

    sget-object v6, Lcom/samsung/vekit/Common/Type/ExtensionType;->ENABLE_UNLIMITED_CODEC_TYPE:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Type/ExtensionType;->getValue()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v5, v6, v7}, Lcom/samsung/vekit/Common/Object/Extensions;->setBoolean(Ljava/lang/String;Z)V

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v5, v4}, Lcom/samsung/vekit/Control/VEController;->setPreviewInfo(Lcom/samsung/vekit/Common/Object/PreviewInfo;)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    iget-object v5, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v5}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getFd()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Video;->setFd(Ljava/io/FileDescriptor;)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFilePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Video;->setFilePath(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFileLength()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/samsung/vekit/Content/Video;->setFileLength(J)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Video;->setWidth(I)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Video;->setHeight(I)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v4}, Lcom/samsung/vekit/Content/Video;->update()V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getContentColorType()Lcom/samsung/vekit/Common/Type/ContentColorType;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Video;->setColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Content/Video;->setFrameRate(I)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v1

    sget-object v4, Lcom/samsung/vekit/Common/Type/ItemType;->VIDEO:Lcom/samsung/vekit/Common/Type/ItemType;

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFilePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lcom/samsung/vekit/Manager/ItemManager;->create(Lcom/samsung/vekit/Common/Type/ItemType;Ljava/lang/String;)Lcom/samsung/vekit/Item/Item;

    move-result-object v1

    check-cast v1, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getId()I

    move-result v4

    iput v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    iget-object v4, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->video:Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v1, v4}, Lcom/samsung/vekit/Item/VideoItem;->setContent(Lcom/samsung/vekit/Content/Content;)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v4

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v4

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    const-wide/16 v4, 0x0

    invoke-virtual {v1, v4, v5}, Lcom/samsung/vekit/Item/VideoItem;->setPadding(J)V

    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getDurationMs()J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v6}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getEndTimeMs()J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isDv:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-virtual {v1, v7}, Lcom/samsung/vekit/Item/VideoItem;->setEnableFRC(Z)V

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result v6

    invoke-virtual {v1, v6}, Lcom/samsung/vekit/Item/VideoItem;->setTargetFps(I)V

    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSlowVideo:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    const/4 v8, 0x0

    if-nez v6, :cond_a

    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isFastVideo:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_5

    goto/16 :goto_3

    :cond_5
    iget-object v6, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mDVInfos:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    move v10, v7

    :goto_2
    if-ge v8, v9, :cond_9

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v8, v8, 0x1

    check-cast v11, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;

    new-instance v12, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getStartTimeMs()I

    move-result v13

    int-to-long v13, v13

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getEndTimeMs()I

    move-result v15

    move/from16 v19, v8

    int-to-long v7, v15

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getSpeedRate()F

    move-result v17

    const/16 v18, 0x1

    move-wide v15, v7

    invoke-direct/range {v12 .. v18}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    new-instance v7, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "DV region : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getStartTimeMs()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " ~ "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getEndTimeMs()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getSpeedRate()F

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v7, 0x1

    if-ne v10, v7, :cond_7

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getStartTimeMs()I

    move-result v8

    int-to-long v13, v8

    iget-object v8, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v8}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v15

    cmp-long v8, v13, v15

    if-ltz v8, :cond_6

    iget-object v8, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v8}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v15

    const-wide/16 v17, -0x1

    cmp-long v8, v15, v17

    if-nez v8, :cond_7

    :cond_6
    iget-object v8, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v8, v13, v14}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setStartTimeMs(J)V

    invoke-virtual {v1, v13, v14}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v15, "region mismatch. changed start time to "

    invoke-direct {v8, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    iget-object v8, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mDVInfos:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ne v10, v8, :cond_8

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getEndTimeMs()I

    move-result v8

    int-to-long v13, v8

    iget-object v8, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v8}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getEndTimeMs()J

    move-result-wide v15

    cmp-long v8, v13, v15

    if-lez v8, :cond_8

    iget-object v8, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v8, v13, v14}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setEndTimeMs(J)V

    invoke-virtual {v1, v13, v14}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v15, "region mismatch. changed end time to "

    invoke-direct {v8, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getEndTimeMs()I

    move-result v8

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getStartTimeMs()I

    move-result v13

    sub-int/2addr v8, v13

    int-to-float v8, v8

    invoke-virtual {v11}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getSpeedRate()F

    move-result v11

    div-float/2addr v8, v11

    float-to-long v13, v8

    add-long/2addr v4, v13

    invoke-virtual {v1, v12}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    add-int/lit8 v10, v10, 0x1

    move/from16 v8, v19

    goto/16 :goto_2

    :cond_9
    invoke-virtual {v1, v4, v5}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    goto :goto_4

    :cond_a
    :goto_3
    iget-object v2, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mDVInfos:Ljava/util/ArrayList;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getStartTimeMs()I

    move-result v4

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getEndTimeMs()I

    move-result v5

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Object/DynamicViewingInfo;->getSpeedRate()F

    move-result v2

    invoke-direct {v0, v1, v4, v5, v2}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->applySEFSlowRegion(Lcom/samsung/vekit/Item/VideoItem;IIF)V

    :cond_b
    :goto_4
    invoke-virtual {v1}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iput-object v1, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaItem:Lcom/samsung/vekit/Item/Item;

    iget-object v2, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v2}, Lcom/samsung/vekit/Layer/MediaLayer;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v2

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    iget-object v2, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v2}, Lcom/samsung/vekit/Layer/MediaLayer;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v2

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    iget-object v2, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v2}, Lcom/samsung/vekit/Layer/MediaLayer;->update()V

    iget-object v0, v0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaLayer:Lcom/samsung/vekit/Layer/MediaLayer;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Layer/MediaLayer;->attach(Lcom/samsung/vekit/Item/Item;)V

    return-void
.end method

.method public blacklist setOutputFile(Ljava/io/FileDescriptor;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const-string/jumbo v0, "setOutputFile"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_1

    if-eqz p1, :cond_0

    :try_start_0
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setOutPfd(Landroid/os/ParcelFileDescriptor;)V

    const-string/jumbo p0, "set output fd"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "failed to dup output fd: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "invalid fd"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setParameter(II)V
    .locals 12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setParameter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRecording:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {p1}, Lcom/samsung/vekit/Common/Type/MediaCaptureParameters;->getType(I)Lcom/samsung/vekit/Common/Type/MediaCaptureParameters;

    move-result-object p1

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    sget-object v2, Lcom/samsung/vekit/Control/MediaCaptureWrapper$2;->$SwitchMap$com$samsung$vekit$Common$Type$MediaCaptureParameters:[I

    invoke-virtual {p1}, Lcom/samsung/vekit/Common/Type/MediaCaptureParameters;->ordinal()I

    move-result p1

    aget p1, v2, p1

    const/4 v2, 0x2

    const/4 v3, -0x1

    const/4 v4, 0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sdrConversion:Ljava/lang/Boolean;

    return-void

    :pswitch_1
    iput p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->gifFrameRate:I

    return-void

    :pswitch_2
    iput p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->recordingMode:I

    const/16 p1, 0x63

    if-ne p2, p1, :cond_e

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isSuggestedEditsBoomerang:Ljava/lang/Boolean;

    return-void

    :pswitch_3
    if-ne p2, v2, :cond_1

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isDv:Ljava/lang/Boolean;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->preserveAudio:Ljava/lang/Boolean;

    return-void

    :cond_1
    const/4 p1, 0x3

    if-ne p2, p1, :cond_e

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    return-void

    :pswitch_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "loop count set to: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->loop:I

    return-void

    :pswitch_5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "decoding updated interval set to: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p2}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setCallbackIntervalMs(I)V

    :cond_2
    iget p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    if-eq p1, v3, :cond_e

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object p1

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {p1, p0}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz p0, :cond_e

    int-to-long p1, p2

    invoke-virtual {p0, p1, p2}, Lcom/samsung/vekit/Item/VideoItem;->setFrameCachingProgressUpdateInterval(J)V

    invoke-virtual {p0}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    return-void

    :pswitch_6
    iput p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputFormat:I

    return-void

    :pswitch_7
    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->getCurrentMediaPosition()J

    move-result-wide v4

    iget p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    int-to-float p2, p2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr p2, v2

    iput p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    div-float/2addr p1, p2

    long-to-float p2, v4

    mul-float/2addr p2, p1

    float-to-long p1, p2

    iget v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    if-eq v2, v3, :cond_4

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v2

    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->clearRegions()Lcom/samsung/vekit/Item/VideoItem;

    new-instance v3, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v4

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v6

    iget v8, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    iget-wide v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionStartTimeMs:J

    invoke-virtual {v2, v3, v4}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    iget-wide v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionEndTimeMs:J

    invoke-virtual {v2, v3, v4}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    iget-wide v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionEndTimeMs:J

    iget-wide v5, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionStartTimeMs:J

    sub-long/2addr v3, v5

    long-to-float v3, v3

    iget v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    div-float/2addr v3, v4

    float-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    invoke-virtual {v2}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRebound:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v0

    iget v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    invoke-virtual {v0, v2}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->clearRegions()Lcom/samsung/vekit/Item/VideoItem;

    new-instance v2, Lcom/samsung/vekit/Common/Object/Region;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v5

    iget v7, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v0, v2}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    iget-wide v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionStartTimeMs:J

    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    iget-wide v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionEndTimeMs:J

    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    iget-wide v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionEndTimeMs:J

    iget-wide v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionStartTimeMs:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    div-float/2addr v2, v3

    float-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    :cond_3
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->pause()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    sget-object v2, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {v0, p1, p2, v2}, Lcom/samsung/vekit/Control/VEController;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)Lcom/samsung/vekit/Control/VEController;

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->show()V

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->play()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "speed set to "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    const-string/jumbo p0, "no video item yet"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :pswitch_8
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->preserveAudio:Ljava/lang/Boolean;

    const-string/jumbo p0, "enable audio"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :pswitch_9
    shr-int/lit8 p1, p2, 0x1

    shl-int/2addr p1, v4

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "output Height set to: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :pswitch_a
    shr-int/lit8 p1, p2, 0x1

    shl-int/2addr p1, v4

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "output width set to: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :pswitch_b
    iget p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->direction:I

    if-ne p1, p2, :cond_5

    const-string/jumbo p0, "no need to change direction"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_5
    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->getCurrentMediaPosition()J

    move-result-wide v8

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->pause()V

    iget p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    if-eq p1, v3, :cond_c

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object p1

    iget v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {p1, v0}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/vekit/Item/VideoItem;

    if-nez p1, :cond_6

    const-string/jumbo p0, "failed to get videoItem"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_6
    iget v6, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->direction:I

    invoke-virtual {p1}, Lcom/samsung/vekit/Item/VideoItem;->getDuration()J

    move-result-wide v10

    move-object v5, p0

    move v7, p2

    invoke-direct/range {v5 .. v11}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->adjustSeekTime(IIJJ)J

    move-result-wide v8

    if-nez v7, :cond_8

    iget-object p0, v5, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRebound:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-virtual {v5}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->detachBackwardVideoItem()V

    :cond_7
    sget-object p0, Lcom/samsung/vekit/Common/Type/PlaybackType;->FORWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    invoke-virtual {p1, p0}, Lcom/samsung/vekit/Item/VideoItem;->setPlaybackType(Lcom/samsung/vekit/Common/Type/PlaybackType;)V

    goto :goto_0

    :cond_8
    if-ne v7, v4, :cond_a

    iget-object p0, v5, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRebound:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-virtual {v5}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->detachBackwardVideoItem()V

    :cond_9
    sget-object p0, Lcom/samsung/vekit/Common/Type/PlaybackType;->BACKWARD:Lcom/samsung/vekit/Common/Type/PlaybackType;

    invoke-virtual {p1, p0}, Lcom/samsung/vekit/Item/VideoItem;->setPlaybackType(Lcom/samsung/vekit/Common/Type/PlaybackType;)V

    goto :goto_0

    :cond_a
    if-ne v7, v2, :cond_b

    invoke-virtual {v5}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->generateReboundContent()V

    :cond_b
    :goto_0
    invoke-virtual {p1}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object p0, v5, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    sget-object p1, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {p0, v8, v9, p1}, Lcom/samsung/vekit/Control/VEController;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)Lcom/samsung/vekit/Control/VEController;

    iget-object p0, v5, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->show()V

    iget-object p0, v5, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->play()V

    goto :goto_1

    :cond_c
    const-string/jumbo p0, "setParameter: no media item"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_d
    move-object v5, p0

    move v7, p2

    :goto_1
    iput v7, v5, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->direction:I

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo p1, "direction set to"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public blacklist setParams()V
    .locals 10

    const-string/jumbo v0, "setparams"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getFilePath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getFilePath()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getHttpServiceBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/lang/String;Landroid/os/IBinder;)V

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getFd()Ljava/io/FileDescriptor;

    move-result-object v5

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getFdOffset()J

    move-result-wide v6

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getFdLength()J

    move-result-wide v8

    invoke-direct/range {v4 .. v9}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;-><init>(Ljava/io/FileDescriptor;JJ)V

    move-object v0, v4

    :goto_0
    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->execute()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Retriever/MediaInfoRetriever;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getHttpServiceBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->setHttpServiceBinder(Landroid/os/IBinder;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {p0, v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setVideoParams(Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;)V

    return-void

    :cond_1
    const-string/jumbo p0, "Failed to retrieve video information"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setPlayerInfoListener(Lcom/samsung/vekit/Listener/PlayerInfoListener;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEController;->setPlayerInfoListener(Lcom/samsung/vekit/Listener/PlayerInfoListener;)V

    return-void
.end method

.method public blacklist setPlayerStatusListener(Lcom/samsung/vekit/Listener/PlayerStatusListener;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Control/VEController;->setPlayerStatusListener(Lcom/samsung/vekit/Listener/PlayerStatusListener;)V

    return-void
.end method

.method public blacklist setStartEndTime(II)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setstartendtime: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    if-eqz v0, :cond_0

    int-to-long v2, p1

    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setStartTimeMs(J)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    int-to-long v2, p2

    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->setEndTimeMs(J)V

    :cond_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v0

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v0, p0}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz p0, :cond_1

    int-to-long v2, p1

    invoke-virtual {p0, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    int-to-long v2, p2

    invoke-virtual {p0, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    sub-int/2addr p2, p1

    int-to-long v2, p2

    invoke-virtual {p0, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "videoItem duration set to"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    :cond_1
    return-void
.end method

.method public blacklist setStartEndTimeForTrimming(II)V
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setStartEndTimeForTrimming: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ltz p1, :cond_3

    if-ltz p2, :cond_3

    int-to-long v2, p1

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getStartTimeMs()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-ltz v0, :cond_3

    int-to-long v4, p2

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getEndTimeMs()J

    move-result-wide v6

    cmp-long v0, v4, v6

    if-gtz v0, :cond_3

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v6

    iget v7, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v6, v7}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/vekit/Item/VideoItem;

    if-nez v6, :cond_0

    const-string/jumbo v0, "setStartEndTimeForTrimming is called but, videoItem is null. return"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimStartTimeMs:I

    iput p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimEndTimeMs:I

    return-void

    :cond_0
    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->pause()V

    :cond_1
    iget-wide p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->adjustedStartTimeMs:J

    sub-long/2addr v2, p1

    sub-long/2addr v4, p1

    invoke-virtual {v6, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    invoke-virtual {v6, v4, v5}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    sub-long p1, v4, v2

    long-to-float p1, p1

    iget p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    div-float p2, p1, p2

    float-to-long v7, p2

    invoke-virtual {v6, v7, v8}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    invoke-virtual {v6}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRebound:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_2

    iget p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    if-ltz p2, :cond_2

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object p2

    iget v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    invoke-virtual {p2, v0}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {p2, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    invoke-virtual {p2, v4, v5}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    iget v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    div-float/2addr p1, v0

    float-to-long v0, p1

    invoke-virtual {p2, v0, v1}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    invoke-virtual {p2}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    :cond_2
    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    const-wide/16 v0, 0x0

    sget-object p2, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {p1, v0, v1, p2}, Lcom/samsung/vekit/Control/VEController;->seekTo(JLcom/samsung/vekit/Common/Type/SeekType;)Lcom/samsung/vekit/Control/VEController;

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p1}, Lcom/samsung/vekit/Control/VEController;->show()V

    iput-wide v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionStartTimeMs:J

    iput-wide v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->regionEndTimeMs:J

    const/4 p1, -0x1

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimStartTimeMs:I

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimEndTimeMs:I

    return-void

    :cond_3
    const-string/jumbo p0, "invalid time value for trimming"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "invalid argument for setStartEndTimeForTrimming"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist show()V
    .locals 2

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "show"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isGifSharing:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->setCachedMediaSource()V

    :cond_0
    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->show()V

    return-void
.end method

.method public blacklist startCapture()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const-string/jumbo v0, "startcapture"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRecording:Ljava/lang/Boolean;

    invoke-direct {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->needPreview()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v2, -0x1

    const-string/jumbo v3, "saveMP4: videoItem, context, or controller is not initialized."

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v6

    iget v7, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v6, v7}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz v6, :cond_9

    if-eqz v0, :cond_9

    iget-object v7, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    if-nez v7, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {v7}, Lcom/samsung/vekit/Control/VEController;->isPlaying()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v3}, Lcom/samsung/vekit/Control/VEController;->pause()V

    :cond_1
    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    if-eqz v3, :cond_2

    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    if-nez v3, :cond_3

    :cond_2
    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getWidth()I

    move-result v7

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getHeight()I

    move-result v3

    invoke-virtual {p0, v7, v3}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->updateToDefaultResolution(II)V

    :cond_3
    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    iget v7, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    invoke-virtual {v3, v7}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setWidth(I)V

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    iget v7, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    invoke-virtual {v3, v7}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setHeight(I)V

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    iget-object v7, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v7}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getOutPfd()Ljava/io/FileDescriptor;

    move-result-object v7

    invoke-virtual {v3, v7}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setFd(Ljava/io/FileDescriptor;)V

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    iget v7, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->gifFrameRate:I

    int-to-float v7, v7

    iget v8, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->playbackSpeed:F

    mul-float/2addr v7, v8

    float-to-int v7, v7

    invoke-virtual {v3, v7}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setFrameRate(I)V

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    sget-object v7, Lcom/samsung/vekit/Common/Type/VideoCodecType;->AGIF:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    invoke-virtual {v3, v7}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setVideoCodecType(Lcom/samsung/vekit/Common/Type/VideoCodecType;)V

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v3, v4}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setPreserveAudio(Z)V

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isDv:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v3}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    const-string/jumbo v7, "H.265"

    invoke-virtual {v3}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getCodecVideo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Lcom/samsung/vekit/Common/Type/VideoCodecType;->HEVC:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    goto :goto_0

    :cond_4
    sget-object v3, Lcom/samsung/vekit/Common/Type/VideoCodecType;->AVC:Lcom/samsung/vekit/Common/Type/VideoCodecType;

    :goto_0
    invoke-virtual {v4, v3}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setVideoCodecType(Lcom/samsung/vekit/Common/Type/VideoCodecType;)V

    :cond_5
    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sdrConversion:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    sget-object v4, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    invoke-virtual {v3, v4}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setContentColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    :cond_6
    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->recordingMode:I

    if-eq v3, v2, :cond_7

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v2}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v2

    iget v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->recordingMode:I

    invoke-direct {p0, v2, v4}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getTargetRecordingMode(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;I)I

    move-result v2

    invoke-virtual {v3, v2}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setRecordingMode(I)V

    :cond_7
    invoke-virtual {v6}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v2

    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v6}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v2

    iget v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    invoke-virtual {v6}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    const/4 v3, 0x0

    sget-object v4, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    invoke-virtual {v2, v3, v4}, Lcom/samsung/vekit/Control/VEController;->setSurface(Landroid/view/Surface;Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    iget-object v3, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Control/VEController;->setExportInfo(Lcom/samsung/vekit/Common/Object/ExportInfo;)V

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    new-instance v3, Lcom/samsung/vekit/Common/Object/Vector4;

    iget v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v7, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v3, v5, v5, v4, v7}, Lcom/samsung/vekit/Common/Object/Vector4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Control/VEController;->setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V

    iget-object v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    sget-object v3, Lcom/samsung/vekit/Common/Type/ViewMode;->EXPORT:Lcom/samsung/vekit/Common/Type/ViewMode;

    invoke-virtual {v2, v3}, Lcom/samsung/vekit/Control/VEController;->setViewMode(Lcom/samsung/vekit/Common/Type/ViewMode;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "video item info: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "/ "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/samsung/vekit/Item/VideoItem;->getPlaybackType()Lcom/samsung/vekit/Common/Type/PlaybackType;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->direction:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_8

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v0

    iget v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->backwardVideoItemId:I

    invoke-virtual {v0, v2}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/vekit/Item/VideoItem;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v2

    iget v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Lcom/samsung/vekit/Panel/Panel;->setWidth(F)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v2

    iget v4, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Lcom/samsung/vekit/Panel/Panel;->setHeight(F)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->update()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "backward video item info: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getStartContentTime()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getEndContentTime()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getPlaybackType()Lcom/samsung/vekit/Common/Type/PlaybackType;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->play()V

    return-void

    :cond_9
    :goto_1
    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_a
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->mediaItem:Lcom/samsung/vekit/Item/Item;

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getCodecAudio()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_b

    const-string/jumbo v0, "no audio track. disable audio"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->preserveAudio:Ljava/lang/Boolean;

    goto :goto_2

    :cond_b
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "audio codec tye : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getCodecAudio()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    invoke-direct {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->initializeExportController()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isBoomerang:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->setCachedMediaSource()V

    return-void

    :cond_c
    invoke-virtual {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->setMediaSource()V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->play()V

    return-void

    :cond_d
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->getContext()Lcom/samsung/vekit/Common/VEContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/VEContext;->getItemManager()Lcom/samsung/vekit/Manager/ItemManager;

    move-result-object v4

    iget v6, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->videoItemId:I

    invoke-virtual {v4, v6}, Lcom/samsung/vekit/Manager/ItemManager;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/vekit/Item/VideoItem;

    if-eqz v4, :cond_13

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    if-nez v0, :cond_e

    goto/16 :goto_3

    :cond_e
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    iget v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    if-nez v1, :cond_f

    invoke-virtual {v4}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Panel/Panel;->getWidth()F

    move-result v1

    float-to-int v1, v1

    :cond_f
    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setWidth(I)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    iget v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    if-nez v1, :cond_10

    invoke-virtual {v4}, Lcom/samsung/vekit/Item/VideoItem;->getPanel()Lcom/samsung/vekit/Panel/Panel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/vekit/Panel/Panel;->getHeight()F

    move-result v1

    float-to-int v1, v1

    :cond_10
    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setHeight(I)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v1}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getOutPfd()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setFd(Ljava/io/FileDescriptor;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sdrConversion:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    sget-object v1, Lcom/samsung/vekit/Common/Type/ContentColorType;->SDR:Lcom/samsung/vekit/Common/Type/ContentColorType;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setContentColorType(Lcom/samsung/vekit/Common/Type/ContentColorType;)V

    :cond_11
    iget v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->recordingMode:I

    if-eq v0, v2, :cond_12

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v0

    iget v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->recordingMode:I

    invoke-direct {p0, v0, v2}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getTargetRecordingMode(Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;I)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/samsung/vekit/Common/Object/ExportInfo;->setRecordingMode(I)V

    :cond_12
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    iget-object v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->outputInfo:Lcom/samsung/vekit/Common/Object/ExportInfo;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEController;->setExportInfo(Lcom/samsung/vekit/Common/Object/ExportInfo;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    sget-object v1, Lcom/samsung/vekit/Common/Type/ViewMode;->EXPORT:Lcom/samsung/vekit/Common/Type/ViewMode;

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEController;->setViewMode(Lcom/samsung/vekit/Common/Type/ViewMode;)V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    new-instance v1, Lcom/samsung/vekit/Common/Object/Vector4;

    const/16 v2, 0x438

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x780

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v5, v5, v2, v3}, Lcom/samsung/vekit/Common/Object/Vector4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/samsung/vekit/Control/VEController;->setViewport(Lcom/samsung/vekit/Common/Object/Vector4;)V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->play()V

    return-void

    :cond_13
    :goto_3
    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public blacklist startPlayback()V
    .locals 2

    const-string/jumbo v0, "startplayback"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->hasValidSurface()Z

    move-result v0

    if-nez v0, :cond_0

    const-string/jumbo v0, "invalid surface: pending playback"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingStartPlayback:Ljava/lang/Boolean;

    return-void

    :cond_0
    iget v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimStartTimeMs:I

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimEndTimeMs:I

    if-ltz v0, :cond_1

    const-string/jumbo v0, "call setStartEndTimeForTrimming for pending request"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimStartTimeMs:I

    iget v1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->pendingTrimEndTimeMs:I

    invoke-virtual {p0, v0, v1}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->setStartEndTimeForTrimming(II)V

    :cond_1
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->pause()V

    :cond_2
    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->play()V

    return-void
.end method

.method public blacklist stopCapture()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "stopCapture"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->isRecording:Ljava/lang/Boolean;

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->pauseExport()J

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->finalizeController()V

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->release()V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {p0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->release()V

    return-void
.end method

.method public blacklist stopPlayback()V
    .locals 2

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "stopPlayback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {v0}, Lcom/samsung/vekit/Control/VEController;->pause()V

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->stop()V

    return-void
.end method

.method public blacklist unLoadGraphics()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->unloadGraphics()V

    return-void
.end method

.method public blacklist unLoadMultimedia()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->controller:Lcom/samsung/vekit/Control/VEController;

    invoke-virtual {p0}, Lcom/samsung/vekit/Control/VEController;->unloadMultimedia()V

    return-void
.end method

.method public blacklist updateDefaultSpeedRegion(JLcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;I)V
    .locals 6

    const-string/jumbo v0, "MediaCaptureWrapper"

    const-string/jumbo v1, "updateDefaultSpeedRegion"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p3}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isFast()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 p4, 0x7

    goto :goto_0

    :cond_0
    invoke-virtual {p3, p4}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlowV2_120(I)Z

    move-result p4

    if-eqz p4, :cond_1

    const/4 p4, 0x3

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlow()Z

    move-result p4

    if-eqz p4, :cond_2

    const/4 p4, 0x4

    goto :goto_0

    :cond_2
    move p4, v1

    :goto_0
    iget-object v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sourceInfo:Lcom/samsung/vekit/Common/Object/SourceInfo;

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SourceInfo;->getVideoParams()Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getSlowVideoInfo()Lcom/samsung/vekit/Common/Object/SlowVideoInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/vekit/Common/Object/SlowVideoInfo;->getCaptureFramerate()I

    move-result v0

    const/16 v2, 0x78

    const/4 v3, 0x0

    if-ne v0, v2, :cond_3

    move v0, v1

    goto :goto_1

    :cond_3
    move v0, v3

    :goto_1
    new-instance v2, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    long-to-int p1, p1

    div-int/lit8 p2, p1, 0x5

    invoke-virtual {p3}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlowV2()Z

    move-result v4

    invoke-static {v1, v4, v0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getSpeedRate(IZZ)F

    move-result v4

    invoke-direct {v2, p0, v3, p2, v4}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;-><init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;IIF)V

    new-instance v3, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    mul-int/lit8 v4, p1, 0x4

    div-int/lit8 v4, v4, 0x5

    invoke-virtual {p3}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlowV2()Z

    move-result v5

    invoke-static {p4, v5, v0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getSpeedRate(IZZ)F

    move-result p4

    invoke-direct {v3, p0, p2, v4, p4}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;-><init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;IIF)V

    new-instance p2, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;

    invoke-virtual {p3}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlowV2()Z

    move-result p3

    invoke-static {v1, p3, v0}, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->getSpeedRate(IZZ)F

    move-result p3

    invoke-direct {p2, p0, v4, p1, p3}, Lcom/samsung/vekit/Control/MediaCaptureWrapper$SlowFastRegion;-><init>(Lcom/samsung/vekit/Control/MediaCaptureWrapper;IIF)V

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->sefRegionInfos:Ljava/util/ArrayList;

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method blacklist updateToDefaultResolution(II)V
    .locals 5

    const-string/jumbo v0, "updateToDefaultResolution"

    const-string/jumbo v1, "MediaCaptureWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p1, p2, :cond_0

    const/16 v0, 0x200

    move v2, v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x28e

    const/16 v2, 0x170

    move v4, v2

    move v2, v0

    move v0, v4

    :goto_0
    if-le p1, v2, :cond_6

    if-gt p2, v0, :cond_1

    goto :goto_1

    :cond_1
    if-ne p1, p2, :cond_2

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    goto :goto_2

    :cond_2
    const v3, 0x3fe38e39

    if-le p1, p2, :cond_4

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    cmpl-float p2, p1, v3

    if-ltz p2, :cond_3

    int-to-float p2, v0

    mul-float/2addr p2, p1

    float-to-int p1, p2

    shr-int/lit8 p1, p1, 0x1

    shl-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    goto :goto_2

    :cond_3
    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    int-to-float p2, v2

    div-float/2addr p2, p1

    float-to-int p1, p2

    shr-int/lit8 p1, p1, 0x1

    shl-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    goto :goto_2

    :cond_4
    int-to-float p2, p2

    int-to-float p1, p1

    div-float/2addr p2, p1

    cmpl-float p1, p2, v3

    if-ltz p1, :cond_5

    iput v0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    int-to-float p1, v0

    mul-float/2addr p1, p2

    float-to-int p1, p1

    shr-int/lit8 p1, p1, 0x1

    shl-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    goto :goto_2

    :cond_5
    int-to-float p1, v2

    div-float/2addr p1, p2

    float-to-int p1, p1

    shr-int/lit8 p1, p1, 0x1

    shl-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    iput v2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    goto :goto_2

    :cond_6
    :goto_1
    shr-int/lit8 p1, p1, 0x1

    shl-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    shr-int/lit8 p1, p2, 0x1

    shl-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "updateToDefaultResolution : dstWidth : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", dstHeight : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/samsung/vekit/Control/MediaCaptureWrapper;->dstHeight:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
