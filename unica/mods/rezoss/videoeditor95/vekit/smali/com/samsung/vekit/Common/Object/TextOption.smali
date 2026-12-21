.class public Lcom/samsung/vekit/Common/Object/TextOption;
.super Ljava/lang/Object;
.source "TextOption.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    }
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
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private constructor blacklist <init>(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$000(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textColor:Landroid/graphics/Color;

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$100(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textSize:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$200(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->fontPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$300(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)I

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->fontWeight:I

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$400(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->fontWidth:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$500(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingLeft:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$600(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingRight:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$700(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingTop:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$800(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingBottom:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$900(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->backgroundColor:Landroid/graphics/Color;

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1000(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enablePerLineBackground:Z

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1100(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->cornerRadius:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1200(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->strokeColor:Landroid/graphics/Color;

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1300(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->strokeWidth:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1400(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->glowColor:Landroid/graphics/Color;

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1500(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->glowRadius:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1600(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Landroid/graphics/Color;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowColor:Landroid/graphics/Color;

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1700(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowRadius:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1800(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowDx:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$1900(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowDy:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2000(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enableUnderlineText:Z

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2100(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enableBoldText:Z

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2200(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enableItalicText:Z

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2300(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textAlignmentType:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2400(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->letterSpacing:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2500(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->lineSpacingExtra:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2600(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->lineSpacingMultiplier:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2700(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)F

    move-result v0

    iput v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->maxWidth:F

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2800(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textLocale:Ljava/lang/String;

    invoke-static {p1}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;->access$2900(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)Lcom/samsung/vekit/Common/Object/TextShader;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shader:Lcom/samsung/vekit/Common/Object/TextShader;

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/samsung/vekit/Common/Object/TextOption$Builder;Lcom/samsung/vekit/Common/Object/TextOption$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/vekit/Common/Object/TextOption;-><init>(Lcom/samsung/vekit/Common/Object/TextOption$Builder;)V

    return-void
.end method

.method public static blacklist builder()Lcom/samsung/vekit/Common/Object/TextOption$Builder;
    .locals 1

    new-instance v0, Lcom/samsung/vekit/Common/Object/TextOption$Builder;

    invoke-direct {v0}, Lcom/samsung/vekit/Common/Object/TextOption$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public blacklist getBackgroundColor()Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->backgroundColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist getCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->cornerRadius:F

    return p0
.end method

.method public blacklist getFontPath()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->fontPath:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getFontWeight()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->fontWeight:I

    return p0
.end method

.method public blacklist getFontWidth()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->fontWidth:F

    return p0
.end method

.method public blacklist getGlowColor()Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->glowColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist getGlowRadius()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->glowRadius:F

    return p0
.end method

.method public blacklist getLetterSpacing()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->letterSpacing:F

    return p0
.end method

.method public blacklist getLineSpacingExtra()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->lineSpacingExtra:F

    return p0
.end method

.method public blacklist getLineSpacingMultiplier()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->lineSpacingMultiplier:F

    return p0
.end method

.method public blacklist getMaxWidth()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->maxWidth:F

    return p0
.end method

.method public blacklist getPaddingBottom()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingBottom:F

    return p0
.end method

.method public blacklist getPaddingLeft()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingLeft:F

    return p0
.end method

.method public blacklist getPaddingRight()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingRight:F

    return p0
.end method

.method public blacklist getPaddingTop()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingTop:F

    return p0
.end method

.method public blacklist getShader()Lcom/samsung/vekit/Common/Object/TextShader;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shader:Lcom/samsung/vekit/Common/Object/TextShader;

    return-object p0
.end method

.method public blacklist getShadowColor()Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist getShadowDx()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowDx:F

    return p0
.end method

.method public blacklist getShadowDy()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowDy:F

    return p0
.end method

.method public blacklist getShadowRadius()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowRadius:F

    return p0
.end method

.method public blacklist getStrokeColor()Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->strokeColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist getStrokeWidth()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->strokeWidth:F

    return p0
.end method

.method public blacklist getTextAlignmentType()Lcom/samsung/vekit/Common/Type/TextAlignmentType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textAlignmentType:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    return-object p0
.end method

.method public blacklist getTextColor()Landroid/graphics/Color;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textColor:Landroid/graphics/Color;

    return-object p0
.end method

.method public blacklist getTextLocale()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textLocale:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getTextSize()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textSize:F

    return p0
.end method

.method public blacklist isEnableBoldText()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enableBoldText:Z

    return p0
.end method

.method public blacklist isEnableItalicText()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enableItalicText:Z

    return p0
.end method

.method public blacklist isEnablePerLineBackground()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enablePerLineBackground:Z

    return p0
.end method

.method public blacklist isEnableUnderlineText()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enableUnderlineText:Z

    return p0
.end method

.method public blacklist setBackgroundColor(Landroid/graphics/Color;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->backgroundColor:Landroid/graphics/Color;

    return-void
.end method

.method public blacklist setCornerRadius(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->cornerRadius:F

    return-void
.end method

.method public blacklist setEnableBoldText(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enableBoldText:Z

    return-void
.end method

.method public blacklist setEnableItalicText(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enableItalicText:Z

    return-void
.end method

.method public blacklist setEnablePerLineBackground(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enablePerLineBackground:Z

    return-void
.end method

.method public blacklist setEnableUnderlineText(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->enableUnderlineText:Z

    return-void
.end method

.method public blacklist setFontPath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->fontPath:Ljava/lang/String;

    return-void
.end method

.method public blacklist setFontWeight(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->fontWeight:I

    return-void
.end method

.method public blacklist setFontWidth(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->fontWidth:F

    return-void
.end method

.method public blacklist setGlowColor(Landroid/graphics/Color;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->glowColor:Landroid/graphics/Color;

    return-void
.end method

.method public blacklist setGlowRadius(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->glowRadius:F

    return-void
.end method

.method public blacklist setLetterSpacing(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->letterSpacing:F

    return-void
.end method

.method public blacklist setLineSpacingExtra(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->lineSpacingExtra:F

    return-void
.end method

.method public blacklist setLineSpacingMultiplier(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->lineSpacingMultiplier:F

    return-void
.end method

.method public blacklist setMaxWidth(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->maxWidth:F

    return-void
.end method

.method public blacklist setPaddingBottom(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingBottom:F

    return-void
.end method

.method public blacklist setPaddingLeft(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingLeft:F

    return-void
.end method

.method public blacklist setPaddingRight(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingRight:F

    return-void
.end method

.method public blacklist setPaddingTop(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->paddingTop:F

    return-void
.end method

.method public blacklist setShader(Lcom/samsung/vekit/Common/Object/TextShader;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shader:Lcom/samsung/vekit/Common/Object/TextShader;

    return-void
.end method

.method public blacklist setShadowColor(Landroid/graphics/Color;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowColor:Landroid/graphics/Color;

    return-void
.end method

.method public blacklist setShadowDx(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowDx:F

    return-void
.end method

.method public blacklist setShadowDy(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowDy:F

    return-void
.end method

.method public blacklist setShadowRadius(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->shadowRadius:F

    return-void
.end method

.method public blacklist setStrokeColor(Landroid/graphics/Color;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->strokeColor:Landroid/graphics/Color;

    return-void
.end method

.method public blacklist setStrokeWidth(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->strokeWidth:F

    return-void
.end method

.method public blacklist setTextAlignmentType(Lcom/samsung/vekit/Common/Type/TextAlignmentType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textAlignmentType:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    return-void
.end method

.method public blacklist setTextColor(Landroid/graphics/Color;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textColor:Landroid/graphics/Color;

    return-void
.end method

.method public blacklist setTextLocale(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textLocale:Ljava/lang/String;

    return-void
.end method

.method public blacklist setTextSize(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TextOption;->textSize:F

    return-void
.end method
