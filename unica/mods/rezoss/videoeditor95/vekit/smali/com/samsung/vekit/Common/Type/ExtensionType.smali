.class public final enum Lcom/samsung/vekit/Common/Type/ExtensionType;
.super Ljava/lang/Enum;
.source "ExtensionType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/ExtensionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist ADAPTIVE_SEEK_THRESHOLD_MS:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist AUDIO_ERASER_ENABLED:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist ENABLE_HDR_TO_SDR:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist ENABLE_UNLIMITED_CODEC_TYPE:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist EXCLUDE_AUDIO_TRACK:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist LEFT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist NON_REALTIME:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist PLAYBACK_PITCH:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist PLAYBACK_SPEED:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist PLAYER_PREVIEW:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist RIGHT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist TIMED_TEXT_TRACK_TIME_SYNC:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist USE_ORIGINAL_TIMESTAMP:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist USE_SKIP_SILENCE_VAD:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist USE_SW_AUDIO_DECODER:Lcom/samsung/vekit/Common/Type/ExtensionType;

.field public static final enum blacklist USE_SW_VIDEO_DECODER:Lcom/samsung/vekit/Common/Type/ExtensionType;


# instance fields
.field private final blacklist value:Ljava/lang/String;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/ExtensionType;
    .locals 17

    sget-object v1, Lcom/samsung/vekit/Common/Type/ExtensionType;->ADAPTIVE_SEEK_THRESHOLD_MS:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_SW_AUDIO_DECODER:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_SKIP_SILENCE_VAD:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v4, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_SW_VIDEO_DECODER:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v5, Lcom/samsung/vekit/Common/Type/ExtensionType;->EXCLUDE_AUDIO_TRACK:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v6, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_ORIGINAL_TIMESTAMP:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v7, Lcom/samsung/vekit/Common/Type/ExtensionType;->ENABLE_HDR_TO_SDR:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v8, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYER_PREVIEW:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v9, Lcom/samsung/vekit/Common/Type/ExtensionType;->AUDIO_ERASER_ENABLED:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v10, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYBACK_SPEED:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v11, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYBACK_PITCH:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v12, Lcom/samsung/vekit/Common/Type/ExtensionType;->LEFT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v13, Lcom/samsung/vekit/Common/Type/ExtensionType;->RIGHT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v14, Lcom/samsung/vekit/Common/Type/ExtensionType;->ENABLE_UNLIMITED_CODEC_TYPE:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v15, Lcom/samsung/vekit/Common/Type/ExtensionType;->TIMED_TEXT_TRACK_TIME_SYNC:Lcom/samsung/vekit/Common/Type/ExtensionType;

    sget-object v16, Lcom/samsung/vekit/Common/Type/ExtensionType;->NON_REALTIME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    filled-new-array/range {v1 .. v16}, [Lcom/samsung/vekit/Common/Type/ExtensionType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 4

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/4 v1, 0x0

    const-string/jumbo v2, "adaptiveSeekThresholdMs"

    const-string v3, "ADAPTIVE_SEEK_THRESHOLD_MS"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->ADAPTIVE_SEEK_THRESHOLD_MS:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/4 v1, 0x1

    const-string/jumbo v2, "useSwAudioDecoder"

    const-string/jumbo v3, "USE_SW_AUDIO_DECODER"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_SW_AUDIO_DECODER:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/4 v1, 0x2

    const-string/jumbo v2, "useSkipSilenceVad"

    const-string/jumbo v3, "USE_SKIP_SILENCE_VAD"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_SKIP_SILENCE_VAD:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/4 v1, 0x3

    const-string/jumbo v2, "useSwVideoDecoder"

    const-string/jumbo v3, "USE_SW_VIDEO_DECODER"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_SW_VIDEO_DECODER:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/4 v1, 0x4

    const-string/jumbo v2, "excludeAudioTrack"

    const-string/jumbo v3, "EXCLUDE_AUDIO_TRACK"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->EXCLUDE_AUDIO_TRACK:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/4 v1, 0x5

    const-string/jumbo v2, "useOriginalTimestamp"

    const-string/jumbo v3, "USE_ORIGINAL_TIMESTAMP"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->USE_ORIGINAL_TIMESTAMP:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/4 v1, 0x6

    const-string/jumbo v2, "enableHdrToSdr"

    const-string/jumbo v3, "ENABLE_HDR_TO_SDR"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->ENABLE_HDR_TO_SDR:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/4 v1, 0x7

    const-string/jumbo v2, "playerPreview"

    const-string/jumbo v3, "PLAYER_PREVIEW"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYER_PREVIEW:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/16 v1, 0x8

    const-string/jumbo v2, "audioEraserEnabled"

    const-string v3, "AUDIO_ERASER_ENABLED"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->AUDIO_ERASER_ENABLED:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/16 v1, 0x9

    const-string/jumbo v2, "playbackSpeed"

    const-string/jumbo v3, "PLAYBACK_SPEED"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYBACK_SPEED:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/16 v1, 0xa

    const-string/jumbo v2, "playbackPitch"

    const-string/jumbo v3, "PLAYBACK_PITCH"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->PLAYBACK_PITCH:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/16 v1, 0xb

    const-string/jumbo v2, "leftVolume"

    const-string/jumbo v3, "LEFT_VOLUME"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->LEFT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/16 v1, 0xc

    const-string/jumbo v2, "rightVolume"

    const-string/jumbo v3, "RIGHT_VOLUME"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->RIGHT_VOLUME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/16 v1, 0xd

    const-string/jumbo v2, "enableUnlimitedCodecType"

    const-string/jumbo v3, "ENABLE_UNLIMITED_CODEC_TYPE"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->ENABLE_UNLIMITED_CODEC_TYPE:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/16 v1, 0xe

    const-string/jumbo v2, "timedTextTrackTimeSync"

    const-string/jumbo v3, "TIMED_TEXT_TRACK_TIME_SYNC"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->TIMED_TEXT_TRACK_TIME_SYNC:Lcom/samsung/vekit/Common/Type/ExtensionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    const/16 v1, 0xf

    const-string/jumbo v2, "nonRealTime"

    const-string/jumbo v3, "NON_REALTIME"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Common/Type/ExtensionType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->NON_REALTIME:Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/ExtensionType;->$values()[Lcom/samsung/vekit/Common/Type/ExtensionType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->$VALUES:[Lcom/samsung/vekit/Common/Type/ExtensionType;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/samsung/vekit/Common/Type/ExtensionType;->value:Ljava/lang/String;

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/ExtensionType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/ExtensionType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/ExtensionType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/ExtensionType;->$VALUES:[Lcom/samsung/vekit/Common/Type/ExtensionType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/ExtensionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/ExtensionType;

    return-object v0
.end method


# virtual methods
.method public blacklist getValue()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Type/ExtensionType;->value:Ljava/lang/String;

    return-object p0
.end method
