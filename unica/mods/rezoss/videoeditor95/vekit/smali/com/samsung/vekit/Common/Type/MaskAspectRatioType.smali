.class public final enum Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;
.super Ljava/lang/Enum;
.source "MaskAspectRatioType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

.field public static final enum blacklist FOLLOW_TARGET:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

.field public static final enum blacklist PRESERVE_MASK:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;
    .locals 2

    sget-object v0, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;->PRESERVE_MASK:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;->FOLLOW_TARGET:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    filled-new-array {v0, v1}, [Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    const-string/jumbo v1, "PRESERVE_MASK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;->PRESERVE_MASK:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    const-string/jumbo v1, "FOLLOW_TARGET"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;->FOLLOW_TARGET:Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;->$values()[Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;->$VALUES:[Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;->$VALUES:[Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/MaskAspectRatioType;

    return-object v0
.end method
