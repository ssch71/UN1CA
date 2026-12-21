.class final Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Control/VEMediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SpeedRegion"
.end annotation


# instance fields
.field private final blacklist audioEndTimeMs:I


# direct methods
.method private constructor blacklist <init>(IIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p4, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;->audioEndTimeMs:I

    return-void
.end method

.method synthetic constructor blacklist <init>(IIIILcom/samsung/vekit/Control/VEMediaPlayer$1;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;-><init>(IIII)V

    return-void
.end method

.method static synthetic blacklist access$900(Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$SpeedRegion;->audioEndTimeMs:I

    return p0
.end method
