.class final Lcom/prismraw/camera/NanoArchive;
.super Ljava/lang/Object;
.source "NanoArchive.java"


# static fields
.field static final COUNT:I = 0x14

.field private static final SIDE:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "JCamNano20"


# instance fields
.field private dir:Ljava/io/File;

.field private final files:[Ljava/io/File;

.field private indexed:Z

.field private final manifest:Lorg/json/JSONObject;

.field private reason:Ljava/lang/String;

.field private final rows:[Lorg/json/JSONObject;

.field private saved:I

.field private final started:J

.field private final warnings:Lorg/json/JSONArray;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 24
    const-string v7, "dng.log"

    const-string v8, "dng-retry.log"

    const-string v0, "n7-classic.json"

    const-string v1, "n7-classic.bin"

    const-string v2, "alignment.log"

    const-string v3, "n7-neif.json"

    const-string v4, "n7-render.bin"

    const-string v5, "n7-dng.json"

    const-string v6, "n7-drop-map.bin"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/prismraw/camera/NanoArchive;->SIDE:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const/16 v0, 0x14

    new-array v1, v0, [Ljava/io/File;

    iput-object v1, p0, Lcom/prismraw/camera/NanoArchive;->files:[Ljava/io/File;

    .line 27
    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/prismraw/camera/NanoArchive;->rows:[Lorg/json/JSONObject;

    .line 28
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    .line 29
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lcom/prismraw/camera/NanoArchive;->warnings:Lorg/json/JSONArray;

    .line 30
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/prismraw/camera/NanoArchive;->started:J

    return-void
.end method

.method static abort(Lcom/prismraw/camera/JsrSfBurst;Ljava/lang/Throwable;)V
    .locals 2

    .line 282
    const-string v0, "\u5408\u6210\u4e2d\u65ad"

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Lcom/prismraw/camera/NanoArchive;->finish(Lcom/prismraw/camera/JsrSfBurst;Ljava/lang/String;Ljava/lang/Throwable;Z)Ljava/lang/String;

    return-void
.end method

.method private capture(Lcom/prismraw/camera/JsrSfBurst;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 110
    iget-object v0, v1, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    const-string v4, "schema"

    const-string v5, "JCam-Nano20/1"

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "version"

    const-string v5, "11.0"

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "versionCode"

    const/16 v5, 0x4f

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 111
    const-string v4, "model"

    iget-boolean v5, v2, Lcom/prismraw/camera/JsrSfBurst;->night602:Z

    if-eqz v5, :cond_0

    const-string v5, "Night20 BEST 601750 JDD ref=9"

    goto :goto_0

    :cond_0
    const-string v5, "JSR-Nano EMA 274258"

    :goto_0
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "device"

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "product"

    sget-object v5, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v4, v1, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    .line 112
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v4, v1, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "directory"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "expected"

    const/16 v5, 0x14

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 113
    const-string v4, "order"

    const-string v6, "zero-based Camera2 request index, selected[0] is reference"

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget v4, v2, Lcom/prismraw/camera/JsrSfBurst;->orientation:I

    .line 114
    const-string v6, "orientation"

    invoke-virtual {v0, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "motionDeghost"

    iget-boolean v6, v2, Lcom/prismraw/camera/JsrSfBurst;->artifact:Z

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    iget-wide v6, v2, Lcom/prismraw/camera/JsrSfBurst;->shutterAt:J

    .line 115
    const-string v4, "shutterElapsedNs"

    invoke-virtual {v0, v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "frames"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 116
    nop

    .line 117
    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v5, :cond_4

    .line 118
    iget-object v0, v1, Lcom/prismraw/camera/NanoArchive;->rows:[Lorg/json/JSONObject;

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "index"

    invoke-virtual {v9, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 119
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    const-string v12, "frame_%02d.dng"

    invoke-static {v10, v12, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "file"

    invoke-virtual {v9, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "state"

    const-string v11, "pending"

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    aput-object v9, v0, v8

    .line 120
    invoke-virtual {v3, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 121
    iget-object v0, v2, Lcom/prismraw/camera/JsrSfBurst;->frames:[Lcom/prismraw/camera/JsrSfBurst$Frame;

    aget-object v0, v0, v8

    .line 122
    iget-object v10, v2, Lcom/prismraw/camera/JsrSfBurst;->results:[Landroid/hardware/camera2/CaptureResult;

    aget-object v10, v10, v8

    .line 123
    if-eqz v0, :cond_1

    .line 124
    const-string v11, "width"

    iget v12, v0, Lcom/prismraw/camera/JsrSfBurst$Frame;->width:I

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "height"

    iget v13, v0, Lcom/prismraw/camera/JsrSfBurst$Frame;->height:I

    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "camera2Format"

    iget v13, v0, Lcom/prismraw/camera/JsrSfBurst$Frame;->format:I

    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 125
    iget v11, v0, Lcom/prismraw/camera/JsrSfBurst$Frame;->width:I

    int-to-long v11, v11

    const-wide/16 v13, 0x2

    mul-long/2addr v11, v13

    iget v0, v0, Lcom/prismraw/camera/JsrSfBurst$Frame;->height:I

    int-to-long v13, v0

    mul-long/2addr v11, v13

    add-long/2addr v6, v11

    .line 127
    :cond_1
    if-nez v10, :cond_2

    goto/16 :goto_2

    .line 129
    :cond_2
    :try_start_0
    const-string v0, "timestampNs"

    iget-object v11, v2, Lcom/prismraw/camera/JsrSfBurst;->timestamps:[J

    aget-wide v11, v11, v8

    invoke-virtual {v9, v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v11, "frameNumber"

    invoke-virtual {v10}, Landroid/hardware/camera2/CaptureResult;->getFrameNumber()J

    move-result-wide v12

    invoke-virtual {v0, v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v11, "sensorTimestampNs"

    sget-object v12, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    .line 130
    invoke-virtual {v10, v12}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v11, "iso"

    sget-object v12, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    .line 131
    invoke-virtual {v10, v12}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v11, "exposureNs"

    sget-object v12, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    .line 132
    invoke-virtual {v10, v12}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v11, "aperture"

    sget-object v12, Landroid/hardware/camera2/CaptureResult;->LENS_APERTURE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 133
    invoke-virtual {v10, v12}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v11, "dynamicWhite"

    sget-object v12, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_WHITE_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    .line 134
    invoke-virtual {v10, v12}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 135
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_BLACK_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v10, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 136
    if-eqz v0, :cond_3

    const-string v11, "dynamicBlack"

    new-instance v12, Lorg/json/JSONArray;

    invoke-direct {v12, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 137
    :cond_3
    invoke-static {v9, v10}, Lcom/prismraw/camera/RawStore;->addRawFrameMetadata(Lorg/json/JSONObject;Landroid/hardware/camera2/CaptureResult;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    goto :goto_2

    :catch_0
    move-exception v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "metadata "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v1, v9, v0}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 117
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 140
    :cond_4
    const-string v0, "writing"

    invoke-direct {v1, v0}, Lcom/prismraw/camera/NanoArchive;->checkpoint(Ljava/lang/String;)V

    .line 141
    iget-object v0, v1, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v8

    .line 142
    const-wide/32 v10, 0x800000

    add-long/2addr v6, v10

    cmp-long v0, v8, v6

    if-ltz v0, :cond_11

    .line 144
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    .line 146
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    .line 147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 148
    nop

    .line 150
    const/4 v10, 0x0

    :goto_3
    const-string v11, "raw_saved"

    const-string v12, "partial"

    const-string v13, "availableBeforeRaw"

    const-string v14, "writeMs"

    move-object v15, v11

    move-object/from16 v16, v12

    const-wide/16 v11, 0x1

    const/16 v17, 0x1

    if-ge v10, v5, :cond_5

    .line 151
    nop

    .line 152
    :try_start_1
    new-instance v4, Lcom/prismraw/camera/NanoArchive$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, v2, v10}, Lcom/prismraw/camera/NanoArchive$$ExternalSyntheticLambda0;-><init>(Lcom/prismraw/camera/NanoArchive;Lcom/prismraw/camera/JsrSfBurst;I)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 154
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v4, 0x0

    :goto_4
    :try_start_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 155
    :try_start_3
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 157
    :goto_5
    goto :goto_6

    :catch_1
    move-exception v0

    move/from16 v4, v17

    goto :goto_6

    .line 156
    :catch_2
    move-exception v0

    move-object v10, v0

    :try_start_4
    const-string v0, "writer"

    invoke-virtual {v10}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v10

    invoke-direct {v1, v0, v10}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_5

    .line 158
    :goto_6
    goto :goto_4

    .line 160
    :cond_6
    invoke-interface {v3}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 162
    :goto_7
    :try_start_5
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v3, v11, v12, v0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_3

    if-eqz v0, :cond_b

    .line 165
    if-eqz v4, :cond_7

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 166
    :cond_7
    iget-object v0, v1, Lcom/prismraw/camera/NanoArchive;->files:[Ljava/io/File;

    array-length v2, v0

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v2, :cond_9

    aget-object v3, v0, v4

    if-eqz v3, :cond_8

    iget v3, v1, Lcom/prismraw/camera/NanoArchive;->saved:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v1, Lcom/prismraw/camera/NanoArchive;->saved:I

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 167
    :cond_9
    iget-object v0, v1, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    invoke-static {v6, v7}, Lcom/prismraw/camera/NanoArchive;->ms(J)J

    move-result-wide v2

    invoke-virtual {v0, v14, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v13, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 168
    iget v0, v1, Lcom/prismraw/camera/NanoArchive;->saved:I

    if-ne v0, v5, :cond_a

    move-object v11, v15

    goto :goto_9

    :cond_a
    move-object/from16 v11, v16

    :goto_9
    invoke-direct {v1, v11}, Lcom/prismraw/camera/NanoArchive;->checkpoint(Ljava/lang/String;)V

    .line 169
    nop

    .line 170
    return-void

    .line 163
    :cond_b
    goto :goto_7

    :catch_3
    move-exception v0

    move/from16 v4, v17

    goto :goto_7

    .line 160
    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_a

    :catchall_1
    move-exception v0

    move-object v2, v0

    const/4 v4, 0x0

    :goto_a
    invoke-interface {v3}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 162
    :goto_b
    :try_start_6
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v3, v11, v12, v0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_4

    if-eqz v0, :cond_10

    .line 165
    if-eqz v4, :cond_c

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 166
    :cond_c
    iget-object v0, v1, Lcom/prismraw/camera/NanoArchive;->files:[Ljava/io/File;

    array-length v3, v0

    const/4 v4, 0x0

    :goto_c
    if-ge v4, v3, :cond_e

    aget-object v10, v0, v4

    if-eqz v10, :cond_d

    iget v10, v1, Lcom/prismraw/camera/NanoArchive;->saved:I

    add-int/lit8 v10, v10, 0x1

    iput v10, v1, Lcom/prismraw/camera/NanoArchive;->saved:I

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 167
    :cond_e
    iget-object v0, v1, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    invoke-static {v6, v7}, Lcom/prismraw/camera/NanoArchive;->ms(J)J

    move-result-wide v3

    invoke-virtual {v0, v14, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v13, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 168
    iget v0, v1, Lcom/prismraw/camera/NanoArchive;->saved:I

    if-ne v0, v5, :cond_f

    move-object v11, v15

    goto :goto_d

    :cond_f
    move-object/from16 v11, v16

    :goto_d
    invoke-direct {v1, v11}, Lcom/prismraw/camera/NanoArchive;->checkpoint(Ljava/lang/String;)V

    .line 169
    throw v2

    .line 163
    :cond_10
    goto :goto_b

    :catch_4
    move-exception v0

    move/from16 v4, v17

    goto :goto_b

    .line 143
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u539f\u7247\u7559\u6863\u7a7a\u95f4\u4e0d\u8db3"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static captureInfo(Lcom/prismraw/camera/JsrSfBurst;Lorg/json/JSONObject;)V
    .locals 2

    .line 261
    const-string v0, "capture"

    iget-object p0, p0, Lcom/prismraw/camera/JsrSfBurst;->nanoArchive:Lcom/prismraw/camera/NanoArchive;

    .line 262
    if-nez p0, :cond_0

    return-void

    .line 263
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-direct {p0, v0, p1}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 264
    :goto_0
    return-void
.end method

.method private checkpoint(Ljava/lang/String;)V
    .locals 7

    .line 86
    iget-object v0, p0, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    .line 88
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    const-string v2, "stage"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "warnings"

    iget-object v2, p0, Lcom/prismraw/camera/NanoArchive;->warnings:Lorg/json/JSONArray;

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "archiveError"

    iget-object v2, p0, Lcom/prismraw/camera/NanoArchive;->reason:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "rawCount"

    iget v2, p0, Lcom/prismraw/camera/NanoArchive;->saved:I

    .line 89
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "rawComplete"

    iget v2, p0, Lcom/prismraw/camera/NanoArchive;->saved:I

    const/16 v3, 0x14

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "elapsedMs"

    iget-wide v2, p0, Lcom/prismraw/camera/NanoArchive;->started:J

    invoke-static {v2, v3}, Lcom/prismraw/camera/NanoArchive;->ms(J)J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 90
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    const-string v2, "manifest.json.part"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 92
    :try_start_1
    iget-object v2, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 93
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 94
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 95
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    const-string v5, "manifest.json"

    invoke-direct {v1, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 97
    :try_start_3
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    new-array v3, v3, [Ljava/nio/file/CopyOption;

    sget-object v6, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v6, v3, v0

    sget-object v6, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v6, v3, v4

    invoke-static {v2, v5, v3}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_3
    .catch Ljava/nio/file/AtomicMoveNotSupportedException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 100
    goto :goto_1

    .line 98
    :catch_0
    move-exception v2

    .line 99
    :try_start_4
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    new-array v2, v4, [Ljava/nio/file/CopyOption;

    sget-object v3, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v3, v2, v0

    invoke-static {p1, v1, v2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 101
    :goto_1
    iput-boolean v4, p0, Lcom/prismraw/camera/NanoArchive;->indexed:Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 105
    goto :goto_3

    .line 91
    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 102
    :catch_1
    move-exception p1

    .line 103
    iput-boolean v0, p0, Lcom/prismraw/camera/NanoArchive;->indexed:Z

    .line 104
    const-string v0, "JCamNano20"

    const-string v1, "manifest"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 106
    :goto_3
    return-void
.end method

.method static done(Lcom/prismraw/camera/JsrSfBurst;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 280
    if-eqz p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    invoke-static {p0, p1, p2, p3}, Lcom/prismraw/camera/NanoArchive;->finish(Lcom/prismraw/camera/JsrSfBurst;Ljava/lang/String;Ljava/lang/Throwable;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static finish(Lcom/prismraw/camera/JsrSfBurst;Ljava/lang/String;Ljava/lang/Throwable;Z)Ljava/lang/String;
    .locals 4

    .line 266
    const-string v0, "published"

    iget-object v1, p0, Lcom/prismraw/camera/JsrSfBurst;->nanoArchive:Lcom/prismraw/camera/NanoArchive;

    .line 267
    if-nez v1, :cond_0

    return-object p1

    .line 268
    :cond_0
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/prismraw/camera/JsrSfBurst;->nanoArchive:Lcom/prismraw/camera/NanoArchive;

    .line 270
    :try_start_0
    iget-object p0, v1, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    invoke-virtual {p0, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string v3, "status"

    invoke-virtual {p0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v3, "error"

    .line 271
    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 272
    if-eqz p3, :cond_2

    goto :goto_1

    :cond_2
    const-string v0, "no_output"

    :goto_1
    invoke-direct {v1, v0}, Lcom/prismraw/camera/NanoArchive;->checkpoint(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 273
    goto :goto_2

    :catch_0
    move-exception p0

    const-string p2, "final"

    invoke-direct {v1, p2, p0}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 274
    :goto_2
    iget p0, v1, Lcom/prismraw/camera/NanoArchive;->saved:I

    const/16 p2, 0x14

    if-eq p0, p2, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u00b7 \u539f\u7247\u4ec5\u4fdd\u5b58 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, v1, Lcom/prismraw/camera/NanoArchive;->saved:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/20"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, v1, Lcom/prismraw/camera/NanoArchive;->reason:Ljava/lang/String;

    if-nez p1, :cond_3

    const-string p1, "\uff0c\u8bf7\u68c0\u67e5\u5b58\u50a8\u7a7a\u95f4"

    goto :goto_3

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\uff0c"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, v1, Lcom/prismraw/camera/NanoArchive;->reason:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 275
    :cond_4
    iget-object p0, v1, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p2, "files"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string p2, ""

    if-eqz p0, :cond_5

    const-string p0, "\uff08\u5907\u7528\u76ee\u5f55\uff09"

    goto :goto_4

    :cond_5
    move-object p0, p2

    .line 276
    :goto_4
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " \u00b7 \u539f\u7247 20/20"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-boolean p1, v1, Lcom/prismraw/camera/NanoArchive;->indexed:Z

    if-eqz p1, :cond_6

    goto :goto_5

    :cond_6
    const-string p2, "\uff0c\u6e05\u5355\u5199\u5165\u5931\u8d25"

    :goto_5
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static folder(Landroid/content/Context;)Ljava/io/File;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getExternalMediaDirs()[Ljava/io/File;

    move-result-object v2

    array-length v3, v2

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    if-eqz v5, :cond_0

    new-instance v6, Ljava/io/File;

    const-string v7, "JCam/Nano20"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 40
    :catch_0
    move-exception v2

    :cond_1
    nop

    .line 42
    const/4 v2, 0x0

    :try_start_1
    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 43
    if-eqz p0, :cond_2

    new-instance v2, Ljava/io/File;

    const-string v3, "Nano20"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 44
    :catch_1
    move-exception p0

    :cond_2
    :goto_1
    nop

    .line 45
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd_HHmmss_SSS"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "_"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 46
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 47
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 49
    :try_start_2
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_2

    .line 50
    :cond_3
    new-instance v2, Ljava/io/File;

    const-string v3, ".nomedia"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 51
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_2

    .line 52
    :cond_4
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    move-result v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v1, :cond_5

    return-object v2

    .line 54
    :catch_2
    move-exception v1

    :cond_5
    nop

    .line 55
    goto :goto_2

    .line 56
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u521b\u5efa Nano20 \u76ee\u5f55\uff0c\u8bf7\u68c0\u67e5\u5b58\u50a8\u7a7a\u95f4"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 5

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 80
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit16 v3, v3, 0x100

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ms(J)J
    .locals 2

    .line 83
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, p0

    const-wide/32 p0, 0xf4240

    div-long/2addr v0, p0

    return-wide v0
.end method

.method static ranked(Lcom/prismraw/camera/JsrSfBurst;Lcom/prismraw/camera/N7Sharpness$Selection;)V
    .locals 4

    .line 199
    iget-object p0, p0, Lcom/prismraw/camera/JsrSfBurst;->nanoArchive:Lcom/prismraw/camera/NanoArchive;

    .line 200
    if-nez p0, :cond_0

    return-void

    .line 202
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    const-string v1, "selected"

    new-instance v2, Lorg/json/JSONArray;

    iget-object v3, p1, Lcom/prismraw/camera/N7Sharpness$Selection;->indices:[I

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "reference"

    iget-object v2, p1, Lcom/prismraw/camera/N7Sharpness$Selection;->indices:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "sharpnessRegions"

    iget v2, p1, Lcom/prismraw/camera/N7Sharpness$Selection;->regions:I

    .line 203
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "sharpnessCutoff"

    iget-wide v2, p1, Lcom/prismraw/camera/N7Sharpness$Selection;->cutoff:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "sharpnessScores"

    new-instance v2, Lorg/json/JSONArray;

    iget-object p1, p1, Lcom/prismraw/camera/N7Sharpness$Selection;->scores:[D

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/Object;)V

    .line 204
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "sharpness"

    invoke-direct {p0, v0, p1}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 206
    :goto_0
    const-string p1, "ranked"

    invoke-direct {p0, p1}, Lcom/prismraw/camera/NanoArchive;->checkpoint(Ljava/lang/String;)V

    .line 207
    return-void
.end method

.method private warn(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 75
    const-string v0, "JCamNano20"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 76
    iget-object v0, p0, Lcom/prismraw/camera/NanoArchive;->warnings:Lorg/json/JSONArray;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 77
    return-void
.end method

.method private writeFrame(Lcom/prismraw/camera/JsrSfBurst;I)V
    .locals 11

    .line 173
    const-string v0, "state"

    iget-object v1, p0, Lcom/prismraw/camera/NanoArchive;->rows:[Lorg/json/JSONObject;

    aget-object v1, v1, p2

    .line 175
    :try_start_0
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    const-string v4, "file"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 176
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".part"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 177
    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    .line 178
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    :try_start_1
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 181
    :try_start_2
    new-instance v8, Ljava/io/BufferedOutputStream;

    new-instance v9, Ljava/security/DigestOutputStream;

    invoke-direct {v9, v7, v4}, Ljava/security/DigestOutputStream;-><init>(Ljava/io/OutputStream;Ljava/security/MessageDigest;)V

    const/high16 v10, 0x40000

    invoke-direct {v8, v9, v10}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 182
    :try_start_3
    invoke-static {p1, p2, v8}, Lcom/prismraw/camera/RawStore;->writeBurstFrame(Lcom/prismraw/camera/JsrSfBurst;ILjava/io/OutputStream;)V

    .line 183
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->flush()V

    .line 184
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 185
    :try_start_4
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V

    .line 186
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 187
    const-wide/16 v9, 0x8

    cmp-long p1, v7, v9

    if-ltz p1, :cond_1

    invoke-virtual {v3, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 188
    iget-object p1, p0, Lcom/prismraw/camera/NanoArchive;->files:[Ljava/io/File;

    aput-object v2, p1, p2

    .line 189
    const-string p1, "bytes"

    invoke-virtual {v1, p1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "sha256"

    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v4

    invoke-static {v4}, Lcom/prismraw/camera/NanoArchive;->hex([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "writeMs"

    invoke-static {v5, v6}, Lcom/prismraw/camera/NanoArchive;->ms(J)J

    move-result-wide v4

    invoke-virtual {p1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "saved"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 190
    :try_start_6
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_0

    .line 195
    :cond_0
    goto :goto_3

    .line 187
    :cond_1
    :try_start_7
    new-instance p1, Ljava/io/IOException;

    const-string v2, "DNG write incomplete"

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 180
    :catchall_0
    move-exception p1

    :try_start_8
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_9
    invoke-virtual {p1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_a
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v2

    :try_start_b
    invoke-virtual {p1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 190
    :catchall_4
    move-exception p1

    :try_start_c
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_2
    throw p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_c .. :try_end_c} :catch_0

    .line 191
    :catch_0
    move-exception p1

    .line 192
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "frame "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "JCamNano20"

    invoke-static {v2, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 193
    :try_start_d
    const-string p2, "failed"

    invoke-virtual {v1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "error"

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_1

    goto :goto_2

    .line 194
    :catch_1
    move-exception p1

    :goto_2
    nop

    .line 196
    :goto_3
    return-void
.end method


# virtual methods
.method collect(Ljava/io/File;[FLorg/json/JSONObject;)V
    .locals 10

    .line 225
    const-string v0, "sidecars"

    iget-object v1, p0, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    if-nez v1, :cond_0

    return-void

    .line 227
    :cond_0
    if-eqz p2, :cond_1

    :try_start_0
    iget-object v1, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    const-string v2, "fusionNoise"

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "noiseOrder"

    const-string v2, "per selected frame, alpha[4] then beta[4], normalized Bayer phase order"

    .line 228
    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 229
    :cond_1
    iget-object p2, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    const-string v1, "temporalNoise"

    invoke-virtual {p2, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 230
    goto :goto_0

    :catch_0
    move-exception p2

    const-string p3, "noise"

    invoke-direct {p0, p3, p2}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 231
    :goto_0
    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    .line 232
    sget-object p3, Lcom/prismraw/camera/NanoArchive;->SIDE:[Ljava/lang/String;

    array-length v1, p3

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_4

    aget-object v4, p3, v3

    .line 233
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 234
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_2

    .line 235
    :cond_2
    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".part"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 237
    :try_start_1
    invoke-virtual {v5}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v7

    new-array v8, v2, [Ljava/nio/file/CopyOption;

    invoke-static {v5, v7, v8}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 238
    new-instance v5, Ljava/io/File;

    iget-object v7, p0, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    invoke-direct {v5, v7, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 239
    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 240
    goto :goto_2

    .line 238
    :cond_3
    new-instance v5, Ljava/io/IOException;

    const-string v6, "sidecar rename failed"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 240
    :catch_1
    move-exception v5

    invoke-direct {p0, v4, v5}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 232
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 243
    :cond_4
    :try_start_2
    iget-object p1, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 244
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/prismraw/camera/NanoArchive;->dir:Ljava/io/File;

    const-string p3, "n7-classic.bin"

    invoke-direct {p1, p2, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 245
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_8

    .line 246
    iget-object p2, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    const-string p3, "selected"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 247
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    .line 248
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 249
    nop

    :goto_3
    :try_start_3
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge v2, p1, :cond_7

    .line 250
    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result p1

    .line 251
    const/4 v3, 0x1

    if-ne p1, v3, :cond_5

    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result p1

    invoke-virtual {p3, p1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    goto :goto_4

    .line 252
    :cond_5
    if-nez p1, :cond_6

    if-eqz v2, :cond_6

    .line 249
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 252
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid Classic flags"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 254
    :cond_7
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 255
    iget-object p1, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    const-string p2, "registered"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_6

    .line 248
    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p2

    :try_start_6
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    .line 257
    :cond_8
    :goto_6
    goto :goto_7

    :catch_2
    move-exception p1

    invoke-direct {p0, v0, p1}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 258
    :goto_7
    const-string p1, "processed"

    invoke-direct {p0, p1}, Lcom/prismraw/camera/NanoArchive;->checkpoint(Ljava/lang/String;)V

    .line 259
    return-void
.end method

.method initial([F)V
    .locals 3

    .line 219
    :try_start_0
    iget-object v0, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    const-string v1, "isoNoise"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "iso"

    invoke-direct {p0, v0, p1}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 220
    :goto_0
    return-void
.end method

.method input(ILjava/io/File;Z)Ljava/io/File;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    iget-object v0, p0, Lcom/prismraw/camera/NanoArchive;->files:[Ljava/io/File;

    aget-object v0, v0, p1

    .line 213
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    iget-object v3, p0, Lcom/prismraw/camera/NanoArchive;->rows:[Lorg/json/JSONObject;

    aget-object p1, v3, p1

    const-string v3, "bytes"

    const-wide/16 v4, -0x1

    invoke-virtual {p1, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long p1, v1, v3

    if-eqz p1, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    if-nez p3, :cond_1

    return-object v0

    .line 215
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/CopyOption;

    invoke-static {p1, p3, v0}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 216
    return-object p2

    .line 213
    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method synthetic lambda$capture$0$com-prismraw-camera-NanoArchive(Lcom/prismraw/camera/JsrSfBurst;I)V
    .locals 0

    .line 152
    invoke-direct {p0, p1, p2}, Lcom/prismraw/camera/NanoArchive;->writeFrame(Lcom/prismraw/camera/JsrSfBurst;I)V

    return-void
.end method

.method processed(Lorg/json/JSONObject;)V
    .locals 2

    .line 222
    const-string v0, "processing"

    :try_start_0
    iget-object v1, p0, Lcom/prismraw/camera/NanoArchive;->manifest:Lorg/json/JSONObject;

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-direct {p0, v0, p1}, Lcom/prismraw/camera/NanoArchive;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 223
    :goto_0
    return-void
.end method
