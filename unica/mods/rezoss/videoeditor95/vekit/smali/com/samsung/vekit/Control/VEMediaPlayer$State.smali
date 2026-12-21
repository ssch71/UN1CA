.class public final enum Lcom/samsung/vekit/Control/VEMediaPlayer$State;
.super Ljava/lang/Enum;
.source "VEMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Control/VEMediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Control/VEMediaPlayer$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Control/VEMediaPlayer$State;

.field public static final enum blacklist ERROR:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

.field public static final enum blacklist IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

.field public static final enum blacklist INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

.field public static final enum blacklist INITIALIZING:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

.field public static final enum blacklist PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

.field public static final enum blacklist RELEASED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

.field public static final enum blacklist RESET_IN_PROGRESS:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

.field public static final enum blacklist STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;


# instance fields
.field private final blacklist flag:I


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Control/VEMediaPlayer$State;
    .locals 8

    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v1, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZING:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v2, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v3, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v4, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v5, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->ERROR:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v6, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RESET_IN_PROGRESS:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    sget-object v7, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RELEASED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    filled-new-array/range {v0 .. v7}, [Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 5

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const-string/jumbo v1, "IDLE"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->IDLE:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const-string/jumbo v1, "INITIALIZING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZING:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const-string/jumbo v1, "INITIALIZED"

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->INITIALIZED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const/4 v1, 0x3

    const/16 v2, 0x8

    const-string/jumbo v4, "STARTED"

    invoke-direct {v0, v4, v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->STARTED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const-string/jumbo v1, "PAUSED"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v3, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->PAUSED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const/4 v1, 0x5

    const/16 v2, 0x20

    const-string/jumbo v3, "ERROR"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->ERROR:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const/4 v1, 0x6

    const/16 v2, 0x40

    const-string/jumbo v3, "RESET_IN_PROGRESS"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RESET_IN_PROGRESS:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    new-instance v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    const/4 v1, 0x7

    const/16 v2, 0x80

    const-string/jumbo v3, "RELEASED"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->RELEASED:Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {}, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->$values()[Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->$VALUES:[Lcom/samsung/vekit/Control/VEMediaPlayer$State;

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

    iput p3, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->flag:I

    return-void
.end method

.method static synthetic blacklist access$000(Lcom/samsung/vekit/Control/VEMediaPlayer$State;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->flag:I

    return p0
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Control/VEMediaPlayer$State;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Control/VEMediaPlayer$State;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Control/VEMediaPlayer$State;->$VALUES:[Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Control/VEMediaPlayer$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Control/VEMediaPlayer$State;

    return-object v0
.end method
