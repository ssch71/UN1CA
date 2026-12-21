.class public final enum Lcom/samsung/vekit/Common/Type/TransitionType;
.super Ljava/lang/Enum;
.source "TransitionType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/TransitionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist DEFAULT:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist DISSOLVE:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist FADE:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist MASK:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist PUSH:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist SLIDE:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist SLIDE_FADE:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist SQUARE_CUT:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist SQUARE_ROTATION:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist SQUARE_SLIDE:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist WIPE:Lcom/samsung/vekit/Common/Type/TransitionType;

.field public static final enum blacklist ZOOM_TRANSITION:Lcom/samsung/vekit/Common/Type/TransitionType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/TransitionType;
    .locals 12

    sget-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->DEFAULT:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/TransitionType;->FADE:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/TransitionType;->DISSOLVE:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/TransitionType;->SLIDE:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v4, Lcom/samsung/vekit/Common/Type/TransitionType;->WIPE:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v5, Lcom/samsung/vekit/Common/Type/TransitionType;->ZOOM_TRANSITION:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v6, Lcom/samsung/vekit/Common/Type/TransitionType;->SQUARE_CUT:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v7, Lcom/samsung/vekit/Common/Type/TransitionType;->SQUARE_ROTATION:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v8, Lcom/samsung/vekit/Common/Type/TransitionType;->SQUARE_SLIDE:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v9, Lcom/samsung/vekit/Common/Type/TransitionType;->SLIDE_FADE:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v10, Lcom/samsung/vekit/Common/Type/TransitionType;->MASK:Lcom/samsung/vekit/Common/Type/TransitionType;

    sget-object v11, Lcom/samsung/vekit/Common/Type/TransitionType;->PUSH:Lcom/samsung/vekit/Common/Type/TransitionType;

    filled-new-array/range {v0 .. v11}, [Lcom/samsung/vekit/Common/Type/TransitionType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->DEFAULT:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "FADE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->FADE:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "DISSOLVE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->DISSOLVE:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "SLIDE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->SLIDE:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "WIPE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->WIPE:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "ZOOM_TRANSITION"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->ZOOM_TRANSITION:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "SQUARE_CUT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->SQUARE_CUT:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "SQUARE_ROTATION"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->SQUARE_ROTATION:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "SQUARE_SLIDE"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->SQUARE_SLIDE:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "SLIDE_FADE"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->SLIDE_FADE:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "MASK"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->MASK:Lcom/samsung/vekit/Common/Type/TransitionType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    const-string/jumbo v1, "PUSH"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TransitionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->PUSH:Lcom/samsung/vekit/Common/Type/TransitionType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/TransitionType;->$values()[Lcom/samsung/vekit/Common/Type/TransitionType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TransitionType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/TransitionType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/TransitionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/TransitionType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/TransitionType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TransitionType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TransitionType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/TransitionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/TransitionType;

    return-object v0
.end method
