.class public final Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Control/VEMediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DynamicViewingConfiguration"
.end annotation


# instance fields
.field private final blacklist endTimeMs:I

.field private final blacklist speedRate:F

.field private final blacklist startTimeMs:I


# direct methods
.method public constructor blacklist <init>(IIF)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p1, :cond_0

    if-ltz p2, :cond_0

    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-lez v0, :cond_0

    iput p1, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->startTimeMs:I

    iput p2, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->endTimeMs:I

    iput p3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->speedRate:F

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "Invalid dynamic viewing configuration"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public blacklist getEndTime()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->endTimeMs:I

    return p0
.end method

.method public blacklist getSpeedRate()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->speedRate:F

    return p0
.end method

.method public blacklist getStartTime()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$DynamicViewingConfiguration;->startTimeMs:I

    return p0
.end method
