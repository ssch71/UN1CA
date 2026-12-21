.class public Lcom/samsung/vekit/Common/Object/SweepGradientTextShader;
.super Lcom/samsung/vekit/Common/Object/TextShader;
.source "SweepGradientTextShader.java"


# instance fields
.field private blacklist centerX:F

.field private blacklist centerY:F


# direct methods
.method public constructor blacklist <init>()V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->SWEEP_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    invoke-direct {p0, v0}, Lcom/samsung/vekit/Common/Object/TextShader;-><init>(Lcom/samsung/vekit/Common/Type/TextShaderType;)V

    return-void
.end method

.method public constructor blacklist <init>(FF[Landroid/graphics/Color;[FZ)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->SWEEP_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    invoke-direct {p0, v0, p3, p4, p5}, Lcom/samsung/vekit/Common/Object/TextShader;-><init>(Lcom/samsung/vekit/Common/Type/TextShaderType;[Landroid/graphics/Color;[FZ)V

    iput p1, p0, Lcom/samsung/vekit/Common/Object/SweepGradientTextShader;->centerX:F

    iput p2, p0, Lcom/samsung/vekit/Common/Object/SweepGradientTextShader;->centerY:F

    return-void
.end method


# virtual methods
.method public blacklist getCenterX()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/SweepGradientTextShader;->centerX:F

    return p0
.end method

.method public blacklist getCenterY()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/SweepGradientTextShader;->centerY:F

    return p0
.end method

.method public blacklist setCenterX(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/SweepGradientTextShader;->centerX:F

    return-void
.end method

.method public blacklist setCenterY(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/SweepGradientTextShader;->centerY:F

    return-void
.end method
