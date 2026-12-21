.class public final enum Lcom/samsung/vekit/Common/Type/SeekType;
.super Ljava/lang/Enum;
.source "SeekType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/SeekType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/SeekType;

.field public static final enum blacklist ADAPTIVE_CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

.field public static final enum blacklist CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

.field public static final enum blacklist CLOSEST_SYNC:Lcom/samsung/vekit/Common/Type/SeekType;

.field public static final enum blacklist NEXT_SYNC:Lcom/samsung/vekit/Common/Type/SeekType;

.field public static final enum blacklist PREVIOUS_SYNC:Lcom/samsung/vekit/Common/Type/SeekType;

.field public static final enum blacklist VIDEO_PREVIEW:Lcom/samsung/vekit/Common/Type/SeekType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/SeekType;
    .locals 6

    sget-object v0, Lcom/samsung/vekit/Common/Type/SeekType;->PREVIOUS_SYNC:Lcom/samsung/vekit/Common/Type/SeekType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/SeekType;->NEXT_SYNC:Lcom/samsung/vekit/Common/Type/SeekType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST_SYNC:Lcom/samsung/vekit/Common/Type/SeekType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    sget-object v4, Lcom/samsung/vekit/Common/Type/SeekType;->ADAPTIVE_CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    sget-object v5, Lcom/samsung/vekit/Common/Type/SeekType;->VIDEO_PREVIEW:Lcom/samsung/vekit/Common/Type/SeekType;

    filled-new-array/range {v0 .. v5}, [Lcom/samsung/vekit/Common/Type/SeekType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/SeekType;

    const-string/jumbo v1, "PREVIOUS_SYNC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SeekType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SeekType;->PREVIOUS_SYNC:Lcom/samsung/vekit/Common/Type/SeekType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/SeekType;

    const-string/jumbo v1, "NEXT_SYNC"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SeekType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SeekType;->NEXT_SYNC:Lcom/samsung/vekit/Common/Type/SeekType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/SeekType;

    const-string v1, "CLOSEST_SYNC"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SeekType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST_SYNC:Lcom/samsung/vekit/Common/Type/SeekType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/SeekType;

    const-string v1, "CLOSEST"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SeekType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SeekType;->CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/SeekType;

    const-string v1, "ADAPTIVE_CLOSEST"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SeekType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SeekType;->ADAPTIVE_CLOSEST:Lcom/samsung/vekit/Common/Type/SeekType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/SeekType;

    const-string/jumbo v1, "VIDEO_PREVIEW"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/SeekType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/SeekType;->VIDEO_PREVIEW:Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/SeekType;->$values()[Lcom/samsung/vekit/Common/Type/SeekType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/SeekType;->$VALUES:[Lcom/samsung/vekit/Common/Type/SeekType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/SeekType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/SeekType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/SeekType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/SeekType;->$VALUES:[Lcom/samsung/vekit/Common/Type/SeekType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/SeekType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/SeekType;

    return-object v0
.end method
