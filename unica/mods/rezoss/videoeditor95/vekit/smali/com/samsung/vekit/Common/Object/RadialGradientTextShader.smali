.class public Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;
.super Lcom/samsung/vekit/Common/Object/TextShader;
.source "RadialGradientTextShader.java"


# instance fields
.field private blacklist centerX:F

.field private blacklist centerY:F

.field private blacklist radius:F

.field private blacklist tileMode:Lcom/samsung/vekit/Common/Type/TileMode;


# direct methods
.method public constructor blacklist <init>()V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->RADIAL_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    invoke-direct {p0, v0}, Lcom/samsung/vekit/Common/Object/TextShader;-><init>(Lcom/samsung/vekit/Common/Type/TextShaderType;)V

    return-void
.end method

.method public constructor blacklist <init>(FFF[Landroid/graphics/Color;[FLcom/samsung/vekit/Common/Type/TileMode;Z)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->RADIAL_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    invoke-direct {p0, v0, p4, p5, p7}, Lcom/samsung/vekit/Common/Object/TextShader;-><init>(Lcom/samsung/vekit/Common/Type/TextShaderType;[Landroid/graphics/Color;[FZ)V

    iput p1, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->centerX:F

    iput p2, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->centerY:F

    iput p3, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->radius:F

    iput-object p6, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->tileMode:Lcom/samsung/vekit/Common/Type/TileMode;

    return-void
.end method


# virtual methods
.method public blacklist getCenterX()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->centerX:F

    return p0
.end method

.method public blacklist getCenterY()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->centerY:F

    return p0
.end method

.method public blacklist getRadius()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->radius:F

    return p0
.end method

.method public blacklist getTileMode()Lcom/samsung/vekit/Common/Type/TileMode;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->tileMode:Lcom/samsung/vekit/Common/Type/TileMode;

    return-object p0
.end method

.method public blacklist setCenterX(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->centerX:F

    return-void
.end method

.method public blacklist setCenterY(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->centerY:F

    return-void
.end method

.method public blacklist setRadius(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->radius:F

    return-void
.end method

.method public blacklist setTileMode(Lcom/samsung/vekit/Common/Type/TileMode;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/RadialGradientTextShader;->tileMode:Lcom/samsung/vekit/Common/Type/TileMode;

    return-void
.end method
