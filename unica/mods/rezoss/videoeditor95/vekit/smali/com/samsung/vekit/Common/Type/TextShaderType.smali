.class public final enum Lcom/samsung/vekit/Common/Type/TextShaderType;
.super Ljava/lang/Enum;
.source "TextShaderType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/TextShaderType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/TextShaderType;

.field public static final enum blacklist LINEAR_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

.field public static final enum blacklist NONE:Lcom/samsung/vekit/Common/Type/TextShaderType;

.field public static final enum blacklist RADIAL_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

.field public static final enum blacklist SWEEP_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/TextShaderType;
    .locals 4

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->NONE:Lcom/samsung/vekit/Common/Type/TextShaderType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/TextShaderType;->LINEAR_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/TextShaderType;->RADIAL_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/TextShaderType;->SWEEP_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/samsung/vekit/Common/Type/TextShaderType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextShaderType;

    const-string/jumbo v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextShaderType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->NONE:Lcom/samsung/vekit/Common/Type/TextShaderType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextShaderType;

    const-string/jumbo v1, "LINEAR_GRADIENT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextShaderType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->LINEAR_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextShaderType;

    const-string/jumbo v1, "RADIAL_GRADIENT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextShaderType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->RADIAL_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextShaderType;

    const-string/jumbo v1, "SWEEP_GRADIENT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextShaderType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->SWEEP_GRADIENT:Lcom/samsung/vekit/Common/Type/TextShaderType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/TextShaderType;->$values()[Lcom/samsung/vekit/Common/Type/TextShaderType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TextShaderType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/TextShaderType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/TextShaderType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/TextShaderType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/TextShaderType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextShaderType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TextShaderType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/TextShaderType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/TextShaderType;

    return-object v0
.end method
