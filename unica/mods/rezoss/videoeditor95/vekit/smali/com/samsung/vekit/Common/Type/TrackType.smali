.class public final enum Lcom/samsung/vekit/Common/Type/TrackType;
.super Ljava/lang/Enum;
.source "TrackType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/vekit/Common/Type/TrackType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist AUDIO:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist BOKEH_DEPTH:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist BOKEH_FULLMETA:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist BOKEH_METADATA:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist CAPTION:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist FRAGMENT_BGM:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist IMAGE:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist INVALID:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final blacklist MEDIA_TRACK_TYPE_AUDIO:I = 0x2

.field public static final blacklist MEDIA_TRACK_TYPE_SUBTITLE:I = 0x4

.field public static final blacklist MEDIA_TRACK_TYPE_SUBTITLE_OUTBAND:I = 0x6

.field public static final blacklist MEDIA_TRACK_TYPE_TIMEDTEXT:I = 0x3

.field public static final blacklist MEDIA_TRACK_TYPE_TIMEDTEXT_OUTBAND:I = 0x5

.field public static final blacklist MEDIA_TRACK_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_TRACK_TYPE_VIDEO:I = 0x1

.field public static final enum blacklist OFFLOAD_AUDIO:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist SILENT:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist SUBTITLE:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist SUBTITLE_OUTBAND:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist TIMEDTEXT:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist TIMEDTEXT_OUTBAND:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist TRACK_GROUP:Lcom/samsung/vekit/Common/Type/TrackType;

.field public static final enum blacklist VIDEO:Lcom/samsung/vekit/Common/Type/TrackType;


# direct methods
.method private static synthetic blacklist $values()[Lcom/samsung/vekit/Common/Type/TrackType;
    .locals 17

    sget-object v1, Lcom/samsung/vekit/Common/Type/TrackType;->INVALID:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v2, Lcom/samsung/vekit/Common/Type/TrackType;->VIDEO:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v3, Lcom/samsung/vekit/Common/Type/TrackType;->CAPTION:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v4, Lcom/samsung/vekit/Common/Type/TrackType;->AUDIO:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v5, Lcom/samsung/vekit/Common/Type/TrackType;->FRAGMENT_BGM:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v6, Lcom/samsung/vekit/Common/Type/TrackType;->IMAGE:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v7, Lcom/samsung/vekit/Common/Type/TrackType;->SILENT:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v8, Lcom/samsung/vekit/Common/Type/TrackType;->BOKEH_DEPTH:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v9, Lcom/samsung/vekit/Common/Type/TrackType;->BOKEH_METADATA:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v10, Lcom/samsung/vekit/Common/Type/TrackType;->BOKEH_FULLMETA:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v11, Lcom/samsung/vekit/Common/Type/TrackType;->TRACK_GROUP:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v12, Lcom/samsung/vekit/Common/Type/TrackType;->OFFLOAD_AUDIO:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v13, Lcom/samsung/vekit/Common/Type/TrackType;->SUBTITLE:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v14, Lcom/samsung/vekit/Common/Type/TrackType;->TIMEDTEXT:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v15, Lcom/samsung/vekit/Common/Type/TrackType;->TIMEDTEXT_OUTBAND:Lcom/samsung/vekit/Common/Type/TrackType;

    sget-object v16, Lcom/samsung/vekit/Common/Type/TrackType;->SUBTITLE_OUTBAND:Lcom/samsung/vekit/Common/Type/TrackType;

    filled-new-array/range {v1 .. v16}, [Lcom/samsung/vekit/Common/Type/TrackType;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "INVALID"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->INVALID:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "VIDEO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->VIDEO:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string v1, "CAPTION"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->CAPTION:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string v1, "AUDIO"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->AUDIO:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "FRAGMENT_BGM"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->FRAGMENT_BGM:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "IMAGE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->IMAGE:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "SILENT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->SILENT:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string v1, "BOKEH_DEPTH"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->BOKEH_DEPTH:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string v1, "BOKEH_METADATA"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->BOKEH_METADATA:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string v1, "BOKEH_FULLMETA"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->BOKEH_FULLMETA:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "TRACK_GROUP"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->TRACK_GROUP:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "OFFLOAD_AUDIO"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->OFFLOAD_AUDIO:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "SUBTITLE"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->SUBTITLE:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "TIMEDTEXT"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->TIMEDTEXT:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "TIMEDTEXT_OUTBAND"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->TIMEDTEXT_OUTBAND:Lcom/samsung/vekit/Common/Type/TrackType;

    new-instance v0, Lcom/samsung/vekit/Common/Type/TrackType;

    const-string/jumbo v1, "SUBTITLE_OUTBAND"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/samsung/vekit/Common/Type/TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->SUBTITLE_OUTBAND:Lcom/samsung/vekit/Common/Type/TrackType;

    invoke-static {}, Lcom/samsung/vekit/Common/Type/TrackType;->$values()[Lcom/samsung/vekit/Common/Type/TrackType;

    move-result-object v0

    sput-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TrackType;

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

.method public static blacklist fromInt(I)Lcom/samsung/vekit/Common/Type/TrackType;
    .locals 2

    invoke-static {}, Lcom/samsung/vekit/Common/Type/TrackType;->values()[Lcom/samsung/vekit/Common/Type/TrackType;

    move-result-object v0

    if-ltz p0, :cond_0

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/samsung/vekit/Common/Type/TrackType;->INVALID:Lcom/samsung/vekit/Common/Type/TrackType;

    return-object p0
.end method

.method public static blacklist fromSemPlayerTrackType(I)Lcom/samsung/vekit/Common/Type/TrackType;
    .locals 0

    packed-switch p0, :pswitch_data_0

    sget-object p0, Lcom/samsung/vekit/Common/Type/TrackType;->INVALID:Lcom/samsung/vekit/Common/Type/TrackType;

    return-object p0

    :pswitch_0
    sget-object p0, Lcom/samsung/vekit/Common/Type/TrackType;->SUBTITLE_OUTBAND:Lcom/samsung/vekit/Common/Type/TrackType;

    return-object p0

    :pswitch_1
    sget-object p0, Lcom/samsung/vekit/Common/Type/TrackType;->TIMEDTEXT_OUTBAND:Lcom/samsung/vekit/Common/Type/TrackType;

    return-object p0

    :pswitch_2
    sget-object p0, Lcom/samsung/vekit/Common/Type/TrackType;->SUBTITLE:Lcom/samsung/vekit/Common/Type/TrackType;

    return-object p0

    :pswitch_3
    sget-object p0, Lcom/samsung/vekit/Common/Type/TrackType;->TIMEDTEXT:Lcom/samsung/vekit/Common/Type/TrackType;

    return-object p0

    :pswitch_4
    sget-object p0, Lcom/samsung/vekit/Common/Type/TrackType;->AUDIO:Lcom/samsung/vekit/Common/Type/TrackType;

    return-object p0

    :pswitch_5
    sget-object p0, Lcom/samsung/vekit/Common/Type/TrackType;->VIDEO:Lcom/samsung/vekit/Common/Type/TrackType;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static blacklist toSemPlayerTrackType(Lcom/samsung/vekit/Common/Type/TrackType;)I
    .locals 1

    invoke-virtual {p0}, Lcom/samsung/vekit/Common/Type/TrackType;->ordinal()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/4 p0, 0x6

    return p0

    :pswitch_1
    const/4 p0, 0x5

    return p0

    :pswitch_2
    return v0

    :pswitch_3
    const/4 p0, 0x4

    return p0

    :cond_0
    :pswitch_4
    const/4 p0, 0x2

    return p0

    :cond_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/samsung/vekit/Common/Type/TrackType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/samsung/vekit/Common/Type/TrackType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/vekit/Common/Type/TrackType;

    return-object p0
.end method

.method public static blacklist values()[Lcom/samsung/vekit/Common/Type/TrackType;
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/TrackType;->$VALUES:[Lcom/samsung/vekit/Common/Type/TrackType;

    invoke-virtual {v0}, [Lcom/samsung/vekit/Common/Type/TrackType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/vekit/Common/Type/TrackType;

    return-object v0
.end method
