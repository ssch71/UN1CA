.class public Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;
.super Lcom/samsung/vekit/Common/Object/TextShader;
.source "LinearGradientTextShader.java"


# instance fields
.field private blacklist tileMode:Lcom/samsung/vekit/Common/Type/TileMode;

.field private blacklist x0:F

.field private blacklist x1:F

.field private blacklist y0:F

.field private blacklist y1:F


# direct methods
.method public constructor blacklist <init>(FFFF[Landroid/graphics/Color;[FLcom/samsung/vekit/Common/Type/TileMode;Z)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->LINEAR_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    invoke-direct {p0, v0, p5, p6, p8}, Lcom/samsung/vekit/Common/Object/TextShader;-><init>(Lcom/samsung/vekit/Common/Type/TextShaderType;[Landroid/graphics/Color;[FZ)V

    iput p1, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->x0:F

    iput p2, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->y0:F

    iput p3, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->x1:F

    iput p4, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->y1:F

    iput-object p7, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->tileMode:Lcom/samsung/vekit/Common/Type/TileMode;

    return-void
.end method


# virtual methods
.method public blacklist getTileMode()Lcom/samsung/vekit/Common/Type/TileMode;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->tileMode:Lcom/samsung/vekit/Common/Type/TileMode;

    return-object p0
.end method

.method public blacklist getX0()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->x0:F

    return p0
.end method

.method public blacklist getX1()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->x1:F

    return p0
.end method

.method public blacklist getY0()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->y0:F

    return p0
.end method

.method public blacklist getY1()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->y1:F

    return p0
.end method

.method public blacklist setTileMode(Lcom/samsung/vekit/Common/Type/TileMode;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->tileMode:Lcom/samsung/vekit/Common/Type/TileMode;

    return-void
.end method

.method public blacklist setX0(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->x0:F

    return-void
.end method

.method public blacklist setX1(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->x1:F

    return-void
.end method

.method public blacklist setY0(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->y0:F

    return-void
.end method

.method public blacklist setY1(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/LinearGradientTextShader;->y1:F

    return-void
.end method
