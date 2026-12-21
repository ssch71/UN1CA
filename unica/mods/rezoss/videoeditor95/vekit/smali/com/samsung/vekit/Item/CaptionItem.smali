.class public Lcom/samsung/vekit/Item/CaptionItem;
.super Lcom/samsung/vekit/Item/Item;
.source "CaptionItem.java"


# instance fields
.field private blacklist captionRenderType:Lcom/samsung/vekit/Common/Type/CaptionRenderType;

.field private blacklist captionTrackType:Lcom/samsung/vekit/Common/Type/CaptionTrackType;

.field protected blacklist endContentTime:J

.field private blacklist isEndContentTimeSet:Z

.field private blacklist language:Ljava/lang/String;

.field protected blacklist startContentTime:J

.field private blacklist subtitleDataListener:Lcom/samsung/vekit/Listener/SubtitleDataListener;

.field private blacklist text:Ljava/lang/String;

.field private blacklist textOption:Lcom/samsung/vekit/Common/Object/TextOption;

.field private blacklist textOptionMode:Lcom/samsung/vekit/Common/Type/TextOptionMode;

.field private blacklist timedTextListener:Lcom/samsung/vekit/Listener/TimedTextListener;

.field private blacklist trackId:I


# direct methods
.method public constructor blacklist <init>(Lcom/samsung/vekit/Common/VEContext;ILjava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/ItemType;->CAPTION:Lcom/samsung/vekit/Common/Type/ItemType;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/samsung/vekit/Item/Item;-><init>(Lcom/samsung/vekit/Common/VEContext;Lcom/samsung/vekit/Common/Type/ItemType;ILjava/lang/String;)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->trackId:I

    const-string p1, ""

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->text:Ljava/lang/String;

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->language:Ljava/lang/String;

    sget-object p1, Lcom/samsung/vekit/Common/Type/TextOptionMode;->LOCAL:Lcom/samsung/vekit/Common/Type/TextOptionMode;

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->textOptionMode:Lcom/samsung/vekit/Common/Type/TextOptionMode;

    sget-object p1, Lcom/samsung/vekit/Common/Type/CaptionRenderType;->EXTERNAL:Lcom/samsung/vekit/Common/Type/CaptionRenderType;

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->captionRenderType:Lcom/samsung/vekit/Common/Type/CaptionRenderType;

    sget-object p1, Lcom/samsung/vekit/Common/Type/CaptionTrackType;->UNKNOWN:Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->captionTrackType:Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    return-void
.end method

.method private blacklist syncEndContentTime()V
    .locals 4

    iget-boolean v0, p0, Lcom/samsung/vekit/Item/CaptionItem;->isEndContentTimeSet:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/samsung/vekit/Item/CaptionItem;->startContentTime:J

    iget-wide v2, p0, Lcom/samsung/vekit/Item/CaptionItem;->duration:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/samsung/vekit/Item/CaptionItem;->endContentTime:J

    :cond_0
    return-void
.end method


# virtual methods
.method public blacklist getCaptionRenderType()Lcom/samsung/vekit/Common/Type/CaptionRenderType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/CaptionItem;->captionRenderType:Lcom/samsung/vekit/Common/Type/CaptionRenderType;

    return-object p0
.end method

.method public blacklist getCaptionTrackType()Lcom/samsung/vekit/Common/Type/CaptionTrackType;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/CaptionItem;->captionTrackType:Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    return-object p0
.end method

.method public blacklist getEndContentTime()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Item/CaptionItem;->endContentTime:J

    return-wide v0
.end method

.method public blacklist getLanguage()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/CaptionItem;->language:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getStartContentTime()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/vekit/Item/CaptionItem;->startContentTime:J

    return-wide v0
.end method

.method public blacklist getSubtitleDataListener()Lcom/samsung/vekit/Listener/SubtitleDataListener;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/CaptionItem;->subtitleDataListener:Lcom/samsung/vekit/Listener/SubtitleDataListener;

    return-object p0
.end method

.method public blacklist getText()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/CaptionItem;->text:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getTextOption()Lcom/samsung/vekit/Common/Object/TextOption;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/CaptionItem;->textOption:Lcom/samsung/vekit/Common/Object/TextOption;

    return-object p0
.end method

.method public blacklist getTextOptionMode()Lcom/samsung/vekit/Common/Type/TextOptionMode;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/CaptionItem;->textOptionMode:Lcom/samsung/vekit/Common/Type/TextOptionMode;

    return-object p0
.end method

.method public blacklist getTimedTextListener()Lcom/samsung/vekit/Listener/TimedTextListener;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/CaptionItem;->timedTextListener:Lcom/samsung/vekit/Listener/TimedTextListener;

    return-object p0
.end method

.method public blacklist getTrackId()I
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Item/CaptionItem;->trackId:I

    return p0
.end method

.method public blacklist setCaptionRenderType(Lcom/samsung/vekit/Common/Type/CaptionRenderType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->captionRenderType:Lcom/samsung/vekit/Common/Type/CaptionRenderType;

    return-void
.end method

.method public blacklist setCaptionTrackType(Lcom/samsung/vekit/Common/Type/CaptionTrackType;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->captionTrackType:Lcom/samsung/vekit/Common/Type/CaptionTrackType;

    return-void
.end method

.method public blacklist setDuration(J)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/samsung/vekit/Item/Item;->setDuration(J)V

    invoke-direct {p0}, Lcom/samsung/vekit/Item/CaptionItem;->syncEndContentTime()V

    return-void
.end method

.method public blacklist setEndContentTime(J)V
    .locals 2

    iput-wide p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->endContentTime:J

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->isEndContentTimeSet:Z

    invoke-direct {p0}, Lcom/samsung/vekit/Item/CaptionItem;->syncEndContentTime()V

    return-void
.end method

.method public blacklist setLanguage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->language:Ljava/lang/String;

    return-void
.end method

.method public blacklist setStartContentTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->startContentTime:J

    invoke-direct {p0}, Lcom/samsung/vekit/Item/CaptionItem;->syncEndContentTime()V

    return-void
.end method

.method public blacklist setSubtitleDataListener(Lcom/samsung/vekit/Listener/SubtitleDataListener;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->subtitleDataListener:Lcom/samsung/vekit/Listener/SubtitleDataListener;

    return-void
.end method

.method public blacklist setText(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->text:Ljava/lang/String;

    return-void
.end method

.method public blacklist setTextOption(Lcom/samsung/vekit/Common/Object/TextOption;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->textOption:Lcom/samsung/vekit/Common/Object/TextOption;

    return-void
.end method

.method public blacklist setTextOptionMode(Lcom/samsung/vekit/Common/Type/TextOptionMode;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->textOptionMode:Lcom/samsung/vekit/Common/Type/TextOptionMode;

    return-void
.end method

.method public blacklist setTimedTextListener(Lcom/samsung/vekit/Listener/TimedTextListener;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->timedTextListener:Lcom/samsung/vekit/Listener/TimedTextListener;

    return-void
.end method

.method public blacklist setTrackId(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Item/CaptionItem;->trackId:I

    return-void
.end method
