.class final Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;
.super Ljava/lang/Object;
.source "SlowFastRegionBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SpeedRegion"
.end annotation


# instance fields
.field private final blacklist endTime:I

.field private final blacklist speedRate:F

.field private final blacklist startTime:I


# direct methods
.method private constructor blacklist <init>(IIF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->startTime:I

    iput p2, p0, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->endTime:I

    iput p3, p0, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->speedRate:F

    return-void
.end method

.method synthetic constructor blacklist <init>(IIFLcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$1;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;-><init>(IIF)V

    return-void
.end method

.method static synthetic blacklist access$000(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->startTime:I

    return p0
.end method

.method static synthetic blacklist access$100(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->endTime:I

    return p0
.end method

.method static synthetic blacklist access$200(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->speedRate:F

    return p0
.end method
