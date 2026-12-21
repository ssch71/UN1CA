.class public final enum Lcom/samsung/vekit/Common/Type/DurationScope;
.super Ljava/lang/Enum;
.source "DurationScope.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/DurationScope;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/DurationScope;

.field public static final enum blacklist ALL_LAYERS:Lcom/samsung/vekit/Common/Type/DurationScope;

.field public static final enum blacklist ONLY_MEDIA_LAYER:Lcom/samsung/vekit/Common/Type/DurationScope;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/DurationScope;
    .locals 2

    sget-object v0, Lcom/samsung/vekit/Common/Type/DurationScope;->ALL_LAYERS:Lcom/samsung/vekit/Common/Type/DurationScope;

    sget-object v1, Lcom/samsung/vekit/Common/Type/DurationScope;->ONLY_MEDIA_LAYER:Lcom/samsung/vekit/Common/Type/DurationScope;

    filled-new-array {v0, v1}, [Lcom/samsung/vekit/Common/Type/DurationScope;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/DurationScope;

    const-string v1, "ALL_LAYERS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/DurationScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/DurationScope;->ALL_LAYERS:Lcom/samsung/vekit/Common/Type/DurationScope;

    new-instance v0, Lcom/samsung/vekit/Common/Type/DurationScope;

    const-string/jumbo v1, "ONLY_MEDIA_LAYER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/DurationScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/DurationScope;->ONLY_MEDIA_LAYER:Lcom/samsung/vekit/Common/Type/DurationScope;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/DurationScope;->$values()[Lcom/samsung/vekit/Common/Type/DurationScope;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/DurationScope;->$VALUES:[Lcom/samsung/vekit/Common/Type/DurationScope;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/DurationScope;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/DurationScope;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/DurationScope;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/DurationScope;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/DurationScope;->$VALUES:[Lcom/samsung/vekit/Common/Type/DurationScope;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/DurationScope;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/DurationScope;

    return-object v0
.end method
