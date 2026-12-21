.class public final Lcom/samsung/vekit/Common/Object/SuperSlowRegion;
.super Ljava/lang/Object;
.source "SuperSlowRegion.java"


# static fields
.field public static final blacklist CANCELED_REGION:I = 0x0

.field public static final blacklist NORMAL_REGION:I = 0x2

.field public static final blacklist TITLE_REGION:I = 0x1


# instance fields
.field private final blacklist endTimeMs:I

.field private final blacklist regionType:I

.field private final blacklist startTimeMs:I


# direct methods
.method public constructor blacklist <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;->regionType:I

    iput p2, p0, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;->startTimeMs:I

    iput p3, p0, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;->endTimeMs:I

    return-void
.end method


# virtual methods
.method public blacklist getEndTime()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;->endTimeMs:I

    return p0
.end method

.method public blacklist getRegionType()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;->regionType:I

    return p0
.end method

.method public blacklist getStartTime()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/SuperSlowRegion;->startTimeMs:I

    return p0
.end method
