.class public final Lcom/samsung/vekit/Common/Object/TimedTextInfo$Style;
.super Ljava/lang/Object;
.source "TimedTextInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Common/Object/TimedTextInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Style"
.end annotation


# instance fields
.field public final blacklist colorRGBA:I

.field public final blacklist endChar:I

.field public final blacklist fontID:I

.field public final blacklist fontSize:I

.field public final blacklist isBold:Z

.field public final blacklist isItalic:Z

.field public final blacklist isUnderlined:Z

.field public final blacklist startChar:I


# direct methods
.method public constructor blacklist <init>(IIIZZZII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$Style;->startChar:I

    iput p2, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$Style;->endChar:I

    iput p3, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$Style;->fontID:I

    iput-boolean p4, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$Style;->isBold:Z

    iput-boolean p5, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$Style;->isItalic:Z

    iput-boolean p6, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$Style;->isUnderlined:Z

    iput p7, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$Style;->fontSize:I

    iput p8, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$Style;->colorRGBA:I

    return-void
.end method
