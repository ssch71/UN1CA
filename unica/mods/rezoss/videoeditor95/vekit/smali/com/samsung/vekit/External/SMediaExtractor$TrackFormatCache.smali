.class final Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;
.super Ljava/lang/Object;
.source "SMediaExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/External/SMediaExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TrackFormatCache"
.end annotation


# instance fields
.field private final blacklist format:Lcom/samsung/vekit/External/SMediaFormat;

.field private final blacklist index:I


# direct methods
.method constructor blacklist <init>(ILcom/samsung/vekit/External/SMediaFormat;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;->index:I

    iput-object p2, p0, Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;->format:Lcom/samsung/vekit/External/SMediaFormat;

    return-void
.end method

.method static synthetic blacklist access$000(Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;)I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;->index:I

    return p0
.end method

.method static synthetic blacklist access$100(Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;)Lcom/samsung/vekit/External/SMediaFormat;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/External/SMediaExtractor$TrackFormatCache;->format:Lcom/samsung/vekit/External/SMediaFormat;

    return-object p0
.end method
