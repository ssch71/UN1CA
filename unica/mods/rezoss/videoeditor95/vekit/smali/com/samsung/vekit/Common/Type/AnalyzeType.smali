.class public final enum Lcom/samsung/vekit/Common/Type/AnalyzeType;
.super Ljava/lang/Enum;
.source "AnalyzeType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/AnalyzeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/AnalyzeType;

.field public static final enum blacklist AUDIO_ERASER:Lcom/samsung/vekit/Common/Type/AnalyzeType;

.field public static final enum blacklist AUTO_TRIM:Lcom/samsung/vekit/Common/Type/AnalyzeType;

.field public static final enum blacklist OBJECT_DETECTION:Lcom/samsung/vekit/Common/Type/AnalyzeType;

.field public static final enum blacklist OBJECT_TRACKING:Lcom/samsung/vekit/Common/Type/AnalyzeType;

.field public static final enum blacklist SPEECH_SEGMENTER:Lcom/samsung/vekit/Common/Type/AnalyzeType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/AnalyzeType;
    .locals 5

    sget-object v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;->AUDIO_ERASER:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    sget-object v1, Lcom/samsung/vekit/Common/Type/AnalyzeType;->AUTO_TRIM:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/AnalyzeType;->OBJECT_DETECTION:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/AnalyzeType;->OBJECT_TRACKING:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    sget-object v4, Lcom/samsung/vekit/Common/Type/AnalyzeType;->SPEECH_SEGMENTER:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/samsung/vekit/Common/Type/AnalyzeType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;

    const-string v1, "AUDIO_ERASER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/AnalyzeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;->AUDIO_ERASER:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;

    const-string v1, "AUTO_TRIM"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/AnalyzeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;->AUTO_TRIM:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;

    const-string/jumbo v1, "OBJECT_DETECTION"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/AnalyzeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;->OBJECT_DETECTION:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;

    const-string/jumbo v1, "OBJECT_TRACKING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/AnalyzeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;->OBJECT_TRACKING:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;

    const-string/jumbo v1, "SPEECH_SEGMENTER"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/AnalyzeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;->SPEECH_SEGMENTER:Lcom/samsung/vekit/Common/Type/AnalyzeType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/AnalyzeType;->$values()[Lcom/samsung/vekit/Common/Type/AnalyzeType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;->$VALUES:[Lcom/samsung/vekit/Common/Type/AnalyzeType;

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

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/AnalyzeType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/AnalyzeType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/AnalyzeType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/AnalyzeType;->$VALUES:[Lcom/samsung/vekit/Common/Type/AnalyzeType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/AnalyzeType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/AnalyzeType;

    return-object v0
.end method
