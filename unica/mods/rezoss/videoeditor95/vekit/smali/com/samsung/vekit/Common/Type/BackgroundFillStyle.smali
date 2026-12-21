.class public final enum Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;
.super Ljava/lang/Enum;
.source "BackgroundFillStyle.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

.field public static final enum blacklist GRADIENT:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

.field public static final enum blacklist PATTERN:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

.field public static final enum blacklist SOLID_COLOR:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

.field public static final enum blacklist SVG:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;
    .locals 4

    sget-object v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->SOLID_COLOR:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    sget-object v1, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->PATTERN:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    sget-object v2, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->GRADIENT:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    sget-object v3, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->SVG:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    filled-new-array {v0, v1, v2, v3}, [Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    const-string/jumbo v1, "SOLID_COLOR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->SOLID_COLOR:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    new-instance v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    const-string/jumbo v1, "PATTERN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->PATTERN:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    new-instance v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    const-string/jumbo v1, "GRADIENT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->GRADIENT:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    new-instance v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    const-string/jumbo v1, "SVG"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->SVG:Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->$values()[Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->$VALUES:[Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->$VALUES:[Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/BackgroundFillStyle;

    return-object v0
.end method
