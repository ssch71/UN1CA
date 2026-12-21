.class public Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;
.super Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;
.source "CaptionInfoRetriever.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "CaptionInfoRetriever"


# instance fields
.field private final blacklist params:Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;


# direct methods
.method public constructor blacklist <init>(Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;->params:Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;-><init>()V

    iput-object p1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;->params:Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;

    iput-object p2, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/ContentInfoRetriever;->mTrackInfos:Ljava/util/ArrayList;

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

    move-object p0, p1

    move-wide p1, p2

    move-wide p3, p4

    sget-object p5, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_SUBTITLE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-static/range {p0 .. p5}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/io/FileDescriptor;JJLcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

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

    sget-object p0, Lcom/samsung/vekit/External/SMediaExtractor$Flag;->REQUEST_SUBTITLE:Lcom/samsung/vekit/External/SMediaExtractor$Flag;

    invoke-static {p1, p0}, Lcom/samsung/vekit/ContentExtractor/Helper/MediaExtractorHelper;->create(Ljava/lang/String;Lcom/samsung/vekit/External/SMediaExtractor$Flag;)Lcom/samsung/vekit/External/SMediaExtractor;

    move-result-object p0

    return-object p0
.end method

.method public blacklist execute()Z
    .locals 8

    iget-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;->params:Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFilePath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;->params:Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;

    if-nez v0, :cond_0

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFd()Ljava/io/FileDescriptor;

    move-result-object v3

    iget-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;->params:Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFileOffset()J

    move-result-wide v4

    iget-object v0, p0, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;->params:Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;

    invoke-virtual {v0}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFileLength()J

    move-result-wide v6

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;->retrieveFromMediaExtractor(Ljava/io/FileDescriptor;JJ)Z

    move-result p0

    return p0

    :cond_0
    move-object v2, p0

    invoke-virtual {v1}, Lcom/samsung/vekit/ContentExtractor/Parameter/CaptionParams;->getFilePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/samsung/vekit/ContentExtractor/Retriever/CaptionInfoRetriever;->retrieveFromMediaExtractor(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
