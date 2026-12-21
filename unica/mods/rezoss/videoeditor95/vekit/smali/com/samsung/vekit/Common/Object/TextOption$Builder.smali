.class public Lcom/samsung/vekit/Common/Object/TextOption$Builder;
.super Ljava/lang/Object;
.source "TextOption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Common/Object/TextOption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private blacklist backgroundColor:Landroid/graphics/Color;

.field private blacklist cornerRadius:F

.field private blacklist enableBoldText:Z

.field private blacklist enableItalicText:Z

.field private blacklist enablePerLineBackground:Z

.field private blacklist enableUnderlineText:Z

.field private blacklist fontPath:Ljava/lang/String;

.field private blacklist fontWeight:I

.field private blacklist fontWidth:F

.field private blacklist glowColor:Landroid/graphics/Color;

.field private blacklist glowRadius:F

.field private blacklist letterSpacing:F

.field private blacklist lineSpacingExtra:F

.field private blacklist lineSpacingMultiplier:F

.field private blacklist maxWidth:F

.field private blacklist paddingBottom:F

.field private blacklist paddingLeft:F

.field private blacklist paddingRight:F

.field private blacklist paddingTop:F

.field private blacklist shader:Lcom/samsung/vekit/Common/Object/TextShader;

.field private blacklist shadowColor:Landroid/graphics/Color;

.field private blacklist shadowDx:F

.field private blacklist shadowDy:F

.field private blacklist shadowRadius:F

.field private blacklist strokeColor:Landroid/graphics/Color;

.field private blacklist strokeWidth:F

.field private blacklist textAlignmentType:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

.field private blacklist textColor:Landroid/graphics/Color;

.field private blacklist textLocale:Ljava/lang/String;

.field private blacklist textSize:F


# direct methods
.method public constructor blacklist <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    invoke-static {v0}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textColor:Landroid/graphics/Color;

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textSize:F

    const-string v1, ""

    iput-object v1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->fontPath:Ljava/lang/String;

    const/4 v2, 0x0

    iput v2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->fontWeight:I

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->fontWidth:F

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingLeft:F

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingRight:F

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingTop:F

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingBottom:F

    const/high16 v3, -0x1000000

    invoke-static {v3}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->backgroundColor:Landroid/graphics/Color;

    iput-boolean v2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enablePerLineBackground:Z

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->cornerRadius:F

    invoke-static {v2}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->strokeColor:Landroid/graphics/Color;

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->strokeWidth:F

    invoke-static {v2}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->glowColor:Landroid/graphics/Color;

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->glowRadius:F

    invoke-static {v2}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowColor:Landroid/graphics/Color;

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowRadius:F

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowDx:F

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowDy:F

    iput-boolean v2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enableUnderlineText:Z

    iput-boolean v2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enableBoldText:Z

    iput-boolean v2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enableItalicText:Z

    sget-object v2, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->CENTER:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    iput-object v2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textAlignmentType:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->letterSpacing:F

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->lineSpacingExtra:F

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->lineSpacingMultiplier:F

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->maxWidth:F

    iput-object v1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textLocale:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shader:Lcom/samsung/vekit/Common/Object/TextShader;

    return-void
.end method

.method static synthetic blacklist access$000(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textColor:Landroid/graphics/Color;

    return-object p0
.end method

.method static synthetic blacklist access$100(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textSize:F

    return p0
.end method

.method static synthetic blacklist access$1000(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enablePerLineBackground:Z

    return p0
.end method

.method static synthetic blacklist access$1100(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->cornerRadius:F

    return p0
.end method

.method static synthetic blacklist access$1200(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->strokeColor:Landroid/graphics/Color;

    return-object p0
.end method

.method static synthetic blacklist access$1300(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->strokeWidth:F

    return p0
.end method

.method static synthetic blacklist access$1400(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->glowColor:Landroid/graphics/Color;

    return-object p0
.end method

.method static synthetic blacklist access$1500(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->glowRadius:F

    return p0
.end method

.method static synthetic blacklist access$1600(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowColor:Landroid/graphics/Color;

    return-object p0
.end method

.method static synthetic blacklist access$1700(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowRadius:F

    return p0
.end method

.method static synthetic blacklist access$1800(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowDx:F

    return p0
.end method

.method static synthetic blacklist access$1900(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowDy:F

    return p0
.end method

.method static synthetic blacklist access$200(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->fontPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic blacklist access$2000(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enableUnderlineText:Z

    return p0
.end method

.method static synthetic blacklist access$2100(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enableBoldText:Z

    return p0
.end method

.method static synthetic blacklist access$2200(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enableItalicText:Z

    return p0
.end method

.method static synthetic blacklist access$2300(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Lcom/samsung/vekit/Common/Type/TextAlignmentType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textAlignmentType:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    return-object p0
.end method

.method static synthetic blacklist access$2400(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->letterSpacing:F

    return p0
.end method

.method static synthetic blacklist access$2500(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->lineSpacingExtra:F

    return p0
.end method

.method static synthetic blacklist access$2600(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->lineSpacingMultiplier:F

    return p0
.end method

.method static synthetic blacklist access$2700(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->maxWidth:F

    return p0
.end method

.method static synthetic blacklist access$2800(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textLocale:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic blacklist access$2900(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Lcom/samsung/vekit/Common/Object/TextShader;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shader:Lcom/samsung/vekit/Common/Object/TextShader;

    return-object p0
.end method

.method static synthetic blacklist access$300(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->fontWeight:I

    return p0
.end method

.method static synthetic blacklist access$400(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->fontWidth:F

    return p0
.end method

.method static synthetic blacklist access$500(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingLeft:F

    return p0
.end method

.method static synthetic blacklist access$600(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingRight:F

    return p0
.end method

.method static synthetic blacklist access$700(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingTop:F

    return p0
.end method

.method static synthetic blacklist access$800(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingBottom:F

    return p0
.end method

.method static synthetic blacklist access$900(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->backgroundColor:Landroid/graphics/Color;

    return-object p0
.end method


# virtual methods
.method public blacklist build()Lcom/samsung/vekit/Common/Object/TextOption;
    .locals 2

    new-instance v0, Lcom/samsung/vekit/Common/Object/TextOption;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/vekit/Common/Object/TextOption;-><init>(Lcom/samsung/vekit/Common/Object/TextOption$Builder;Lcom/samsung/vekit/Common/Object/TextOption$1;)V

    return-object v0
.end method

.method public blacklist setAlignment(Lcom/samsung/vekit/Common/Type/TextAlignmentType;)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textAlignmentType:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    return-object p0
.end method

.method public blacklist setBackgroundColor(Landroid/graphics/Color;)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->backgroundColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist setCornerRadius(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->cornerRadius:F

    return-object p0
.end method

.method public blacklist setEnableBoldText(Z)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enableBoldText:Z

    return-object p0
.end method

.method public blacklist setEnableItalicText(Z)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enableItalicText:Z

    return-object p0
.end method

.method public blacklist setEnablePerLineBackground(Z)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enablePerLineBackground:Z

    return-object p0
.end method

.method public blacklist setEnableUnderlineText(Z)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->enableUnderlineText:Z

    return-object p0
.end method

.method public blacklist setFontPath(Ljava/lang/String;)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->fontPath:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setFontWeight(I)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->fontWeight:I

    return-object p0
.end method

.method public blacklist setFontWidth(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->fontWidth:F

    return-object p0
.end method

.method public blacklist setGlowColor(Landroid/graphics/Color;)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->glowColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist setGlowLayer(Landroid/graphics/Color;F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->glowColor:Landroid/graphics/Color;

    iput p2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->glowRadius:F

    return-object p0
.end method

.method public blacklist setGlowRadius(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->glowRadius:F

    return-object p0
.end method

.method public blacklist setLetterSpacing(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->letterSpacing:F

    return-object p0
.end method

.method public blacklist setLineSpacing(FF)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->lineSpacingExtra:F

    iput p2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->lineSpacingMultiplier:F

    return-object p0
.end method

.method public blacklist setMaxWidth(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->maxWidth:F

    return-object p0
.end method

.method public blacklist setPadding(FFFF)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingLeft:F

    iput p2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingTop:F

    iput p3, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingRight:F

    iput p4, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->paddingBottom:F

    return-object p0
.end method

.method public blacklist setShader(Lcom/samsung/vekit/Common/Object/TextShader;)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shader:Lcom/samsung/vekit/Common/Object/TextShader;

    return-object p0
.end method

.method public blacklist setShadowColor(Landroid/graphics/Color;)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist setShadowDx(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowDx:F

    return-object p0
.end method

.method public blacklist setShadowDy(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowDy:F

    return-object p0
.end method

.method public blacklist setShadowLayer(Landroid/graphics/Color;FFF)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowColor:Landroid/graphics/Color;

    iput p2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowRadius:F

    iput p3, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowDx:F

    iput p4, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowDy:F

    return-object p0
.end method

.method public blacklist setShadowRadius(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->shadowRadius:F

    return-object p0
.end method

.method public blacklist setStrokeColor(Landroid/graphics/Color;)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->strokeColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist setStrokeLayer(Landroid/graphics/Color;F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->strokeColor:Landroid/graphics/Color;

    iput p2, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->strokeWidth:F

    return-object p0
.end method

.method public blacklist setStrokeWidth(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->strokeWidth:F

    return-object p0
.end method

.method public blacklist setTextColor(Landroid/graphics/Color;)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist setTextLocale(Ljava/lang/String;)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textLocale:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist setTextSize(F)Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->textSize:F

    return-object p0
.end method
