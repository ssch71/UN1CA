.class final Lcom/samsung/vekit/Control/VEMediaPlayer$CodecInfosHolder;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Control/VEMediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CodecInfosHolder"
.end annotation


# static fields
.field private static final blacklist REGULAR_CODEC_INFOS:[Landroid/media/MediaCodecInfo;


# direct methods
.method static constructor blacklist <clinit>()V
    .locals 2

    new-instance v0, Landroid/media/MediaCodecList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$CodecInfosHolder;->REGULAR_CODEC_INFOS:[Landroid/media/MediaCodecInfo;

    return-void
.end method

.method private constructor blacklist <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic blacklist access$100()[Landroid/media/MediaCodecInfo;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$CodecInfosHolder;->REGULAR_CODEC_INFOS:[Landroid/media/MediaCodecInfo;

    return-object v0
.end method
