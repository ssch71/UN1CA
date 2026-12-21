.class public Lcom/samsung/vekit/Common/Object/PVKeyFrame;
.super Ljava/lang/Object;
.source "PVKeyFrame.java"


# instance fields
.field blacklist duration:J

.field blacklist endFrameNum:I

.field blacklist endTime:J

.field blacklist focusedDepth:I

.field blacklist focusedRect:Lcom/samsung/vekit/Common/Object/PVRect;

.field blacklist id:I

.field blacklist mainObjectId:I

.field blacklist reserved:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field blacklist startFrameNum:I

.field blacklist startTime:J

.field blacklist type:Lcom/samsung/vekit/Common/Type/PVFocusType;


# direct methods
.method public constructor blacklist <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->startTime:J

    iput-wide v0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->endTime:J

    iput-wide v0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->duration:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->mainObjectId:I

    sget-object v1, Lcom/samsung/vekit/Common/Type/PVFocusType;->NONE:Lcom/samsung/vekit/Common/Type/PVFocusType;

    iput-object v1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->type:Lcom/samsung/vekit/Common/Type/PVFocusType;

    const/4 v1, 0x0

    iput v1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->id:I

    iput v1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->startFrameNum:I

    iput v1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->endFrameNum:I

    new-instance v1, Lcom/samsung/vekit/Common/Object/PVRect;

    invoke-direct {v1}, Lcom/samsung/vekit/Common/Object/PVRect;-><init>()V

    iput-object v1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->focusedRect:Lcom/samsung/vekit/Common/Object/PVRect;

    iput v0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->focusedDepth:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->reserved:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor blacklist <init>(JJJILcom/samsung/vekit/Common/Type/PVFocusType;IIILcom/samsung/vekit/Common/Object/PVRect;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJJI",
            "Lcom/samsung/vekit/Common/Type/PVFocusType;",
            "III",
            "Lcom/samsung/vekit/Common/Object/PVRect;",
            "I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->startTime:J

    iput-wide p3, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->endTime:J

    iput-wide p5, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->duration:J

    iput p7, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->mainObjectId:I

    iput-object p8, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->type:Lcom/samsung/vekit/Common/Type/PVFocusType;

    iput p9, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->id:I

    iput p10, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->startFrameNum:I

    iput p11, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->endFrameNum:I

    iput-object p12, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->focusedRect:Lcom/samsung/vekit/Common/Object/PVRect;

    iput p13, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->focusedDepth:I

    iput-object p14, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->reserved:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public blacklist getDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->duration:J

    return-wide v0
.end method

.method public blacklist getEndFrameNum()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->endFrameNum:I

    return p0
.end method

.method public blacklist getEndTime()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->endTime:J

    return-wide v0
.end method

.method public blacklist getFocusedDepth()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->focusedDepth:I

    return p0
.end method

.method public blacklist getFocusedRect()Lcom/samsung/vekit/Common/Object/PVRect;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->focusedRect:Lcom/samsung/vekit/Common/Object/PVRect;

    return-object p0
.end method

.method public blacklist getId()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->id:I

    return p0
.end method

.method public blacklist getMainObjectId()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->mainObjectId:I

    return p0
.end method

.method public blacklist getReserved()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->reserved:Ljava/util/ArrayList;

    return-object p0
.end method

.method public blacklist getStartFrameNum()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->startFrameNum:I

    return p0
.end method

.method public blacklist getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->startTime:J

    return-wide v0
.end method

.method public blacklist getType()Lcom/samsung/vekit/Common/Type/PVFocusType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->type:Lcom/samsung/vekit/Common/Type/PVFocusType;

    return-object p0
.end method

.method public blacklist setDuration(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->duration:J

    return-void
.end method

.method public blacklist setEndFrameNum(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->endFrameNum:I

    return-void
.end method

.method public blacklist setEndTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->endTime:J

    return-void
.end method

.method public blacklist setFocusedDepth(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->focusedDepth:I

    return-void
.end method

.method public blacklist setFocusedRect(Lcom/samsung/vekit/Common/Object/PVRect;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->focusedRect:Lcom/samsung/vekit/Common/Object/PVRect;

    return-void
.end method

.method public blacklist setId(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->id:I

    return-void
.end method

.method public blacklist setMainObjectId(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->mainObjectId:I

    return-void
.end method

.method public blacklist setReserved(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->reserved:Ljava/util/ArrayList;

    return-void
.end method

.method public blacklist setStartFrameNum(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->startFrameNum:I

    return-void
.end method

.method public blacklist setStartTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->startTime:J

    return-void
.end method

.method public blacklist setType(Lcom/samsung/vekit/Common/Type/PVFocusType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/PVKeyFrame;->type:Lcom/samsung/vekit/Common/Type/PVFocusType;

    return-void
.end method
