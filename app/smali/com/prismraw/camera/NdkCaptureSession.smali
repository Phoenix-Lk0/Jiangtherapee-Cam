.class final Lcom/prismraw/camera/NdkCaptureSession;
.super Ljava/lang/Object;
.source "NdkCaptureSession.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/prismraw/camera/NdkCaptureSession$Listener;,
        Lcom/prismraw/camera/NdkCaptureSession$Geometry;,
        Lcom/prismraw/camera/NdkCaptureSession$Frame;
    }
.end annotation


# instance fields
.field private handle:J

.field private final listener:Lcom/prismraw/camera/NdkCaptureSession$Listener;

.field private final worker:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/os/Handler;Lcom/prismraw/camera/NdkCaptureSession$Listener;)V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    iput-object p1, p0, Lcom/prismraw/camera/NdkCaptureSession;->worker:Landroid/os/Handler;

    .line 88
    iput-object p2, p0, Lcom/prismraw/camera/NdkCaptureSession;->listener:Lcom/prismraw/camera/NdkCaptureSession$Listener;

    .line 89
    return-void
.end method

.method private assertWorker()V
    .locals 2

    .line 129
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/NdkCaptureSession;->worker:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 130
    return-void

    .line 129
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "NDK camera worker required"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static native closeNative(J)V
.end method

.method private onError(IJ)V
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/prismraw/camera/NdkCaptureSession;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda2;-><init>(Lcom/prismraw/camera/NdkCaptureSession;IJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 156
    return-void
.end method

.method private onFrame(JJJJIIFLjava/lang/String;Z[F[I[FII[I[I[IFF[F[F[J[F[FJ)V
    .locals 23

    move-object/from16 v0, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v14, p13

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    move-object/from16 v17, p16

    move/from16 v18, p17

    move/from16 v19, p18

    move-object/from16 v20, p19

    move-object/from16 v21, p20

    .line 138
    new-instance v1, Lcom/prismraw/camera/NdkCaptureSession$Geometry;

    move-object/from16 v22, v1

    move-object/from16 p1, v1

    move-object/from16 p2, p21

    move/from16 p3, p22

    move/from16 p4, p23

    move-object/from16 p5, p24

    move-object/from16 p6, p25

    move-object/from16 p7, p26

    move-object/from16 p8, p27

    move-object/from16 p9, p28

    invoke-direct/range {p1 .. p9}, Lcom/prismraw/camera/NdkCaptureSession$Geometry;-><init>([IFF[F[F[J[F[F)V

    .line 139
    new-instance v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;

    move-object/from16 p1, v1

    invoke-direct/range {v1 .. v22}, Lcom/prismraw/camera/NdkCaptureSession$Frame;-><init>(JJJJIIFLjava/lang/String;Z[F[I[FII[I[ILcom/prismraw/camera/NdkCaptureSession$Geometry;)V

    .line 142
    iget-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession;->worker:Landroid/os/Handler;

    new-instance v2, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda0;

    move-object/from16 v5, p1

    move-wide/from16 v3, p29

    invoke-direct {v2, v0, v3, v4, v5}, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda0;-><init>(Lcom/prismraw/camera/NdkCaptureSession;JLcom/prismraw/camera/NdkCaptureSession$Frame;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 143
    return-void
.end method

.method private onPreview(JJJIFIIII[I[F[F)V
    .locals 20

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    .line 148
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/prismraw/camera/NdkCaptureSession;->worker:Landroid/os/Handler;

    move-object/from16 v17, v1

    new-instance v1, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;

    move-object/from16 v18, v0

    move-object v0, v1

    move-object/from16 v19, v1

    move-object/from16 v1, v17

    invoke-direct/range {v0 .. v16}, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;-><init>(Lcom/prismraw/camera/NdkCaptureSession;JJJIFIIII[I[F[F)V

    move-object/from16 v0, v18

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 152
    return-void
.end method

.method private native openNative(Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/Surface;Landroid/view/Surface;Landroid/view/Surface;II)J
.end method

.method private static native stopNative(J)I
.end method

.method private static native submitNative(JJZIJIZIFI[IIZ)I
.end method


# virtual methods
.method capture()V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    const/4 v13, -0x1

    const/4 v14, 0x0

    const-wide/16 v1, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/high16 v10, -0x40800000    # -1.0f

    const/4 v11, -0x1

    const/4 v12, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v14}, Lcom/prismraw/camera/NdkCaptureSession;->submit(JZIJIZIFI[IIZ)V

    .line 105
    return-void
.end method

.method public close()V
    .locals 4

    .line 122
    invoke-direct {p0}, Lcom/prismraw/camera/NdkCaptureSession;->assertWorker()V

    .line 123
    iget-wide v0, p0, Lcom/prismraw/camera/NdkCaptureSession;->handle:J

    .line 124
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/prismraw/camera/NdkCaptureSession;->handle:J

    .line 125
    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    invoke-static {v0, v1}, Lcom/prismraw/camera/NdkCaptureSession;->closeNative(J)V

    .line 126
    :cond_0
    return-void
.end method

.method synthetic lambda$onError$2$com-prismraw-camera-NdkCaptureSession(IJ)V
    .locals 4

    .line 155
    iget-wide v0, p0, Lcom/prismraw/camera/NdkCaptureSession;->handle:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/prismraw/camera/NdkCaptureSession;->listener:Lcom/prismraw/camera/NdkCaptureSession$Listener;

    invoke-interface {v0, p1, p2, p3}, Lcom/prismraw/camera/NdkCaptureSession$Listener;->onError(IJ)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onFrame$0$com-prismraw-camera-NdkCaptureSession(JLcom/prismraw/camera/NdkCaptureSession$Frame;)V
    .locals 4

    .line 142
    iget-wide v0, p0, Lcom/prismraw/camera/NdkCaptureSession;->handle:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/prismraw/camera/NdkCaptureSession;->listener:Lcom/prismraw/camera/NdkCaptureSession$Listener;

    invoke-interface {v0, p1, p2, p3}, Lcom/prismraw/camera/NdkCaptureSession$Listener;->onFrame(JLcom/prismraw/camera/NdkCaptureSession$Frame;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onPreview$1$com-prismraw-camera-NdkCaptureSession(JJJIFIIII[I[F[F)V
    .locals 18

    .line 149
    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/prismraw/camera/NdkCaptureSession;->handle:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    iget-object v2, v0, Lcom/prismraw/camera/NdkCaptureSession;->listener:Lcom/prismraw/camera/NdkCaptureSession$Listener;

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    move-object/from16 v15, p13

    move-object/from16 v16, p14

    move-object/from16 v17, p15

    invoke-interface/range {v2 .. v17}, Lcom/prismraw/camera/NdkCaptureSession$Listener;->onPreview(JJJIFIIII[I[F[F)V

    .line 151
    :cond_0
    return-void
.end method

.method open(Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/Surface;Landroid/view/Surface;Landroid/view/Surface;II)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-direct {p0}, Lcom/prismraw/camera/NdkCaptureSession;->assertWorker()V

    .line 94
    iget-wide v0, p0, Lcom/prismraw/camera/NdkCaptureSession;->handle:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    .line 95
    invoke-static {}, Lcom/prismraw/camera/CameraNdkCatalog;->available()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 96
    invoke-direct/range {p0 .. p9}, Lcom/prismraw/camera/NdkCaptureSession;->openNative(Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/Surface;Landroid/view/Surface;Landroid/view/Surface;II)J

    move-result-wide p1

    .line 97
    cmp-long p3, p1, v2

    if-lez p3, :cond_1

    .line 99
    const/4 p3, 0x1

    ushr-long p4, p1, p3

    iput-wide p4, p0, Lcom/prismraw/camera/NdkCaptureSession;->handle:J

    .line 100
    const-wide/16 p4, 0x1

    and-long/2addr p1, p4

    cmp-long p1, p1, v2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    return p3

    .line 97
    :cond_1
    new-instance p3, Ljava/io/IOException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "NDK camera open or configure failed ("

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 95
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "NDK camera library unavailable"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 94
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "NDK session already open"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method stopRepeating()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-direct {p0}, Lcom/prismraw/camera/NdkCaptureSession;->assertWorker()V

    .line 117
    iget-wide v0, p0, Lcom/prismraw/camera/NdkCaptureSession;->handle:J

    invoke-static {v0, v1}, Lcom/prismraw/camera/NdkCaptureSession;->stopNative(J)I

    move-result v0

    .line 118
    if-nez v0, :cond_0

    .line 119
    return-void

    .line 118
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NDK stop repeating failed ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method submit(JZIJIZIFI[IIZ)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    invoke-direct/range {p0 .. p0}, Lcom/prismraw/camera/NdkCaptureSession;->assertWorker()V

    .line 110
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/prismraw/camera/NdkCaptureSession;->handle:J

    move-wide/from16 v2, p1

    move/from16 v4, p3

    move/from16 v5, p4

    move-wide/from16 v6, p5

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v14, p13

    move/from16 v15, p14

    invoke-static/range {v0 .. v15}, Lcom/prismraw/camera/NdkCaptureSession;->submitNative(JJZIJIZIFI[IIZ)I

    move-result v0

    .line 112
    if-nez v0, :cond_0

    .line 113
    return-void

    .line 112
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NDK capture failed ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
