.class public abstract Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;
.super Ljava/lang/Object;
.source "ContentInfoRetriever.java"


# instance fields
.field protected final blacklist TAG:Ljava/lang/String;

.field protected blacklist mTrackInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->mTrackInfos:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected blacklist createMediaExtractor(Ljava/io/FileDescriptor;JJ)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2, p3, p4, p5}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/io/FileDescriptor;JJ)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method protected blacklist createMediaExtractor(Ljava/lang/String;)Lcom/samsung/vekit/External/SMediaExtractor;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/lang/String;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method public blacklist execute()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method protected blacklist getAudioCodecName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string/jumbo p0, "Unknown"

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string/jumbo v0, "audio/g711-mlaw"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v1, 0x17

    goto/16 :goto_0

    :sswitch_1
    const-string/jumbo v0, "audio/g711-alaw"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v1, 0x16

    goto/16 :goto_0

    :sswitch_2
    const-string/jumbo v0, "audio/ima-adpcm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v1, 0x15

    goto/16 :goto_0

    :sswitch_3
    const-string/jumbo v0, "audio/opus"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v1, 0x14

    goto/16 :goto_0

    :sswitch_4
    const-string/jumbo v0, "audio/mpeg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v1, 0x13

    goto/16 :goto_0

    :sswitch_5
    const-string/jumbo v0, "audio/iamf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v1, 0x12

    goto/16 :goto_0

    :sswitch_6
    const-string/jumbo v0, "audio/flac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_0

    :cond_7
    const/16 v1, 0x11

    goto/16 :goto_0

    :sswitch_7
    const-string/jumbo v0, "audio/evrc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v1, 0x10

    goto/16 :goto_0

    :sswitch_8
    const-string/jumbo v0, "audio/eac3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto/16 :goto_0

    :cond_9
    const/16 v1, 0xf

    goto/16 :goto_0

    :sswitch_9
    const-string/jumbo v0, "audio/3gpp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v1, 0xe

    goto/16 :goto_0

    :sswitch_a
    const-string/jumbo v0, "audio/raw"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v1, 0xd

    goto/16 :goto_0

    :sswitch_b
    const-string/jumbo v0, "audio/gsm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto/16 :goto_0

    :cond_c
    const/16 v1, 0xc

    goto/16 :goto_0

    :sswitch_c
    const-string/jumbo v0, "audio/dsd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto/16 :goto_0

    :cond_d
    const/16 v1, 0xb

    goto/16 :goto_0

    :sswitch_d
    const-string/jumbo v0, "audio/ape"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto/16 :goto_0

    :cond_e
    const/16 v1, 0xa

    goto/16 :goto_0

    :sswitch_e
    const-string/jumbo v0, "audio/ac4"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto/16 :goto_0

    :cond_f
    const/16 v1, 0x9

    goto/16 :goto_0

    :sswitch_f
    const-string/jumbo v0, "audio/ac3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    goto/16 :goto_0

    :cond_10
    const/16 v1, 0x8

    goto/16 :goto_0

    :sswitch_10
    const-string/jumbo v0, "audio/mp4a-latm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_0

    :cond_11
    const/4 v1, 0x7

    goto :goto_0

    :sswitch_11
    const-string/jumbo v0, "audio/mpeg-l2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_12

    goto :goto_0

    :cond_12
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_12
    const-string/jumbo v0, "audio/mpeg-l1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13

    goto :goto_0

    :cond_13
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_13
    const-string/jumbo v0, "audio/qcelp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_14

    goto :goto_0

    :cond_14
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_14
    const-string/jumbo v0, "audio/vorbis"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    goto :goto_0

    :cond_15
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_15
    const-string/jumbo v0, "audio/amr-wb"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_16

    goto :goto_0

    :cond_16
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_16
    const-string/jumbo v0, "audio/x-ms-wma"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    goto :goto_0

    :cond_17
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_17
    const-string/jumbo v0, "audio/eac3-joc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18

    goto :goto_0

    :cond_18
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    return-object p0

    :pswitch_0
    const-string/jumbo p0, "Opus"

    return-object p0

    :pswitch_1
    const-string/jumbo p0, "IAMF"

    return-object p0

    :pswitch_2
    const-string/jumbo p0, "FLAC"

    return-object p0

    :pswitch_3
    const-string/jumbo p0, "EVRC"

    return-object p0

    :pswitch_4
    const-string/jumbo p0, "PCM"

    return-object p0

    :pswitch_5
    const-string/jumbo p0, "GSM"

    return-object p0

    :pswitch_6
    const-string/jumbo p0, "DSD"

    return-object p0

    :pswitch_7
    const-string p0, "APE"

    return-object p0

    :pswitch_8
    const-string p0, "AC4"

    return-object p0

    :pswitch_9
    const-string p0, "DD(AC3)"

    return-object p0

    :pswitch_a
    const-string p0, "AAC"

    return-object p0

    :pswitch_b
    const-string/jumbo p0, "MP3"

    return-object p0

    :pswitch_c
    const-string/jumbo p0, "QCELP"

    return-object p0

    :pswitch_d
    const-string/jumbo p0, "Vorbis"

    return-object p0

    :pswitch_e
    const-string p0, "AMR"

    return-object p0

    :pswitch_f
    const-string/jumbo p0, "WMA"

    return-object p0

    :pswitch_10
    const-string p0, "DD+(EAC3)"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7e929daa -> :sswitch_17
        -0x7309cb4e -> :sswitch_16
        -0x5fc6f775 -> :sswitch_15
        -0x3bd43e14 -> :sswitch_14
        -0x23426e22 -> :sswitch_13
        -0x19cc8eac -> :sswitch_12
        -0x19cc8eab -> :sswitch_11
        -0x3313c2e -> :sswitch_10
        0xb269698 -> :sswitch_f
        0xb269699 -> :sswitch_e
        0xb26985d -> :sswitch_d
        0xb26a3fc -> :sswitch_c
        0xb26af48 -> :sswitch_b
        0xb26d66f -> :sswitch_a
        0x59976a2d -> :sswitch_9
        0x59ae0c65 -> :sswitch_8
        0x59ae5d3b -> :sswitch_7
        0x59aeaa01 -> :sswitch_6
        0x59afdf4a -> :sswitch_5
        0x59b1e81e -> :sswitch_4
        0x59b2d2d8 -> :sswitch_3
        0x6aaf44ce -> :sswitch_2
        0x71710385 -> :sswitch_1
        0x717677f9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_e
        :pswitch_10
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_b
        :pswitch_0
        :pswitch_4
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method

.method protected blacklist getCodecName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string/jumbo v0, "Unknown"

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const-string/jumbo v1, "video/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->getVideoCodecName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string/jumbo v1, "audio/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->getAudioCodecName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method protected blacklist getVideoCodecName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string/jumbo p0, "Unknown"

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string/jumbo v0, "video/x-vnd.on2.vp9"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v1, 0xf

    goto/16 :goto_0

    :sswitch_1
    const-string/jumbo v0, "video/x-vnd.on2.vp8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v1, 0xe

    goto/16 :goto_0

    :sswitch_2
    const-string/jumbo v0, "video/gif"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v1, 0xd

    goto/16 :goto_0

    :sswitch_3
    const-string/jumbo v0, "video/avc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v1, 0xc

    goto/16 :goto_0

    :sswitch_4
    const-string/jumbo v0, "video/apv"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v1, 0xb

    goto/16 :goto_0

    :sswitch_5
    const-string/jumbo v0, "video/mp4v-es"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v1, 0xa

    goto/16 :goto_0

    :sswitch_6
    const-string/jumbo v0, "video/sorenson"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_0

    :cond_7
    const/16 v1, 0x9

    goto/16 :goto_0

    :sswitch_7
    const-string/jumbo v0, "video/x-ms-wmv8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v1, 0x8

    goto/16 :goto_0

    :sswitch_8
    const-string/jumbo v0, "video/x-ms-wmv7"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_0

    :cond_9
    const/4 v1, 0x7

    goto :goto_0

    :sswitch_9
    const-string/jumbo v0, "video/x-ms-wmv3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_0

    :cond_a
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_a
    const-string/jumbo v0, "video/wvc1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_0

    :cond_b
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_b
    const-string/jumbo v0, "video/mp43"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_0

    :cond_c
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_c
    const-string/jumbo v0, "video/hevc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_0

    :cond_d
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_d
    const-string/jumbo v0, "video/av01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_0

    :cond_e
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_e
    const-string/jumbo v0, "video/3gpp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_0

    :cond_f
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_f
    const-string/jumbo v0, "video/x-ms-wmv"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_0

    :cond_10
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    return-object p0

    :pswitch_0
    const-string/jumbo p0, "VP9"

    return-object p0

    :pswitch_1
    const-string/jumbo p0, "VP8"

    return-object p0

    :pswitch_2
    const-string/jumbo p0, "GIF"

    return-object p0

    :pswitch_3
    const-string/jumbo p0, "H.264"

    return-object p0

    :pswitch_4
    const-string p0, "APV"

    return-object p0

    :pswitch_5
    const-string/jumbo p0, "MPEG4"

    return-object p0

    :pswitch_6
    const-string/jumbo p0, "WMV8"

    return-object p0

    :pswitch_7
    const-string/jumbo p0, "WMV7"

    return-object p0

    :pswitch_8
    const-string/jumbo p0, "VC1"

    return-object p0

    :pswitch_9
    const-string/jumbo p0, "MP43"

    return-object p0

    :pswitch_a
    const-string/jumbo p0, "H.265"

    return-object p0

    :pswitch_b
    const-string p0, "AV1"

    return-object p0

    :pswitch_c
    const-string/jumbo p0, "H.263"

    return-object p0

    :pswitch_d
    const-string/jumbo p0, "WMV"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x6d8f5a3e -> :sswitch_f
        -0x63306f58 -> :sswitch_e
        -0x631b55f6 -> :sswitch_d
        -0x63185e82 -> :sswitch_c
        -0x6315f78a -> :sswitch_b
        -0x63114f9f -> :sswitch_a
        -0x445bed4f -> :sswitch_9
        -0x445bed4b -> :sswitch_8
        -0x445bed4a -> :sswitch_7
        0x36467b87 -> :sswitch_6
        0x46cdc642 -> :sswitch_5
        0x4f623693 -> :sswitch_4
        0x4f62373a -> :sswitch_3
        0x4f624c30 -> :sswitch_2
        0x5f50bed8 -> :sswitch_1
        0x5f50bed9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_c
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected blacklist loadParams(Landroid/media/MediaMetadataRetriever;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method protected blacklist loadParams(Lcom/samsung/vekit/External/SMediaExtractor;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method protected blacklist loadTrackInfo(Lcom/samsung/vekit/External/SMediaExtractor;)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->mTrackInfos:Ljava/util/ArrayList;

    invoke-static {p1, p0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->getTrackInfo(Lcom/samsung/vekit/External/SMediaExtractor;Ljava/util/ArrayList;)Z

    move-result p0

    return p0
.end method

.method protected blacklist parseFloat(Ljava/lang/String;)F
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p1

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method protected blacklist parseInt(Ljava/lang/String;)I
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p1

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method protected blacklist parseInts([Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected blacklist parseLong(Ljava/lang/String;)J
    .locals 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    return-wide v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    move-exception p1

    iget-object p0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-wide v1
.end method

.method protected blacklist retrieveFromMediaExtractor(Ljava/io/FileDescriptor;)Z
    .locals 6

    const-wide/16 v2, 0x0

    const-wide v4, 0x7ffffffffffffffL

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->retrieveFromMediaExtractor(Ljava/io/FileDescriptor;JJ)Z

    move-result p0

    return p0
.end method

.method protected blacklist retrieveFromMediaExtractor(Ljava/io/FileDescriptor;JJ)Z
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual/range {p0 .. p5}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->createMediaExtractor(Ljava/io/FileDescriptor;JJ)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p1

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->loadParams(Lcom/samsung/vekit/External/SMediaExtractor;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->loadTrackInfo(Lcom/samsung/vekit/External/SMediaExtractor;)Z

    move-result p2

    :cond_1
    invoke-virtual {p1}, Lcom/samsung/vekit/External/SMediaExtractor;->release()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p2

    :catch_0
    return v0
.end method

.method protected blacklist retrieveFromMediaExtractor(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->createMediaExtractor(Ljava/lang/String;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p1

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->loadParams(Lcom/samsung/vekit/External/SMediaExtractor;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->loadTrackInfo(Lcom/samsung/vekit/External/SMediaExtractor;)Z

    move-result v1

    :cond_1
    invoke-virtual {p1}, Lcom/samsung/vekit/External/SMediaExtractor;->release()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    return v0
.end method

.method protected blacklist retrieveFromMetadataRetriever(Ljava/io/FileDescriptor;JJ)Z
    .locals 0

    invoke-static {p1, p2, p3, p4, p5}, Lcom/samsung/vekit/ContentExtractor/Helper/MetadataRetrieverHelper;->create(Ljava/io/FileDescriptor;JJ)Landroid/media/MediaMetadataRetriever;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->loadParams(Landroid/media/MediaMetadataRetriever;)Z

    move-result p0

    invoke-static {p1}, Lcom/samsung/vekit/ContentExtractor/Helper/MetadataRetrieverHelper;->release(Landroid/media/MediaMetadataRetriever;)V

    return p0
.end method

.method protected blacklist retrieveFromMetadataRetriever(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p1}, Lcom/samsung/vekit/ContentExtractor/Helper/MetadataRetrieverHelper;->create(Ljava/lang/String;)Landroid/media/MediaMetadataRetriever;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->loadParams(Landroid/media/MediaMetadataRetriever;)Z

    move-result p0

    invoke-static {p1}, Lcom/samsung/vekit/ContentExtractor/Helper/MetadataRetrieverHelper;->release(Landroid/media/MediaMetadataRetriever;)V

    return p0
.end method
