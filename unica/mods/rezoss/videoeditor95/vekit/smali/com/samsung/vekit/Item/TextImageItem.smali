.class public Lcom/samsung/vekit/Item/TextImageItem;
.super Lcom/samsung/vekit/Item/Item;
.source "TextImageItem.java"


# instance fields
.field private blacklist opacity:F

.field private blacklist text:Ljava/lang/String;

.field private blacklist textOption:Lcom/samsung/vekit/Common/Object/TextOption;

.field private blacklist textOptionMode:Lcom/samsung/vekit/Common/Type/TextOptionMode;


# direct methods
.method public constructor blacklist <init>(Lcom/samsung/vekit/Common/VEContext;ILjava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/ItemType;->TEXT_IMAGE:Lcom/samsung/vekit/Common/Type/ItemType;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/samsung/vekit/Item/Item;-><init>(Lcom/samsung/vekit/Common/VEContext;Lcom/samsung/vekit/Common/Type/ItemType;ILjava/lang/String;)V

    const-string p1, ""

    iput-object p1, p0, Lcom/samsung/vekit/Item/TextImageItem;->text:Ljava/lang/String;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/samsung/vekit/Item/TextImageItem;->opacity:F

    sget-object p1, Lcom/samsung/vekit/Common/Type/TextOptionMode;->LOCAL:Lcom/samsung/vekit/Common/Type/TextOptionMode;

    iput-object p1, p0, Lcom/samsung/vekit/Item/TextImageItem;->textOptionMode:Lcom/samsung/vekit/Common/Type/TextOptionMode;

    return-void
.end method


# virtual methods
.method public blacklist checkValidContent(Lcom/samsung/vekit/Content/Content;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/samsung/vekit/Content/Content;->getContentType()Lcom/samsung/vekit/Common/Type/ContentType;

    move-result-object p0

    sget-object p1, Lcom/samsung/vekit/Common/Type/ContentType;->IMAGE:Lcom/samsung/vekit/Common/Type/ContentType;

    if-ne p0, p1, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string/jumbo p1, "isInvalidElement : please set image(content)."

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getOpacity()F
    .locals 0

    iget p0, p0, Lcom/samsung/vekit/Item/TextImageItem;->opacity:F

    return p0
.end method

.method public blacklist getText()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/TextImageItem;->text:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getTextOption()Lcom/samsung/vekit/Common/Object/TextOption;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/TextImageItem;->textOption:Lcom/samsung/vekit/Common/Object/TextOption;

    return-object p0
.end method

.method public blacklist getTextOptionMode()Lcom/samsung/vekit/Common/Type/TextOptionMode;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Item/TextImageItem;->textOptionMode:Lcom/samsung/vekit/Common/Type/TextOptionMode;

    return-object p0
.end method

.method public blacklist setContent(Lcom/samsung/vekit/Content/Content;)V
    .locals 1

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/samsung/vekit/Item/TextImageItem;->checkValidContent(Lcom/samsung/vekit/Content/Content;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    invoke-super {p0, p1}, Lcom/samsung/vekit/Item/Item;->setContent(Lcom/samsung/vekit/Content/Content;)V

    return-void

    :catch_0
    move-exception p1

    iget-object p0, p0, Lcom/samsung/vekit/Item/TextImageItem;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "setContent: "

    invoke-static {p0, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public blacklist setOpacity(F)V
    .locals 0

    iput p1, p0, Lcom/samsung/vekit/Item/TextImageItem;->opacity:F

    return-void
.end method

.method public blacklist setText(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/TextImageItem;->text:Ljava/lang/String;

    return-void
.end method

.method public blacklist setTextOption(Lcom/samsung/vekit/Common/Object/TextOption;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/TextImageItem;->textOption:Lcom/samsung/vekit/Common/Object/TextOption;

    return-void
.end method

.method public blacklist setTextOptionMode(Lcom/samsung/vekit/Common/Type/TextOptionMode;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Item/TextImageItem;->textOptionMode:Lcom/samsung/vekit/Common/Type/TextOptionMode;

    return-void
.end method
