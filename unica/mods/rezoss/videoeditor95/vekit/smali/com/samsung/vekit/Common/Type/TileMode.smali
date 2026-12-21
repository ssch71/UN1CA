.class public final enum Lcom/samsung/vekit/Common/Type/TileMode;
.super Ljava/lang/Enum;
.source "TileMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/TileMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/TileMode;

.field public static final enum blacklist CLAMP:Lcom/samsung/vekit/Common/Type/TileMode;

.field public static final enum blacklist MIRROR:Lcom/samsung/vekit/Common/Type/TileMode;

.field public static final enum blacklist REPEAT:Lcom/samsung/vekit/Common/Type/TileMode;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/TileMode;
    .locals 3

    sget-object v0, Lcom/samsung/vekit/Common/Type/TileMode;->CLAMP:Lcom/samsung/vekit/Common/Type/TileMode;

    sget-object v1, Lcom/samsung/vekit/Common/Type/TileMode;->REPEAT:Lcom/samsung/vekit/Common/Type/TileMode;

    sget-object v2, Lcom/samsung/vekit/Common/Type/TileMode;->MIRROR:Lcom/samsung/vekit/Common/Type/TileMode;

    filled-new-array {v0, v1, v2}, [Lcom/samsung/vekit/Common/Type/TileMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/TileMode;

    const-string v1, "CLAMP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TileMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TileMode;->CLAMP:Lcom/samsung/vekit/Common/Type/TileMode;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TileMode;

    const-string/jumbo v1, "REPEAT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TileMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TileMode;->REPEAT:Lcom/samsung/vekit/Common/Type/TileMode;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TileMode;

    const-string/jumbo v1, "MIRROR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TileMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TileMode;->MIRROR:Lcom/samsung/vekit/Common/Type/TileMode;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/TileMode;->$values()[Lcom/samsung/vekit/Common/Type/TileMode;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/TileMode;->$VALUES:[Lcom/samsung/vekit/Common/Type/TileMode;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/TileMode;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/TileMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/TileMode;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/TileMode;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TileMode;->$VALUES:[Lcom/samsung/vekit/Common/Type/TileMode;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/TileMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/TileMode;

    return-object v0
.end method
