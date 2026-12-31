.class public final Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;
.super Ljava/lang/Object;

# UN1CA: a HIDL face HAL does not draw into the surface of the enrollment screen, it sends NV21 frames instead.
# The app has no code for those anymore. Draw them into the preview, the way the app did on One UI 8 and older.

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final sBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static final sPool:Ljava/util/concurrent/ExecutorService;


# instance fields
.field public final mFd:Landroid/os/ParcelFileDescriptor;

.field public final mHeight:I

.field public final mOrientation:I

.field public final mView:Landroid/view/TextureView;

.field public final mWidth:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->sBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->sPool:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>(Landroid/view/TextureView;Landroid/os/ParcelFileDescriptor;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mView:Landroid/view/TextureView;

    iput-object p2, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mFd:Landroid/os/ParcelFileDescriptor;

    iput p3, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mWidth:I

    iput p4, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mHeight:I

    iput p5, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mOrientation:I

    return-void
.end method

.method public static onFrame(Landroid/view/TextureView;IIILandroid/os/Bundle;)V
    .locals 6

    if-eqz p4, :cond_0

    const-string v0, "memoryfile_descriptor"

    invoke-virtual {p4, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    if-eqz v2, :cond_0

    if-eqz p0, :cond_1

    if-lez p1, :cond_1

    if-lez p2, :cond_1

    # Drop the frame if the last one is not on the screen yet
    sget-object v0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->sBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;-><init>(Landroid/view/TextureView;Landroid/os/ParcelFileDescriptor;III)V

    sget-object v1, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->sPool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void

    :cond_1
    :try_start_0
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public final draw()V
    .locals 11

    iget v0, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mWidth:I

    iget v1, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mHeight:I

    # NV21: 12 bits for a pixel
    mul-int v2, v0, v1

    mul-int/lit8 v2, v2, 0x3

    div-int/lit8 v2, v2, 0x2

    new-array v3, v2, [B

    iget-object v4, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mFd:Landroid/os/ParcelFileDescriptor;

    const-wide/16 v5, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/os/ParcelFileDescriptor;->seekTo(J)J

    new-instance v5, Ljava/io/FileInputStream;

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    sub-int v6, v2, v4

    invoke-virtual {v5, v3, v4, v6}, Ljava/io/FileInputStream;->read([BII)I

    move-result v6

    if-lez v6, :cond_4

    add-int/2addr v4, v6

    goto :goto_0

    :cond_0
    move v5, v0

    move v6, v1

    new-instance v2, Landroid/graphics/YuvImage;

    const/16 v4, 0x11

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Landroid/graphics/YuvImage;-><init>([BIII[I)V

    new-instance v3, Landroid/graphics/Rect;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v6, 0x5a

    invoke-virtual {v2, v3, v6, v5}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    array-length v3, v2

    invoke-static {v2, v4, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v3, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mView:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v4

    if-eqz v4, :cond_4

    :try_start_0
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    # Turn it around its center, then mirror it
    int-to-float v6, v0

    int-to-float v7, v1

    const/high16 v8, -0x41000000    # -0.5f

    mul-float v9, v6, v8

    mul-float v10, v7, v8

    invoke-virtual {v5, v9, v10}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget v8, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mOrientation:I

    int-to-float v9, v8

    invoke-virtual {v5, v9}, Landroid/graphics/Matrix;->postRotate(F)Z

    rem-int/lit16 v8, v8, 0xb4

    if-eqz v8, :cond_1

    move v8, v6

    move v6, v7

    move v7, v8

    # The view stretches 4:3 back to its real shape, so fill all of the buffer
    :cond_1
    invoke-virtual {v4}, Landroid/graphics/Canvas;->getWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v4}, Landroid/graphics/Canvas;->getHeight()I

    move-result v9

    int-to-float v9, v9

    div-float v6, v8, v6

    neg-float v6, v6

    div-float v7, v9, v7

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v8, v10

    mul-float/2addr v9, v10

    invoke-virtual {v5, v8, v9}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    new-instance v6, Landroid/graphics/Paint;

    const/4 v7, 0x2

    invoke-direct {v6, v7}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v4, v2, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v3, v4}, Landroid/view/TextureView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_4
    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v3, v4}, Landroid/view/TextureView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    throw v0
.end method

.method public final run()V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->draw()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "UnicaFacePreview"

    const-string v2, "Failed to draw the preview"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->mFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    sget-object v0, Lcom/samsung/android/biometrics/app/setting/face/UnicaFacePreview;->sBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
