.class public final enum Lcom/samsung/vekit/Common/Type/TextAnimationType;
.super Ljava/lang/Enum;
.source "TextAnimationType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/TextAnimationType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/TextAnimationType;

.field public static final enum blacklist NONE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

.field public static final enum blacklist POSITION_MOVE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

.field public static final enum blacklist REVEAL_FADE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

.field public static final enum blacklist REVEAL_TYPEWRITER:Lcom/samsung/vekit/Common/Type/TextAnimationType;

.field public static final enum blacklist ROTATE_SCALE_A:Lcom/samsung/vekit/Common/Type/TextAnimationType;

.field public static final enum blacklist ROTATE_SCALE_B:Lcom/samsung/vekit/Common/Type/TextAnimationType;

.field public static final enum blacklist SCALE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

.field public static final enum blacklist SPRING:Lcom/samsung/vekit/Common/Type/TextAnimationType;

.field public static final enum blacklist SWAY:Lcom/samsung/vekit/Common/Type/TextAnimationType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/TextAnimationType;
    .locals 9

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->NONE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/TextAnimationType;->SWAY:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/TextAnimationType;->ROTATE_SCALE_A:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/TextAnimationType;->ROTATE_SCALE_B:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    sget-object v4, Lcom/samsung/vekit/Common/Type/TextAnimationType;->SCALE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    sget-object v5, Lcom/samsung/vekit/Common/Type/TextAnimationType;->SPRING:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    sget-object v6, Lcom/samsung/vekit/Common/Type/TextAnimationType;->REVEAL_FADE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    sget-object v7, Lcom/samsung/vekit/Common/Type/TextAnimationType;->REVEAL_TYPEWRITER:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    sget-object v8, Lcom/samsung/vekit/Common/Type/TextAnimationType;->POSITION_MOVE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    filled-new-array/range {v0 .. v8}, [Lcom/samsung/vekit/Common/Type/TextAnimationType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    const-string/jumbo v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAnimationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->NONE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    const-string/jumbo v1, "SWAY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAnimationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->SWAY:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    const-string/jumbo v1, "ROTATE_SCALE_A"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAnimationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->ROTATE_SCALE_A:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    const-string/jumbo v1, "ROTATE_SCALE_B"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAnimationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->ROTATE_SCALE_B:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    const-string/jumbo v1, "SCALE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAnimationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->SCALE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    const-string/jumbo v1, "SPRING"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAnimationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->SPRING:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    const-string/jumbo v1, "REVEAL_FADE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAnimationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->REVEAL_FADE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    const-string/jumbo v1, "REVEAL_TYPEWRITER"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAnimationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->REVEAL_TYPEWRITER:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    const-string/jumbo v1, "POSITION_MOVE"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TextAnimationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->POSITION_MOVE:Lcom/samsung/vekit/Common/Type/TextAnimationType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/TextAnimationType;->$values()[Lcom/samsung/vekit/Common/Type/TextAnimationType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TextAnimationType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/TextAnimationType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/TextAnimationType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/TextAnimationType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TextAnimationType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TextAnimationType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/TextAnimationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/TextAnimationType;

    return-object v0
.end method
