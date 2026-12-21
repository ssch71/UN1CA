.class public final enum Lcom/samsung/vekit/Common/Type/FixedFontType;
.super Ljava/lang/Enum;
.source "FixedFontType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/FixedFontType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/FixedFontType;

.field public static final enum blacklist CHAPTER:Lcom/samsung/vekit/Common/Type/FixedFontType;

.field public static final enum blacklist JEJU:Lcom/samsung/vekit/Common/Type/FixedFontType;

.field public static final enum blacklist NONE:Lcom/samsung/vekit/Common/Type/FixedFontType;

.field public static final enum blacklist THE_MOMENT:Lcom/samsung/vekit/Common/Type/FixedFontType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/FixedFontType;
    .locals 4

    sget-object v0, Lcom/samsung/vekit/Common/Type/FixedFontType;->NONE:Lcom/samsung/vekit/Common/Type/FixedFontType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/FixedFontType;->JEJU:Lcom/samsung/vekit/Common/Type/FixedFontType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/FixedFontType;->THE_MOMENT:Lcom/samsung/vekit/Common/Type/FixedFontType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/FixedFontType;->CHAPTER:Lcom/samsung/vekit/Common/Type/FixedFontType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/samsung/vekit/Common/Type/FixedFontType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/FixedFontType;

    const-string/jumbo v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/FixedFontType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/FixedFontType;->NONE:Lcom/samsung/vekit/Common/Type/FixedFontType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/FixedFontType;

    const-string/jumbo v1, "JEJU"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/FixedFontType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/FixedFontType;->JEJU:Lcom/samsung/vekit/Common/Type/FixedFontType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/FixedFontType;

    const-string/jumbo v1, "THE_MOMENT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/FixedFontType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/FixedFontType;->THE_MOMENT:Lcom/samsung/vekit/Common/Type/FixedFontType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/FixedFontType;

    const-string v1, "CHAPTER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/FixedFontType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/FixedFontType;->CHAPTER:Lcom/samsung/vekit/Common/Type/FixedFontType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/FixedFontType;->$values()[Lcom/samsung/vekit/Common/Type/FixedFontType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/FixedFontType;->$VALUES:[Lcom/samsung/vekit/Common/Type/FixedFontType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/FixedFontType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/FixedFontType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/FixedFontType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/FixedFontType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/FixedFontType;->$VALUES:[Lcom/samsung/vekit/Common/Type/FixedFontType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/FixedFontType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/FixedFontType;

    return-object v0
.end method
