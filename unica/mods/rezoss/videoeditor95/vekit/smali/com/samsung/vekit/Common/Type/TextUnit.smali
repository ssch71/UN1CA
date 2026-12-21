.class public final enum Lcom/samsung/vekit/Common/Type/TextUnit;
.super Ljava/lang/Enum;
.source "TextUnit.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/TextUnit;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/TextUnit;

.field public static final enum blacklist BLOCK:Lcom/samsung/vekit/Common/Type/TextUnit;

.field public static final enum blacklist GLYPH:Lcom/samsung/vekit/Common/Type/TextUnit;

.field public static final enum blacklist WORD:Lcom/samsung/vekit/Common/Type/TextUnit;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/TextUnit;
    .locals 3

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextUnit;->BLOCK:Lcom/samsung/vekit/Common/Type/TextUnit;

    sget-object v1, Lcom/samsung/vekit/Common/Type/TextUnit;->GLYPH:Lcom/samsung/vekit/Common/Type/TextUnit;

    sget-object v2, Lcom/samsung/vekit/Common/Type/TextUnit;->WORD:Lcom/samsung/vekit/Common/Type/TextUnit;

    filled-new-array {v0, v1, v2}, [Lcom/samsung/vekit/Common/Type/TextUnit;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextUnit;

    const-string v1, "BLOCK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextUnit;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextUnit;->BLOCK:Lcom/samsung/vekit/Common/Type/TextUnit;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextUnit;

    const-string/jumbo v1, "GLYPH"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextUnit;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextUnit;->GLYPH:Lcom/samsung/vekit/Common/Type/TextUnit;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextUnit;

    const-string/jumbo v1, "WORD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextUnit;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextUnit;->WORD:Lcom/samsung/vekit/Common/Type/TextUnit;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/TextUnit;->$values()[Lcom/samsung/vekit/Common/Type/TextUnit;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextUnit;->$VALUES:[Lcom/samsung/vekit/Common/Type/TextUnit;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/TextUnit;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/TextUnit;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/TextUnit;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/TextUnit;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextUnit;->$VALUES:[Lcom/samsung/vekit/Common/Type/TextUnit;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/TextUnit;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/TextUnit;

    return-object v0
.end method
