.class public final enum Lcom/samsung/vekit/Common/Type/GlyphFillScope;
.super Ljava/lang/Enum;
.source "GlyphFillScope.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/GlyphFillScope;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/GlyphFillScope;

.field public static final enum blacklist EACH_LINE:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

.field public static final enum blacklist ENTIRE_BLOCK:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

.field public static final enum blacklist PER_GLYPH:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

.field public static final enum blacklist PER_WORD:Lcom/samsung/vekit/Common/Type/GlyphFillScope;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/GlyphFillScope;
    .locals 4

    sget-object v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->ENTIRE_BLOCK:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    sget-object v1, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->PER_WORD:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    sget-object v2, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->EACH_LINE:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    sget-object v3, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->PER_GLYPH:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    filled-new-array {v0, v1, v2, v3}, [Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    const-string/jumbo v1, "ENTIRE_BLOCK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/GlyphFillScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->ENTIRE_BLOCK:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    new-instance v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    const-string/jumbo v1, "PER_WORD"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/GlyphFillScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->PER_WORD:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    new-instance v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    const-string/jumbo v1, "EACH_LINE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/GlyphFillScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->EACH_LINE:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    new-instance v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    const-string/jumbo v1, "PER_GLYPH"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/GlyphFillScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->PER_GLYPH:Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->$values()[Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->$VALUES:[Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/GlyphFillScope;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/GlyphFillScope;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/GlyphFillScope;->$VALUES:[Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/GlyphFillScope;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/GlyphFillScope;

    return-object v0
.end method
