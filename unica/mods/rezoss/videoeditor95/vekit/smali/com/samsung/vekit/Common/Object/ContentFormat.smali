.class public Lcom/samsung/vekit/Common/Object/ContentFormat;
.super Ljava/lang/Object;
.source "ContentFormat.java"


# instance fields
.field private final blacklist height:I

.field private final blacklist orientation:I

.field private final blacklist targetHeight:I

.field private final blacklist targetWidth:I

.field private final blacklist type:Lcom/samsung/vekit/Common/Type/ContentType;

.field private final blacklist width:I


# direct methods
.method public constructor blacklist <init>(Lcom/samsung/vekit/Common/Type/ContentType;IIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->type:Lcom/samsung/vekit/Common/Type/ContentType;

    iput p2, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->width:I

    iput p3, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->height:I

    iput p4, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->orientation:I

    iput p5, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->targetWidth:I

    iput p6, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->targetHeight:I

    return-void
.end method


# virtual methods
.method public blacklist getHeight()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->height:I

    return p0
.end method

.method public blacklist getOrientation()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->orientation:I

    return p0
.end method

.method public blacklist getTargetHeight()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->targetHeight:I

    return p0
.end method

.method public blacklist getTargetWidth()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->targetWidth:I

    return p0
.end method

.method public blacklist getType()Lcom/samsung/vekit/Common/Type/ContentType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->type:Lcom/samsung/vekit/Common/Type/ContentType;

    return-object p0
.end method

.method public blacklist getWidth()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/ContentFormat;->width:I

    return p0
.end method
