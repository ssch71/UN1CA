.class public final enum Lcom/samsung/vekit/Common/Type/TextAlignmentType;
.super Ljava/lang/Enum;
.source "TextAlignmentType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/TextAlignmentType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/TextAlignmentType;

.field public static final enum blacklist CENTER:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

.field public static final enum blacklist LEFT:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

.field public static final enum blacklist RIGHT:Lcom/samsung/vekit/Common/Type/TextAlignmentType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/TextAlignmentType;
    .locals 3

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->LEFT:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->CENTER:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->RIGHT:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    filled-new-array {v0, v1, v2}, [Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    const-string/jumbo v1, "LEFT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAlignmentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->LEFT:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    const-string v1, "CENTER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAlignmentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->CENTER:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    const-string/jumbo v1, "RIGHT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAlignmentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->RIGHT:Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->$values()[Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TextAlignmentType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/TextAlignmentType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/TextAlignmentType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextAlignmentType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/TextAlignmentType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/TextAlignmentType;

    return-object v0
.end method
