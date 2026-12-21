.class public final enum Lcom/samsung/vekit/Common/Type/SlideFadeType;
.super Ljava/lang/Enum;
.source "SlideFadeType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/SlideFadeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/SlideFadeType;

.field public static final enum blacklist DOWN:Lcom/samsung/vekit/Common/Type/SlideFadeType;

.field public static final enum blacklist LEFT:Lcom/samsung/vekit/Common/Type/SlideFadeType;

.field public static final enum blacklist RIGHT:Lcom/samsung/vekit/Common/Type/SlideFadeType;

.field public static final enum blacklist UP:Lcom/samsung/vekit/Common/Type/SlideFadeType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/SlideFadeType;
    .locals 4

    sget-object v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;->UP:Lcom/samsung/vekit/Common/Type/SlideFadeType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/SlideFadeType;->DOWN:Lcom/samsung/vekit/Common/Type/SlideFadeType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/SlideFadeType;->LEFT:Lcom/samsung/vekit/Common/Type/SlideFadeType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/SlideFadeType;->RIGHT:Lcom/samsung/vekit/Common/Type/SlideFadeType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/samsung/vekit/Common/Type/SlideFadeType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;

    const-string/jumbo v1, "UP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SlideFadeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;->UP:Lcom/samsung/vekit/Common/Type/SlideFadeType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;

    const-string/jumbo v1, "DOWN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SlideFadeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;->DOWN:Lcom/samsung/vekit/Common/Type/SlideFadeType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;

    const-string/jumbo v1, "LEFT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SlideFadeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;->LEFT:Lcom/samsung/vekit/Common/Type/SlideFadeType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;

    const-string/jumbo v1, "RIGHT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SlideFadeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;->RIGHT:Lcom/samsung/vekit/Common/Type/SlideFadeType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/SlideFadeType;->$values()[Lcom/samsung/vekit/Common/Type/SlideFadeType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;->$VALUES:[Lcom/samsung/vekit/Common/Type/SlideFadeType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/SlideFadeType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/SlideFadeType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/SlideFadeType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/SlideFadeType;->$VALUES:[Lcom/samsung/vekit/Common/Type/SlideFadeType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/SlideFadeType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/SlideFadeType;

    return-object v0
.end method
