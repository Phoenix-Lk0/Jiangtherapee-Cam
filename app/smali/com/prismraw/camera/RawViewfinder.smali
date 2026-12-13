.class final Lcom/prismraw/camera/RawViewfinder;
.super Ljava/lang/Object;
.source "RawViewfinder.java"


# static fields
.field private static final CHANNELS:[[I

.field private static final MAX_EDGE:I = 0x1e0


# instance fields
.field private final argb:[I

.field private final black:[I

.field private final channels:[I

.field private final orientation:Landroid/graphics/Matrix;

.field private final rawHeight:I

.field private final rawWidth:I

.field final size:Landroid/util/Size;

.field private final white:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 17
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

    sput-object v0, Lcom/prismraw/camera/RawViewfinder;->CHANNELS:[[I

    return-void
.end method

.method constructor <init>(Lcom/prismraw/camera/CameraEngine$Lens;Landroid/util/Size;)V
    .locals 6

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/prismraw/camera/RawViewfinder;->black:[I

    .line 24
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/prismraw/camera/RawViewfinder;->orientation:Landroid/graphics/Matrix;

    .line 27
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/prismraw/camera/RawViewfinder;->rawWidth:I

    .line 28
    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    iput p2, p0, Lcom/prismraw/camera/RawViewfinder;->rawHeight:I

    .line 29
    iget p2, p0, Lcom/prismraw/camera/RawViewfinder;->rawWidth:I

    iget v0, p0, Lcom/prismraw/camera/RawViewfinder;->rawHeight:I

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-double v0, p2

    const-wide/high16 v2, 0x407e000000000000L    # 480.0

    div-double/2addr v2, v0

    .line 30
    new-instance p2, Landroid/util/Size;

    iget v0, p0, Lcom/prismraw/camera/RawViewfinder;->rawWidth:I

    int-to-double v0, v0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v4, p0, Lcom/prismraw/camera/RawViewfinder;->rawHeight:I

    int-to-double v4, v4

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {p2, v0, v1}, Landroid/util/Size;-><init>(II)V

    iput-object p2, p0, Lcom/prismraw/camera/RawViewfinder;->size:Landroid/util/Size;

    .line 31
    iget-object p2, p0, Lcom/prismraw/camera/RawViewfinder;->size:Landroid/util/Size;

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p2

    iget-object v0, p0, Lcom/prismraw/camera/RawViewfinder;->size:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    mul-int/2addr p2, v0

    new-array p2, p2, [I

    iput-object p2, p0, Lcom/prismraw/camera/RawViewfinder;->argb:[I

    .line 32
    sget-object p2, Lcom/prismraw/camera/RawViewfinder;->CHANNELS:[[I

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_COLOR_FILTER_ARRANGEMENT:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object p2, p2, v0

    iput-object p2, p0, Lcom/prismraw/camera/RawViewfinder;->channels:[I

    .line 33
    invoke-virtual {p1}, Lcom/prismraw/camera/CameraEngine$Lens;->staticBlackLevels()[I

    move-result-object p2

    .line 34
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    iget-object v1, p0, Lcom/prismraw/camera/RawViewfinder;->black:[I

    const/4 v2, 0x4

    invoke-static {p2, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 35
    :cond_0
    sget-object p2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_WHITE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, p2}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    .line 36
    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/prismraw/camera/RawViewfinder;->white:I

    .line 37
    sget-object p2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, p2}, Lcom/prismraw/camera/CameraEngine$Lens;->sensor(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    .line 38
    if-eqz p2, :cond_2

    iget-object v0, p0, Lcom/prismraw/camera/RawViewfinder;->orientation:Landroid/graphics/Matrix;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 39
    :cond_2
    iget-boolean p1, p1, Lcom/prismraw/camera/CameraEngine$Lens;->frontFacing:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/prismraw/camera/RawViewfinder;->orientation:Landroid/graphics/Matrix;

    const/high16 p2, -0x40800000    # -1.0f

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 40
    :cond_3
    return-void
.end method

.method private static encode(F)I
    .locals 2

    .line 102
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p0, v0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static sample(Ljava/nio/ByteBuffer;III)I
    .locals 4

    .line 91
    const/16 v0, 0x10

    const/16 v1, 0x8

    const/4 v2, 0x1

    if-ne p3, v0, :cond_0

    .line 92
    mul-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    .line 93
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p2

    and-int/lit16 p2, p2, 0xff

    add-int/2addr p1, v2

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    shl-int/2addr p0, v1

    or-int/2addr p0, p2

    return p0

    .line 95
    :cond_0
    sub-int/2addr p3, v1

    div-int/2addr v1, p3

    .line 96
    div-int v0, p2, v1

    add-int/lit8 v3, v1, 0x1

    mul-int/2addr v0, v3

    add-int/2addr p1, v0

    rem-int/2addr p2, v1

    .line 97
    add-int v0, p1, p2

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/2addr v0, p3

    add-int/2addr p1, v1

    .line 98
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    mul-int/2addr p2, p3

    shr-int/2addr p0, p2

    shl-int p1, v2, p3

    sub-int/2addr p1, v2

    and-int/2addr p0, p1

    or-int/2addr p0, v0

    .line 97
    return p0
.end method


# virtual methods
.method render(Landroid/media/Image;I[F[F)Landroid/graphics/Bitmap;
    .locals 25

    .line 51
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    const/4 v4, 0x0

    aget-object v3, v3, v4

    .line 52
    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 53
    invoke-virtual {v3}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v6

    .line 54
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getFormat()I

    move-result v7

    const/16 v8, 0x25

    const/16 v9, 0x10

    if-ne v7, v8, :cond_0

    const/16 v7, 0xa

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getFormat()I

    move-result v7

    const/16 v8, 0x26

    if-ne v7, v8, :cond_1

    const/16 v7, 0xc

    goto :goto_0

    :cond_1
    move v7, v9

    .line 55
    :goto_0
    iget v8, v0, Lcom/prismraw/camera/RawViewfinder;->rawWidth:I

    mul-int/2addr v8, v7

    div-int/lit8 v8, v8, 0x8

    .line 56
    if-lt v6, v8, :cond_10

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v10

    int-to-long v10, v10

    iget v12, v0, Lcom/prismraw/camera/RawViewfinder;->rawHeight:I

    const/4 v13, 0x1

    sub-int/2addr v12, v13

    int-to-long v14, v12

    move-object/from16 v16, v5

    int-to-long v4, v6

    mul-long/2addr v14, v4

    int-to-long v4, v8

    add-long/2addr v14, v4

    cmp-long v4, v10, v14

    if-ltz v4, :cond_10

    const/4 v4, 0x2

    if-ne v7, v9, :cond_2

    .line 57
    invoke-virtual {v3}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v3

    if-eq v3, v4, :cond_2

    goto/16 :goto_a

    .line 58
    :cond_2
    if-gtz p2, :cond_3

    iget v3, v0, Lcom/prismraw/camera/RawViewfinder;->white:I

    goto :goto_1

    :cond_3
    move/from16 v3, p2

    .line 59
    :goto_1
    if-lez v3, :cond_4

    shl-int v5, v13, v7

    if-lt v3, v5, :cond_5

    :cond_4
    shl-int v3, v13, v7

    sub-int/2addr v3, v13

    .line 60
    :cond_5
    const/4 v5, 0x4

    new-array v8, v5, [F

    new-array v10, v5, [F

    .line 61
    const/4 v11, 0x0

    :goto_2
    const/4 v14, 0x3

    const/4 v15, 0x0

    if-ge v11, v5, :cond_b

    .line 62
    iget-object v12, v0, Lcom/prismraw/camera/RawViewfinder;->channels:[I

    aget v12, v12, v11

    .line 63
    if-nez v12, :cond_6

    const/4 v12, 0x0

    goto :goto_3

    :cond_6
    if-ne v12, v4, :cond_7

    move v12, v14

    goto :goto_3

    :cond_7
    div-int/lit8 v12, v11, 0x2

    add-int/2addr v12, v13

    .line 64
    :goto_3
    if-eqz v1, :cond_8

    array-length v14, v1

    if-ne v14, v5, :cond_8

    aget v14, v1, v11

    invoke-static {v14}, Ljava/lang/Float;->isFinite(F)Z

    move-result v14

    if-eqz v14, :cond_8

    .line 65
    aget v14, v1, v11

    goto :goto_4

    :cond_8
    iget-object v14, v0, Lcom/prismraw/camera/RawViewfinder;->black:[I

    aget v14, v14, v11

    int-to-float v14, v14

    :goto_4
    aput v14, v8, v11

    .line 66
    const/high16 v14, 0x3f800000    # 1.0f

    if-eqz v2, :cond_9

    array-length v9, v2

    if-ne v9, v5, :cond_9

    aget v9, v2, v12

    goto :goto_5

    :cond_9
    move v9, v14

    .line 67
    :goto_5
    invoke-static {v9}, Ljava/lang/Float;->isFinite(F)Z

    move-result v12

    if-eqz v12, :cond_a

    cmpl-float v12, v9, v15

    if-lez v12, :cond_a

    goto :goto_6

    :cond_a
    move v9, v14

    :goto_6
    int-to-float v12, v3

    aget v15, v8, v11

    sub-float/2addr v12, v15

    invoke-static {v14, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    div-float/2addr v9, v12

    aput v9, v10, v11

    .line 61
    add-int/lit8 v11, v11, 0x1

    const/16 v9, 0x10

    goto :goto_2

    .line 70
    :cond_b
    iget-object v1, v0, Lcom/prismraw/camera/RawViewfinder;->size:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, v0, Lcom/prismraw/camera/RawViewfinder;->size:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    .line 71
    new-array v3, v14, [F

    .line 72
    const/4 v9, 0x0

    :goto_7
    if-ge v9, v2, :cond_e

    .line 73
    iget v11, v0, Lcom/prismraw/camera/RawViewfinder;->rawHeight:I

    div-int/2addr v11, v4

    mul-int/2addr v11, v9

    div-int/2addr v11, v2

    mul-int/2addr v11, v4

    mul-int/2addr v11, v6

    .line 74
    const/4 v14, 0x0

    :goto_8
    if-ge v14, v1, :cond_d

    .line 75
    iget v12, v0, Lcom/prismraw/camera/RawViewfinder;->rawWidth:I

    div-int/2addr v12, v4

    mul-int/2addr v12, v14

    div-int/2addr v12, v1

    mul-int/lit8 v18, v12, 0x2

    .line 76
    aput v15, v3, v4

    aput v15, v3, v13

    const/4 v12, 0x0

    aput v15, v3, v12

    .line 77
    const/4 v12, 0x0

    :goto_9
    if-ge v12, v5, :cond_c

    .line 78
    div-int/lit8 v19, v12, 0x2

    mul-int v19, v19, v6

    add-int v5, v11, v19

    rem-int/lit8 v19, v12, 0x2

    add-int v4, v18, v19

    move-object/from16 v13, v16

    invoke-static {v13, v5, v4, v7}, Lcom/prismraw/camera/RawViewfinder;->sample(Ljava/nio/ByteBuffer;III)I

    move-result v4

    .line 79
    iget-object v5, v0, Lcom/prismraw/camera/RawViewfinder;->channels:[I

    aget v5, v5, v12

    aget v16, v3, v5

    int-to-float v4, v4

    aget v21, v8, v12

    sub-float v4, v4, v21

    invoke-static {v15, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aget v21, v10, v12

    mul-float v4, v4, v21

    add-float v16, v16, v4

    aput v16, v3, v5

    .line 77
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v16, v13

    const/4 v4, 0x2

    const/4 v5, 0x4

    const/4 v13, 0x1

    goto :goto_9

    .line 81
    :cond_c
    move-object/from16 v13, v16

    iget-object v4, v0, Lcom/prismraw/camera/RawViewfinder;->argb:[I

    mul-int v5, v9, v1

    add-int/2addr v5, v14

    const/4 v12, 0x0

    aget v16, v3, v12

    invoke-static/range {v16 .. v16}, Lcom/prismraw/camera/RawViewfinder;->encode(F)I

    move-result v16

    const/16 v17, 0x10

    shl-int/lit8 v16, v16, 0x10

    const/high16 v18, -0x1000000

    or-int v16, v16, v18

    const/16 v18, 0x1

    aget v19, v3, v18

    const/high16 v21, 0x3f000000    # 0.5f

    mul-float v19, v19, v21

    invoke-static/range {v19 .. v19}, Lcom/prismraw/camera/RawViewfinder;->encode(F)I

    move-result v19

    shl-int/lit8 v19, v19, 0x8

    or-int v16, v16, v19

    const/16 v19, 0x2

    aget v20, v3, v19

    invoke-static/range {v20 .. v20}, Lcom/prismraw/camera/RawViewfinder;->encode(F)I

    move-result v20

    or-int v16, v16, v20

    aput v16, v4, v5

    .line 74
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v16, v13

    move/from16 v13, v18

    move/from16 v4, v19

    const/4 v5, 0x4

    goto :goto_8

    .line 72
    :cond_d
    move/from16 v19, v4

    move/from16 v18, v13

    move-object/from16 v13, v16

    const/4 v12, 0x0

    const/16 v17, 0x10

    add-int/lit8 v9, v9, 0x1

    move/from16 v13, v18

    const/4 v5, 0x4

    goto/16 :goto_7

    .line 84
    :cond_e
    iget-object v3, v0, Lcom/prismraw/camera/RawViewfinder;->argb:[I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 85
    iget-object v0, v0, Lcom/prismraw/camera/RawViewfinder;->orientation:Landroid/graphics/Matrix;

    const/16 v24, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v18, v3

    move/from16 v21, v1

    move/from16 v22, v2

    move-object/from16 v23, v0

    invoke-static/range {v18 .. v24}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 86
    if-eq v0, v3, :cond_f

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 87
    :cond_f
    return-object v0

    .line 57
    :cond_10
    :goto_a
    const/4 v0, 0x0

    return-object v0
.end method

.method render(Landroid/media/Image;Landroid/hardware/camera2/CaptureResult;)Landroid/graphics/Bitmap;
    .locals 5

    .line 43
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_WHITE_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 44
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_GAINS:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p2, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/params/RggbChannelVector;

    .line 45
    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    sget-object v3, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_BLACK_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    .line 46
    invoke-virtual {p2, v3}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [F

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    .line 47
    :cond_1
    const/4 v3, 0x4

    new-array v3, v3, [F

    invoke-virtual {v1}, Landroid/hardware/camera2/params/RggbChannelVector;->getRed()F

    move-result v4

    aput v4, v3, v2

    const/4 v2, 0x1

    invoke-virtual {v1}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenEven()F

    move-result v4

    aput v4, v3, v2

    const/4 v2, 0x2

    invoke-virtual {v1}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenOdd()F

    move-result v4

    aput v4, v3, v2

    const/4 v2, 0x3

    invoke-virtual {v1}, Landroid/hardware/camera2/params/RggbChannelVector;->getBlue()F

    move-result v1

    aput v1, v3, v2

    move-object v1, v3

    .line 45
    :goto_1
    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/prismraw/camera/RawViewfinder;->render(Landroid/media/Image;I[F[F)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
