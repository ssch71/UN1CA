.class public final Lcom/samsung/vekit/Common/Object/TimedTextInfo$CharPos;
.super Ljava/lang/Object;
.source "TimedTextInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Common/Object/TimedTextInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CharPos"
.end annotation


# instance fields
.field public final blacklist endChar:I

.field public final blacklist startChar:I


# direct methods
.method public constructor blacklist <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$CharPos;->startChar:I

    iput p2, p0, Lcom/samsung/vekit/Common/Object/TimedTextInfo$CharPos;->endChar:I

    return-void
.end method
