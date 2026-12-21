.class public final enum Lcom/samsung/vekit/Common/Type/MaskType;
.super Ljava/lang/Enum;
.source "MaskType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/MaskType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/MaskType;

.field public static final enum blacklist BOTTOM_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

.field public static final enum blacklist BOTTOM_LEFT:Lcom/samsung/vekit/Common/Type/MaskType;

.field public static final enum blacklist BOTTOM_RIGHT:Lcom/samsung/vekit/Common/Type/MaskType;

.field public static final enum blacklist CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

.field public static final enum blacklist LEFT_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

.field public static final enum blacklist RIGHT_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

.field public static final enum blacklist TOP_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

.field public static final enum blacklist TOP_LEFT:Lcom/samsung/vekit/Common/Type/MaskType;

.field public static final enum blacklist TOP_RIGHT:Lcom/samsung/vekit/Common/Type/MaskType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/MaskType;
    .locals 9

    sget-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->TOP_LEFT:Lcom/samsung/vekit/Common/Type/MaskType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/MaskType;->TOP_RIGHT:Lcom/samsung/vekit/Common/Type/MaskType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/MaskType;->BOTTOM_LEFT:Lcom/samsung/vekit/Common/Type/MaskType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/MaskType;->BOTTOM_RIGHT:Lcom/samsung/vekit/Common/Type/MaskType;

    sget-object v4, Lcom/samsung/vekit/Common/Type/MaskType;->TOP_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    sget-object v5, Lcom/samsung/vekit/Common/Type/MaskType;->BOTTOM_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    sget-object v6, Lcom/samsung/vekit/Common/Type/MaskType;->LEFT_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    sget-object v7, Lcom/samsung/vekit/Common/Type/MaskType;->RIGHT_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    sget-object v8, Lcom/samsung/vekit/Common/Type/MaskType;->CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    filled-new-array/range {v0 .. v8}, [Lcom/samsung/vekit/Common/Type/MaskType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskType;

    const-string/jumbo v1, "TOP_LEFT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->TOP_LEFT:Lcom/samsung/vekit/Common/Type/MaskType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskType;

    const-string/jumbo v1, "TOP_RIGHT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->TOP_RIGHT:Lcom/samsung/vekit/Common/Type/MaskType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskType;

    const-string v1, "BOTTOM_LEFT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->BOTTOM_LEFT:Lcom/samsung/vekit/Common/Type/MaskType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskType;

    const-string v1, "BOTTOM_RIGHT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->BOTTOM_RIGHT:Lcom/samsung/vekit/Common/Type/MaskType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskType;

    const-string/jumbo v1, "TOP_CENTER"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->TOP_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskType;

    const-string v1, "BOTTOM_CENTER"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->BOTTOM_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskType;

    const-string/jumbo v1, "LEFT_CENTER"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->LEFT_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskType;

    const-string/jumbo v1, "RIGHT_CENTER"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->RIGHT_CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskType;

    const-string v1, "CENTER"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->CENTER:Lcom/samsung/vekit/Common/Type/MaskType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/MaskType;->$values()[Lcom/samsung/vekit/Common/Type/MaskType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->$VALUES:[Lcom/samsung/vekit/Common/Type/MaskType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/MaskType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/MaskType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/MaskType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/MaskType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/MaskType;->$VALUES:[Lcom/samsung/vekit/Common/Type/MaskType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/MaskType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/MaskType;

    return-object v0
.end method
