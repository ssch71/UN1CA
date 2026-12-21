.class public Lcom/samsung/vekit/Layer/CaptionLayer;
.super Lcom/samsung/vekit/Layer/Layer;
.source "CaptionLayer.java"


# instance fields
.field private blacklist textOption:Lcom/samsung/vekit/Common/Object/TextOption;


# direct methods
.method public constructor blacklist <init>(Lcom/samsung/vekit/Common/VEContext;ILjava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/samsung/vekit/Common/Type/LayerType;->CAPTION:Lcom/samsung/vekit/Common/Type/LayerType;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/samsung/vekit/Layer/Layer;-><init>(Lcom/samsung/vekit/Common/VEContext;Lcom/samsung/vekit/Common/Type/LayerType;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public blacklist getTextOption()Lcom/samsung/vekit/Common/Object/TextOption;
    .locals 0

    iget-object p0, p0, Lcom/samsung/vekit/Layer/CaptionLayer;->textOption:Lcom/samsung/vekit/Common/Object/TextOption;

    return-object p0
.end method

.method public blacklist setTextOption(Lcom/samsung/vekit/Common/Object/TextOption;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/vekit/Layer/CaptionLayer;->textOption:Lcom/samsung/vekit/Common/Object/TextOption;

    return-void
.end method
