.class public Lcom/samsung/vekit/Common/Object/BoomerangInfo;
.super Ljava/lang/Object;
.source "BoomerangInfo.java"


# instance fields
.field private blacklist endTimeMs:J

.field private blacklist loopCount:I

.field private blacklist speedRate:F

.field private blacklist startTimeMs:J


# direct methods
.method public constructor blacklist <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->startTimeMs:J

    iput-wide v0, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->endTimeMs:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->speedRate:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->loopCount:I

    return-void
.end method

.method public constructor blacklist <init>(JJFI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->startTimeMs:J

    iput-wide p3, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->endTimeMs:J

    iput p5, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->speedRate:F

    iput p6, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->loopCount:I

    return-void
.end method


# virtual methods
.method public blacklist getEndTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->endTimeMs:J

    return-wide v0
.end method

.method public blacklist getLoopCount()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->loopCount:I

    return p0
.end method

.method public blacklist getSpeedRate()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->speedRate:F

    return p0
.end method

.method public blacklist getStartTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->startTimeMs:J

    return-wide v0
.end method

.method public blacklist setEndTimeMs(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->endTimeMs:J

    return-void
.end method

.method public blacklist setLoopCount(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->loopCount:I

    return-void
.end method

.method public blacklist setSpeedRate(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->speedRate:F

    return-void
.end method

.method public blacklist setStartTimeMs(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/vekit/Common/Object/BoomerangInfo;->startTimeMs:J

    return-void
.end method
