.class public abstract Lcom/samsung/vekit/Common/Object/TextShader;
.super Ljava/lang/Object;
.source "TextShader.java"


# instance fields
.field private blacklist colors:[Landroid/graphics/Color;

.field private blacklist isRatioMode:Z

.field private blacklist positions:[F

.field protected blacklist type:Lcom/samsung/vekit/Common/Type/TextShaderType;


# direct methods
.method protected constructor blacklist <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->NONE:Lcom/samsung/vekit/Common/Type/TextShaderType;

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextShader;->type:Lcom/samsung/vekit/Common/Type/TextShaderType;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/vekit/Common/Object/TextShader;->isRatioMode:Z

    return-void
.end method

.method protected constructor blacklist <init>(Lcom/samsung/vekit/Common/Type/TextShaderType;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextShader;->type:Lcom/samsung/vekit/Common/Type/TextShaderType;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextShader;->isRatioMode:Z

    return-void
.end method

.method protected constructor blacklist <init>(Lcom/samsung/vekit/Common/Type/TextShaderType;[Landroid/graphics/Color;[FZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextShader;->type:Lcom/samsung/vekit/Common/Type/TextShaderType;

    iput-boolean p4, p0, Lcom/samsung/vekit/Common/Object/TextShader;->isRatioMode:Z

    iput-object p2, p0, Lcom/samsung/vekit/Common/Object/TextShader;->colors:[Landroid/graphics/Color;

    iput-object p3, p0, Lcom/samsung/vekit/Common/Object/TextShader;->positions:[F

    return-void
.end method


# virtual methods
.method public blacklist getColors()[Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextShader;->colors:[Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist getPositions()[F
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextShader;->positions:[F

    return-object p0
.end method

.method public blacklist getType()Lcom/samsung/vekit/Common/Type/TextShaderType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextShader;->type:Lcom/samsung/vekit/Common/Type/TextShaderType;

    return-object p0
.end method

.method public blacklist isRatioMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Common/Object/TextShader;->isRatioMode:Z

    return p0
.end method

.method public blacklist setColors([Landroid/graphics/Color;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextShader;->colors:[Landroid/graphics/Color;

    return-void
.end method

.method public blacklist setPositions([F)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextShader;->positions:[F

    return-void
.end method

.method public blacklist setRatioMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextShader;->isRatioMode:Z

    return-void
.end method

.method public blacklist setType(Lcom/samsung/vekit/Common/Type/TextShaderType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextShader;->type:Lcom/samsung/vekit/Common/Type/TextShaderType;

    return-void
.end method
