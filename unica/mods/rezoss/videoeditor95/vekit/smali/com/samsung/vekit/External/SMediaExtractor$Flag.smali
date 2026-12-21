.class public final enum Lcom/samsung/vekit/External/SMediaExtractor$Flag;
.super Ljava/lang/Enum;
.source "SMediaExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/External/SMediaExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Flag"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/External/SMediaExtractor$Flag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/External/SMediaExtractor$Flag;

.field public static final enum blacklist NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

.field public static final enum blacklist REQUEST_IAMF:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

.field public static final enum blacklist REQUEST_PORTRAIT:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

.field public static final enum blacklist REQUEST_SUBTITLE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;


# instance fields
.field private final blacklist value:I


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/External/SMediaExtractor$Flag;
    .locals 4

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    sget-object v1, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_SUBTITLE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    sget-object v2, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_IAMF:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    sget-object v3, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_PORTRAIT:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    filled-new-array {v0, v1, v2, v3}, [Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 4

    new-instance v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    const-string/jumbo v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/samsung/vekit/External/SMediaExtractor$Flag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->NONE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    new-instance v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    const-string/jumbo v1, "REQUEST_SUBTITLE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/samsung/vekit/External/SMediaExtractor$Flag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_SUBTITLE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    new-instance v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    const-string/jumbo v1, "REQUEST_IAMF"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/samsung/vekit/External/SMediaExtractor$Flag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_IAMF:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    new-instance v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    const/4 v1, 0x3

    const/4 v2, 0x4

    const-string/jumbo v3, "REQUEST_PORTRAIT"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/External/SMediaExtractor$Flag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_PORTRAIT:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-static {}, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->$values()[Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->$VALUES:[Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->value:I

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/External/SMediaExtractor$Flag;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/External/SMediaExtractor$Flag;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->$VALUES:[Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-virtual {v0}, [Lcom/samsung/vekit/External/SMediaExtractor$Flag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    return-object v0
.end method


# virtual methods
.method public blacklist getValue()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->value:I

    return p0
.end method
