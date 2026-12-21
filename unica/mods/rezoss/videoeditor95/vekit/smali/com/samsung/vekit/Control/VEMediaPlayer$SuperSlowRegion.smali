.class public final Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Control/VEMediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SuperSlowRegion"
.end annotation


# static fields
.field public static final blacklist CANCELED_REGION:I = 0x0

.field public static final blacklist NORMAL_REGION:I = 0x2

.field public static final blacklist TITLE_REGION:I = 0x1


# instance fields
.field private final blacklist endTimeMs:I

.field private final blacklist regionType:I

.field private final blacklist startTimeMs:I


# direct methods
.method private constructor blacklist <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;->regionType:I

    iput p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;->startTimeMs:I

    iput p3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;->endTimeMs:I

    return-void
.end method

.method synthetic constructor blacklist <init>(IIILcom/samsung/vekit/Control/VEMediaPlayer$1;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;-><init>(III)V

    return-void
.end method


# virtual methods
.method public blacklist getEndTime()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;->endTimeMs:I

    return p0
.end method

.method public blacklist getRegionType()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;->regionType:I

    return p0
.end method

.method public blacklist getStartTime()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$SuperSlowRegion;->startTimeMs:I

    return p0
.end method
