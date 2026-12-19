.class final Lcom/prismraw/camera/NdkBayerDng;
.super Ljava/lang/Object;
.source "NdkBayerDng.java"


# static fields
.field private static final CFA:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 18
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    filled-new-array {v0, v1, v1, v2}, [I

    move-result-object v3

    filled-new-array {v1, v0, v2, v1}, [I

    move-result-object v4

    filled-new-array {v1, v2, v0, v1}, [I

    move-result-object v5

    filled-new-array {v2, v1, v1, v0}, [I

    move-result-object v0

    filled-new-array {v3, v4, v5, v0}, [[I

    move-result-object v0

    sput-object v0, Lcom/prismraw/camera/NdkBayerDng;->CFA:[[I

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static activeArea(Lcom/prismraw/camera/CameraEngine$Lens;II)Landroid/graphics/Rect;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    .line 22
    if-nez v0, :cond_0

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    .line 23
    :cond_0
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Size;

    invoke-static {v0, p0, p1, p2}, Lcom/prismraw/camera/VivoHdrBurst;->activeArea(Landroid/graphics/Rect;Landroid/util/Size;II)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method private static black(Lcom/prismraw/camera/CameraEngine$Lens;Lcom/prismraw/camera/NdkCaptureSession$Frame;ILandroid/graphics/Rect;)[I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Lcom/prismraw/camera/CameraEngine$Lens;->staticBlackLevels()[I

    move-result-object p0

    .line 105
    iget-object p1, p1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->blackLevels:[F

    .line 106
    const/4 v0, 0x4

    if-nez p1, :cond_0

    if-eqz p0, :cond_4

    goto :goto_0

    :cond_0
    array-length v1, p1

    if-ne v1, v0, :cond_4

    .line 108
    :goto_0
    const/16 v1, 0x8

    new-array v1, v1, [I

    .line 109
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_3

    .line 110
    rem-int/lit8 v3, v2, 0x2

    iget v4, p3, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, v4

    and-int/lit8 v3, v3, 0x1

    div-int/lit8 v4, v2, 0x2

    iget v5, p3, Landroid/graphics/Rect;->top:I

    add-int/2addr v4, v5

    and-int/lit8 v4, v4, 0x1

    .line 111
    if-nez p1, :cond_1

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v3

    aget v3, p0, v4

    int-to-float v3, v3

    goto :goto_2

    :cond_1
    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v3

    aget v3, p1, v4

    .line 112
    :goto_2
    invoke-static {v3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x0

    cmpg-float v4, v3, v4

    if-ltz v4, :cond_2

    int-to-float v4, p2

    cmpl-float v4, v3, v4

    if-gez v4, :cond_2

    .line 114
    mul-int/lit8 v4, v2, 0x2

    const v5, 0x461c4000    # 10000.0f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    aput v3, v1, v4

    .line 115
    add-int/lit8 v4, v4, 0x1

    const/16 v3, 0x2710

    aput v3, v1, v4

    .line 109
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 113
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid NDK RAW black level"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 117
    :cond_3
    return-object v1

    .line 107
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Missing NDK RAW black levels"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static gainMaps(II[F[ILandroid/graphics/Rect;)[B
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    move/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 135
    :cond_0
    const/4 v4, 0x2

    if-lt v0, v4, :cond_7

    if-lt v1, v4, :cond_7

    array-length v5, v2

    int-to-long v5, v5

    int-to-long v7, v0

    int-to-long v9, v1

    mul-long/2addr v7, v9

    const-wide/16 v9, 0x4

    mul-long/2addr v7, v9

    cmp-long v5, v5, v7

    if-nez v5, :cond_7

    .line 137
    array-length v5, v2

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v5, :cond_2

    aget v8, v2, v7

    .line 138
    invoke-static {v8}, Ljava/lang/Float;->isFinite(F)Z

    move-result v9

    if-eqz v9, :cond_1

    const/4 v9, 0x0

    cmpg-float v8, v8, v9

    if-lez v8, :cond_1

    .line 137
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 138
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid NDK RAW lens shading gain"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 139
    :cond_2
    array-length v5, v2

    const/4 v7, 0x4

    div-int/2addr v5, v7

    .line 140
    mul-int/lit8 v8, v5, 0x4

    add-int/lit8 v9, v8, 0x5c

    mul-int/2addr v9, v7

    add-int/2addr v9, v7

    invoke-static {v9}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    sget-object v10, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 141
    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 142
    invoke-virtual {v9, v7}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 143
    move v10, v6

    :goto_1
    if-ge v10, v7, :cond_6

    .line 144
    div-int/lit8 v11, v10, 0x2

    rem-int/lit8 v12, v10, 0x2

    .line 145
    iget v13, v3, Landroid/graphics/Rect;->top:I

    add-int/2addr v13, v11

    const/4 v14, 0x1

    and-int/2addr v13, v14

    iget v15, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v15, v12

    and-int/2addr v15, v14

    .line 146
    mul-int/lit8 v16, v13, 0x2

    add-int v16, v16, v15

    aget v15, p3, v16

    .line 147
    if-nez v15, :cond_3

    move v13, v6

    goto :goto_2

    :cond_3
    if-ne v15, v4, :cond_4

    const/4 v13, 0x3

    goto :goto_2

    :cond_4
    add-int/lit8 v13, v13, 0x1

    .line 148
    :goto_2
    const/16 v15, 0x9

    invoke-virtual {v9, v15}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v15

    const/high16 v7, 0x1030000

    invoke-virtual {v15, v7}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    add-int/lit8 v15, v8, 0x4c

    invoke-virtual {v7, v15}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 149
    invoke-virtual {v9, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->height()I

    move-result v11

    invoke-virtual {v7, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->width()I

    move-result v11

    invoke-virtual {v7, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 150
    invoke-virtual {v9, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 151
    invoke-virtual {v9, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 152
    add-int/lit8 v7, v1, -0x1

    int-to-double v11, v7

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    div-double v11, v17, v11

    invoke-virtual {v9, v11, v12}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    move-result-object v7

    add-int/lit8 v11, v0, -0x1

    int-to-double v11, v11

    div-double v11, v17, v11

    invoke-virtual {v7, v11, v12}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    .line 153
    const-wide/16 v11, 0x0

    invoke-virtual {v9, v11, v12}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7, v11, v12}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 154
    move v7, v6

    :goto_3
    if-ge v7, v5, :cond_5

    mul-int/lit8 v11, v7, 0x4

    add-int/2addr v11, v13

    aget v11, v2, v11

    invoke-virtual {v9, v11}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 143
    :cond_5
    add-int/lit8 v10, v10, 0x1

    const/4 v7, 0x4

    goto/16 :goto_1

    .line 156
    :cond_6
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0

    .line 136
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid NDK RAW lens shading geometry"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static header(Lcom/prismraw/camera/CameraEngine$Lens;Lcom/prismraw/camera/NdkCaptureSession$Frame;IIIILjava/util/Date;)[B
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_COLOR_FILTER_ARRANGEMENT:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v4}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 30
    if-eqz v4, :cond_9

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ltz v5, :cond_9

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sget-object v6, Lcom/prismraw/camera/NdkBayerDng;->CFA:[[I

    array-length v6, v6

    if-ge v5, v6, :cond_9

    const/4 v5, 0x1

    if-lt v2, v5, :cond_9

    const v6, 0xffff

    if-gt v2, v6, :cond_9

    iget-wide v7, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->exposureNs:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-lez v7, :cond_9

    iget v7, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->iso:I

    if-lez v7, :cond_9

    if-lt v3, v5, :cond_9

    const/16 v7, 0x8

    if-gt v3, v7, :cond_9

    .line 33
    iget-object v8, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->neutral:[I

    if-eqz v8, :cond_8

    iget-object v8, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->neutral:[I

    array-length v8, v8

    const/4 v9, 0x6

    if-ne v8, v9, :cond_8

    .line 35
    iget-object v8, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->neutral:[I

    array-length v9, v8

    const/4 v10, 0x0

    move v11, v10

    :goto_0
    if-ge v11, v9, :cond_1

    aget v12, v8, v11

    .line 36
    if-lez v12, :cond_0

    .line 35
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 36
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid NDK RAW white balance"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 37
    :cond_1
    move/from16 v8, p2

    move/from16 v9, p3

    invoke-static {v0, v8, v9}, Lcom/prismraw/camera/NdkBayerDng;->activeArea(Lcom/prismraw/camera/CameraEngine$Lens;II)Landroid/graphics/Rect;

    move-result-object v11

    .line 38
    new-instance v12, Lcom/prismraw/camera/ColorDng;

    invoke-direct {v12}, Lcom/prismraw/camera/ColorDng;-><init>()V

    .line 39
    const/16 v13, 0xfe

    filled-new-array {v10}, [I

    move-result-object v14

    const/4 v15, 0x4

    invoke-virtual {v12, v13, v15, v14}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 40
    const/16 v13, 0x100

    filled-new-array/range {p2 .. p2}, [I

    move-result-object v14

    invoke-virtual {v12, v13, v15, v14}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 41
    const/16 v13, 0x101

    filled-new-array/range {p3 .. p3}, [I

    move-result-object v14

    invoke-virtual {v12, v13, v15, v14}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 42
    const/16 v13, 0x102

    const/16 v14, 0x10

    filled-new-array {v14}, [I

    move-result-object v7

    const/4 v14, 0x3

    invoke-virtual {v12, v13, v14, v7}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 43
    const/16 v7, 0x103

    filled-new-array {v5}, [I

    move-result-object v13

    invoke-virtual {v12, v7, v14, v13}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 44
    const v7, 0x8023

    filled-new-array {v7}, [I

    move-result-object v7

    const/16 v13, 0x106

    invoke-virtual {v12, v13, v14, v7}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 45
    const/16 v7, 0x10e

    const-string v13, "JCam 11.3: original NDK sensor capture"

    invoke-virtual {v12, v7, v13}, Lcom/prismraw/camera/ColorDng;->ascii(ILjava/lang/String;)V

    .line 46
    const/16 v7, 0x10f

    sget-object v13, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v12, v7, v13}, Lcom/prismraw/camera/ColorDng;->ascii(ILjava/lang/String;)V

    .line 47
    const/16 v7, 0x110

    sget-object v13, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v12, v7, v13}, Lcom/prismraw/camera/ColorDng;->ascii(ILjava/lang/String;)V

    .line 48
    const/16 v7, 0x112

    filled-new-array/range {p5 .. p5}, [I

    move-result-object v3

    invoke-virtual {v12, v7, v14, v3}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 49
    const/16 v3, 0x115

    filled-new-array {v5}, [I

    move-result-object v7

    invoke-virtual {v12, v3, v14, v7}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 50
    const/16 v3, 0x116

    filled-new-array/range {p3 .. p3}, [I

    move-result-object v7

    invoke-virtual {v12, v3, v15, v7}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 51
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->multiplyExact(II)I

    move-result v3

    const/4 v7, 0x2

    invoke-static {v3, v7}, Ljava/lang/Math;->multiplyExact(II)I

    move-result v3

    filled-new-array {v3}, [I

    move-result-object v3

    const/16 v8, 0x117

    invoke-virtual {v12, v8, v15, v3}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 52
    const/16 v3, 0x11c

    filled-new-array {v5}, [I

    move-result-object v8

    invoke-virtual {v12, v3, v14, v8}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 53
    const/16 v3, 0x131

    const-string v8, "JCam 11.3"

    invoke-virtual {v12, v3, v8}, Lcom/prismraw/camera/ColorDng;->ascii(ILjava/lang/String;)V

    .line 54
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v8, "yyyy:MM:dd HH:mm:ss"

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v8, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object/from16 v8, p6

    invoke-virtual {v3, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    .line 55
    const/16 v8, 0x132

    invoke-virtual {v12, v8, v3}, Lcom/prismraw/camera/ColorDng;->ascii(ILjava/lang/String;)V

    .line 56
    const v8, 0x828d

    filled-new-array {v7, v7}, [I

    move-result-object v9

    invoke-virtual {v12, v8, v14, v9}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 57
    sget-object v8, Lcom/prismraw/camera/NdkBayerDng;->CFA:[[I

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v9

    aget-object v8, v8, v9

    const v9, 0x828e

    invoke-virtual {v12, v9, v5, v8}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 58
    iget-wide v8, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->exposureNs:J

    .line 59
    const v13, 0x3b9aca00

    .line 60
    :goto_1
    const-wide v16, 0xffffffffL

    cmp-long v16, v8, v16

    if-lez v16, :cond_2

    .line 61
    shr-long/2addr v8, v5

    .line 62
    shr-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 64
    :cond_2
    long-to-int v8, v8

    filled-new-array {v8, v13}, [I

    move-result-object v8

    const v9, 0x829a

    const/4 v13, 0x5

    invoke-virtual {v12, v9, v13, v8}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 65
    iget v8, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->iso:I

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    filled-new-array {v6}, [I

    move-result-object v6

    const v8, 0x8827

    invoke-virtual {v12, v8, v14, v6}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 66
    const v6, 0x9003

    invoke-virtual {v12, v6, v3}, Lcom/prismraw/camera/ColorDng;->ascii(ILjava/lang/String;)V

    .line 67
    iget v3, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->focalLength:F

    invoke-static {v3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_3

    iget v3, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->focalLength:F

    const/4 v6, 0x0

    cmpl-float v3, v3, v6

    if-lez v3, :cond_3

    .line 68
    iget v3, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->focalLength:F

    const/high16 v6, 0x447a0000    # 1000.0f

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v6, 0x3e8

    filled-new-array {v3, v6}, [I

    move-result-object v3

    const v6, 0x920a

    invoke-virtual {v12, v6, v13, v3}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 70
    :cond_3
    const v3, 0xc612

    filled-new-array {v5, v15, v10, v10}, [I

    move-result-object v6

    invoke-virtual {v12, v3, v5, v6}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 71
    const v3, 0xc613

    filled-new-array {v5, v14, v10, v10}, [I

    move-result-object v6

    invoke-virtual {v12, v3, v5, v6}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 72
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v6, 0xc614

    invoke-virtual {v12, v6, v3}, Lcom/prismraw/camera/ColorDng;->ascii(ILjava/lang/String;)V

    .line 73
    const v3, 0xc616

    filled-new-array {v10, v5, v7}, [I

    move-result-object v6

    invoke-virtual {v12, v3, v5, v6}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 74
    const v3, 0xc617

    filled-new-array {v5}, [I

    move-result-object v6

    invoke-virtual {v12, v3, v14, v6}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 75
    const v3, 0xc619

    filled-new-array {v7, v7}, [I

    move-result-object v6

    invoke-virtual {v12, v3, v14, v6}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 76
    const v3, 0xc61a

    invoke-static {v0, v1, v2, v11}, Lcom/prismraw/camera/NdkBayerDng;->black(Lcom/prismraw/camera/CameraEngine$Lens;Lcom/prismraw/camera/NdkCaptureSession$Frame;ILandroid/graphics/Rect;)[I

    move-result-object v6

    invoke-virtual {v12, v3, v13, v6}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 77
    const v3, 0xc61d

    filled-new-array/range {p4 .. p4}, [I

    move-result-object v2

    invoke-virtual {v12, v3, v15, v2}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 78
    const v2, 0xc61e

    filled-new-array {v5, v5, v5, v5}, [I

    move-result-object v3

    invoke-virtual {v12, v2, v13, v3}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 80
    const v2, 0xc61f

    const/16 v3, 0x8

    filled-new-array {v3, v3}, [I

    move-result-object v3

    invoke-virtual {v12, v2, v15, v3}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 81
    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v2

    const/16 v3, 0x10

    sub-int/2addr v2, v3

    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v6

    sub-int/2addr v6, v3

    filled-new-array {v2, v6}, [I

    move-result-object v2

    const v3, 0xc620

    invoke-virtual {v12, v3, v15, v2}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 82
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/params/ColorSpaceTransform;

    const v3, 0xc621

    invoke-static {v12, v3, v2}, Lcom/prismraw/camera/NdkBayerDng;->matrix(Lcom/prismraw/camera/ColorDng;ILandroid/hardware/camera2/params/ColorSpaceTransform;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 84
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_CALIBRATION_TRANSFORM1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/params/ColorSpaceTransform;

    const v3, 0xc623

    invoke-static {v12, v3, v2}, Lcom/prismraw/camera/NdkBayerDng;->matrix(Lcom/prismraw/camera/ColorDng;ILandroid/hardware/camera2/params/ColorSpaceTransform;)Z

    .line 85
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_FORWARD_MATRIX1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/params/ColorSpaceTransform;

    const v3, 0xc714

    invoke-static {v12, v3, v2}, Lcom/prismraw/camera/NdkBayerDng;->matrix(Lcom/prismraw/camera/ColorDng;ILandroid/hardware/camera2/params/ColorSpaceTransform;)Z

    .line 86
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 87
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    filled-new-array {v2}, [I

    move-result-object v2

    const v3, 0xc65a

    invoke-virtual {v12, v3, v14, v2}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 88
    :cond_4
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    .line 89
    if-eqz v2, :cond_5

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v3}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/params/ColorSpaceTransform;

    const v6, 0xc622

    invoke-static {v12, v6, v3}, Lcom/prismraw/camera/NdkBayerDng;->matrix(Lcom/prismraw/camera/ColorDng;ILandroid/hardware/camera2/params/ColorSpaceTransform;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 90
    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    filled-new-array {v2}, [I

    move-result-object v2

    const v3, 0xc65b

    invoke-virtual {v12, v3, v14, v2}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 91
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_CALIBRATION_TRANSFORM2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/params/ColorSpaceTransform;

    const v3, 0xc624

    invoke-static {v12, v3, v2}, Lcom/prismraw/camera/NdkBayerDng;->matrix(Lcom/prismraw/camera/ColorDng;ILandroid/hardware/camera2/params/ColorSpaceTransform;)Z

    .line 92
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_FORWARD_MATRIX2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/ColorSpaceTransform;

    const v2, 0xc715

    invoke-static {v12, v2, v0}, Lcom/prismraw/camera/NdkBayerDng;->matrix(Lcom/prismraw/camera/ColorDng;ILandroid/hardware/camera2/params/ColorSpaceTransform;)Z

    .line 94
    :cond_5
    const v0, 0xc628

    iget-object v2, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->neutral:[I

    invoke-virtual {v12, v0, v13, v2}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 95
    const/16 v0, 0xa

    filled-new-array {v10, v5}, [I

    move-result-object v2

    const v3, 0xc62a

    invoke-virtual {v12, v3, v0, v2}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 96
    iget v0, v11, Landroid/graphics/Rect;->top:I

    iget v2, v11, Landroid/graphics/Rect;->left:I

    iget v3, v11, Landroid/graphics/Rect;->bottom:I

    iget v5, v11, Landroid/graphics/Rect;->right:I

    filled-new-array {v0, v2, v3, v5}, [I

    move-result-object v0

    const v2, 0xc68d

    invoke-virtual {v12, v2, v15, v0}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 97
    iget v0, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->shadingWidth:I

    iget v2, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->shadingHeight:I

    iget-object v1, v1, Lcom/prismraw/camera/NdkCaptureSession$Frame;->shadingMap:[F

    sget-object v3, Lcom/prismraw/camera/NdkBayerDng;->CFA:[[I

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v3, v3, v4

    invoke-static {v0, v2, v1, v3, v11}, Lcom/prismraw/camera/NdkBayerDng;->gainMaps(II[F[ILandroid/graphics/Rect;)[B

    move-result-object v0

    .line 98
    if-eqz v0, :cond_6

    const v1, 0xc741

    const/4 v2, 0x7

    invoke-virtual {v12, v1, v2, v0}, Lcom/prismraw/camera/ColorDng;->data(II[B)V

    .line 99
    :cond_6
    invoke-virtual {v12}, Lcom/prismraw/camera/ColorDng;->stripHeader()[B

    move-result-object v0

    invoke-static {v0}, Lcom/prismraw/camera/DngGuard;->cleanHeader([B)V

    return-object v0

    .line 83
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Missing NDK RAW color matrix"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 34
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Missing NDK RAW white balance"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 32
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid Bayer DNG capture metadata"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static matrix(Lcom/prismraw/camera/ColorDng;ILandroid/hardware/camera2/params/ColorSpaceTransform;)Z
    .locals 7

    .line 121
    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 122
    :cond_0
    const/16 v1, 0x12

    new-array v1, v1, [I

    .line 123
    move v2, v0

    :goto_0
    const/16 v3, 0x9

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    .line 124
    rem-int/lit8 v3, v2, 0x3

    div-int/lit8 v5, v2, 0x3

    invoke-virtual {p2, v3, v5}, Landroid/hardware/camera2/params/ColorSpaceTransform;->getElement(II)Landroid/util/Rational;

    move-result-object v3

    .line 125
    invoke-virtual {v3}, Landroid/util/Rational;->isFinite()Z

    move-result v5

    if-nez v5, :cond_1

    return v0

    .line 126
    :cond_1
    mul-int/lit8 v5, v2, 0x2

    invoke-virtual {v3}, Landroid/util/Rational;->getNumerator()I

    move-result v6

    aput v6, v1, v5

    .line 127
    add-int/2addr v5, v4

    invoke-virtual {v3}, Landroid/util/Rational;->getDenominator()I

    move-result v3

    aput v3, v1, v5

    .line 123
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 129
    :cond_2
    const/16 p2, 0xa

    invoke-virtual {p0, p1, p2, v1}, Lcom/prismraw/camera/ColorDng;->numbers(II[I)V

    .line 130
    return v4
.end method
