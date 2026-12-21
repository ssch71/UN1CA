.class public interface abstract Lcom/samsung/vekit/Control/VEMediaPlayer$InitializationListener;
.super Ljava/lang/Object;
.source "VEMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/vekit/Control/VEMediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "InitializationListener"
.end annotation


# virtual methods
.method public abstract blacklist onError(Ljava/lang/Exception;)V
.end method

.method public abstract blacklist onInitCompleted(Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/vekit/ContentExtractor/Parameter/MediaTrackInfo;",
            ">;)V"
        }
    .end annotation
.end method
