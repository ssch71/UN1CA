.class public final Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;
.super Ljava/lang/Object;
.source "SlowFastRegionBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "SlowFastRegionBuilder"


# direct methods
.method private constructor blacklist <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist apply(Lcom/samsung/vekit/Item/VideoItem;Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;)Z
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getRecordingMode()Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isNormalSlow()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isFast()Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->getContent()Lcom/samsung/vekit/Content/Content;

    move-result-object v3

    instance-of v4, v3, Lcom/samsung/vekit/Content/Video;

    const-string/jumbo v5, "SlowFastRegionBuilder"

    if-nez v4, :cond_2

    const-string/jumbo v0, "content is not a Video. skip slow/fast region setup"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getSlowVideoInfo()Lcom/samsung/vekit/Common/Object/SlowVideoInfo;

    move-result-object v4

    const/4 v6, 0x1

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lcom/samsung/vekit/Common/Object/SlowVideoInfo;->getCaptureFramerate()I

    move-result v7

    const/16 v8, 0x78

    if-ne v7, v8, :cond_3

    move v7, v6

    goto :goto_0

    :cond_3
    move v7, v1

    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getSlowFastSefSpeedRegionInfo()Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v9

    invoke-static {v8, v9, v10, v2, v7}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;->parseSefRegions(Ljava/lang/String;JLcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;Z)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v8

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getFrameRate()I

    move-result v10

    invoke-static {v8, v9, v2, v10, v7}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;->buildDefaultRegions(JLcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;IZ)Ljava/util/List;

    move-result-object v8

    :cond_4
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    const-string/jumbo v0, "no speed region available. skip slow/fast region setup"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_5
    check-cast v3, Lcom/samsung/vekit/Content/Video;

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->getValueIn()I

    move-result v1

    invoke-virtual {v3, v1}, Lcom/samsung/vekit/Content/Video;->setRecordingMode(I)V

    invoke-virtual {v2}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isNormalSlow()Z

    move-result v1

    invoke-virtual {v3, v1}, Lcom/samsung/vekit/Content/Video;->setSlowMotion(Z)V

    if-eqz v4, :cond_6

    invoke-virtual {v3, v4}, Lcom/samsung/vekit/Content/Video;->setSlowVideoInfo(Lcom/samsung/vekit/Common/Object/SlowVideoInfo;)V

    :cond_6
    invoke-virtual {v3}, Lcom/samsung/vekit/Content/Video;->update()V

    invoke-virtual {v0}, Lcom/samsung/vekit/Item/VideoItem;->clearRegions()Lcom/samsung/vekit/Item/VideoItem;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "speed region table (recordingMode : "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, 0x0

    move-wide v7, v2

    move v4, v6

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;

    new-instance v10, Lcom/samsung/vekit/Common/Object/Region;

    invoke-static {v9}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->access$000(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)I

    move-result v11

    int-to-long v11, v11

    invoke-static {v9}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->access$100(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)I

    move-result v13

    int-to-long v13, v13

    invoke-static {v9}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->access$200(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)F

    move-result v15

    const/16 v16, 0x0

    invoke-direct/range {v10 .. v16}, Lcom/samsung/vekit/Common/Object/Region;-><init>(JJFZ)V

    invoke-virtual {v0, v10}, Lcom/samsung/vekit/Item/VideoItem;->addRegion(Lcom/samsung/vekit/Common/Object/Region;)Lcom/samsung/vekit/Item/VideoItem;

    invoke-static {v9}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->access$100(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)I

    move-result v10

    invoke-static {v9}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->access$000(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)I

    move-result v11

    sub-int/2addr v10, v11

    int-to-float v10, v10

    invoke-static {v9}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->access$200(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)F

    move-result v11

    div-float/2addr v10, v11

    float-to-long v10, v10

    add-long/2addr v7, v10

    new-instance v10, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "["

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v11, v4, 0x1

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "] "

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->access$000(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)I

    move-result v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ~ "

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->access$100(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)I

    move-result v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;->access$200(Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;)F

    move-result v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v4, v11

    goto :goto_1

    :cond_7
    invoke-virtual {v0, v2, v3}, Lcom/samsung/vekit/Item/VideoItem;->setStartContentTime(J)V

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/samsung/vekit/Item/VideoItem;->setEndContentTime(J)V

    invoke-virtual {v0, v7, v8}, Lcom/samsung/vekit/Item/VideoItem;->setDuration(J)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "content duration : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/vekit/ContentExtractor/Parameter/VideoParams;->getDuration()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", playback duration : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_8
    :goto_2
    return v1
.end method

.method private static blacklist buildDefaultRegions(JLcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;IZ)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;",
            "IZ)",
            "Ljava/util/List<",
            "Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-gtz v1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isFast()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    const/4 p3, 0x7

    goto :goto_0

    :cond_1
    invoke-virtual {p2, p3}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlowV2_120(I)Z

    move-result p3

    if-eqz p3, :cond_2

    const/4 p3, 0x3

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlow()Z

    move-result p3

    if-eqz p3, :cond_3

    const/4 p3, 0x4

    goto :goto_0

    :cond_3
    move p3, v2

    :goto_0
    invoke-virtual {p2}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlowV2()Z

    move-result p2

    invoke-static {v2, p2, p4}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;->getSpeedRate(IZZ)F

    move-result v1

    new-instance v2, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;

    long-to-int p0, p0

    div-int/lit8 p1, p0, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v2, v3, p1, v1, v4}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;-><init>(IIFLcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$1;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;

    mul-int/lit8 v3, p0, 0x4

    div-int/lit8 v3, v3, 0x5

    invoke-static {p3, p2, p4}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;->getSpeedRate(IZZ)F

    move-result p2

    invoke-direct {v2, p1, v3, p2, v4}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;-><init>(IIFLcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$1;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance p1, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;

    invoke-direct {p1, v3, p0, v1, v4}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;-><init>(IIFLcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$1;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string/jumbo p0, "SlowFastRegionBuilder"

    const-string/jumbo p1, "no SEF data. use default speed region"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private static blacklist getSpeedRate(IZZ)F
    .locals 4

    if-eqz p2, :cond_0

    const/4 p2, 0x2

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x40000000    # 2.0f

    packed-switch p0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "Invalid speedIndex: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    const/high16 p0, 0x42000000    # 32.0f

    return p0

    :pswitch_1
    const/high16 p0, 0x41800000    # 16.0f

    return p0

    :pswitch_2
    return v1

    :pswitch_3
    return v2

    :pswitch_4
    return v3

    :pswitch_5
    if-eqz p1, :cond_1

    int-to-float p0, p2

    div-float/2addr v0, p0

    return v0

    :cond_1
    const/high16 p0, 0x3e000000    # 0.125f

    return p0

    :pswitch_6
    if-eqz p1, :cond_2

    int-to-float p0, p2

    div-float/2addr v3, p0

    return v3

    :cond_2
    const/high16 p0, 0x3e800000    # 0.25f

    return p0

    :pswitch_7
    if-eqz p1, :cond_3

    int-to-float p0, p2

    div-float/2addr v2, p0

    return v2

    :cond_3
    const/high16 p0, 0x3f000000    # 0.5f

    return p0

    :pswitch_8
    if-eqz p1, :cond_4

    int-to-float p0, p2

    div-float/2addr v1, p0

    return v1

    :cond_4
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static blacklist parseSefRegions(Ljava/lang/String;JLcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;Z)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move/from16 v3, p4

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const-string/jumbo v5, "SlowFastRegionBuilder"

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual/range {p3 .. p3}, Lcom/samsung/vekit/ContentExtractor/Parameter/RecordingModeTable;->isSlowV2()Z

    move-result v6

    :try_start_0
    const-string/jumbo v7, "\\*"

    invoke-virtual {v0, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v7, v0

    const/4 v8, 0x0

    move v9, v8

    move v10, v9

    :goto_0
    const/4 v12, 0x1

    if-ge v9, v7, :cond_4

    aget-object v13, v0, v9

    const-string v14, ":"

    invoke-virtual {v13, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    aget-object v15, v14, v8

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    aget-object v16, v14, v12

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/16 v16, 0x2

    aget-object v14, v14, v16

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    if-le v15, v10, :cond_1

    new-instance v11, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;

    invoke-static {v12, v6, v3}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;->getSpeedRate(IZZ)F

    move-result v12

    move-object/from16 v16, v0

    const/4 v0, 0x0

    invoke-direct {v11, v10, v15, v12, v0}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;-><init>(IIFLcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$1;)V

    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    move-object/from16 v16, v0

    :goto_1
    if-ne v15, v8, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "abnormal SEF region : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v4}, Ljava/util/List;->clear()V

    return-object v4

    :cond_2
    if-le v8, v15, :cond_3

    new-instance v0, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;

    invoke-static {v14, v6, v3}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;->getSpeedRate(IZZ)F

    move-result v10

    const/4 v11, 0x0

    invoke-direct {v0, v15, v8, v10, v11}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;-><init>(IIFLcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$1;)V

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move v10, v8

    :cond_3
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, v16

    const/4 v8, 0x0

    goto :goto_0

    :cond_4
    int-to-long v7, v10

    cmp-long v0, v7, v1

    if-gez v0, :cond_5

    new-instance v0, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;

    long-to-int v1, v1

    invoke-static {v12, v6, v3}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder;->getSpeedRate(IZZ)F

    move-result v2

    const/4 v11, 0x0

    invoke-direct {v0, v10, v1, v2, v11}, Lcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$SpeedRegion;-><init>(IIFLcom/samsung/vekit/Common/Util/SlowFastRegionBuilder$1;)V

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    return-object v4

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "failed to parse SEF speed region : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v4}, Ljava/util/List;->clear()V

    return-object v4

    :cond_6
    :goto_2
    const-string/jumbo v0, "no SEF speed region info"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v4
.end method
