.class final Lcom/prismraw/camera/InstantWhiteBalance;
.super Ljava/lang/Object;
.source "InstantWhiteBalance.java"


# instance fields
.field final gains:Landroid/hardware/camera2/params/RggbChannelVector;

.field final transform:Landroid/hardware/camera2/params/ColorSpaceTransform;


# direct methods
.method private constructor <init>(Landroid/hardware/camera2/params/RggbChannelVector;Landroid/hardware/camera2/params/ColorSpaceTransform;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/InstantWhiteBalance;->gains:Landroid/hardware/camera2/params/RggbChannelVector;

    iput-object p2, p0, Lcom/prismraw/camera/InstantWhiteBalance;->transform:Landroid/hardware/camera2/params/ColorSpaceTransform;

    return-void
.end method

.method static create(Landroid/hardware/camera2/CameraCharacteristics;)Lcom/prismraw/camera/InstantWhiteBalance;
    .locals 17

    .line 12
    move-object/from16 v0, p0

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/params/ColorSpaceTransform;

    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/params/ColorSpaceTransform;

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Byte;

    if-eqz v1, :cond_c

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/prismraw/camera/DngColor;->temp(I)D

    move-result-wide v7

    if-eqz v2, :cond_1

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Ljava/lang/Byte;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/prismraw/camera/DngColor;->temp(I)D

    move-result-wide v3

    move-wide v9, v3

    goto :goto_1

    :cond_1
    :goto_0
    move-wide v9, v7

    :goto_1
    if-nez v2, :cond_2

    move-object v2, v1

    .line 13
    :cond_2
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_CALIBRATION_TRANSFORM1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/params/ColorSpaceTransform;

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_CALIBRATION_TRANSFORM2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/ColorSpaceTransform;

    const/4 v4, 0x3

    new-array v11, v4, [[D

    new-array v5, v4, [D

    fill-array-data v5, :array_0

    const/4 v12, 0x0

    aput-object v5, v11, v12

    new-array v5, v4, [D

    fill-array-data v5, :array_1

    const/4 v13, 0x1

    aput-object v5, v11, v13

    new-array v5, v4, [D

    fill-array-data v5, :array_2

    const/4 v14, 0x2

    aput-object v5, v11, v14

    const-wide v5, 0x40b3880000000000L    # 5000.0

    invoke-static/range {v5 .. v10}, Lcom/prismraw/camera/DngColor;->weight(DDD)D

    move-result-wide v5

    if-nez v3, :cond_3

    move-object v7, v11

    goto :goto_2

    :cond_3
    invoke-static {v3}, Lcom/prismraw/camera/InstantWhiteBalance;->matrix(Landroid/hardware/camera2/params/ColorSpaceTransform;)[[D

    move-result-object v7

    :goto_2
    if-nez v0, :cond_5

    if-nez v3, :cond_4

    goto :goto_3

    :cond_4
    invoke-static {v3}, Lcom/prismraw/camera/InstantWhiteBalance;->matrix(Landroid/hardware/camera2/params/ColorSpaceTransform;)[[D

    move-result-object v11

    goto :goto_3

    :cond_5
    invoke-static {v0}, Lcom/prismraw/camera/InstantWhiteBalance;->matrix(Landroid/hardware/camera2/params/ColorSpaceTransform;)[[D

    move-result-object v11

    :goto_3
    invoke-static {v7, v11, v5, v6}, Lcom/prismraw/camera/DngColor;->mix([[D[[DD)[[D

    move-result-object v0

    invoke-static {v1}, Lcom/prismraw/camera/InstantWhiteBalance;->matrix(Landroid/hardware/camera2/params/ColorSpaceTransform;)[[D

    move-result-object v1

    invoke-static {v2}, Lcom/prismraw/camera/InstantWhiteBalance;->matrix(Landroid/hardware/camera2/params/ColorSpaceTransform;)[[D

    move-result-object v2

    invoke-static {v1, v2, v5, v6}, Lcom/prismraw/camera/DngColor;->mix([[D[[DD)[[D

    move-result-object v1

    invoke-static {v0, v1}, Lcom/prismraw/camera/DngColor;->product([[D[[D)[[D

    move-result-object v0

    const-wide v1, 0x40b3880000000000L    # 5000.0

    const-wide/16 v5, 0x0

    invoke-static {v1, v2, v5, v6}, Lcom/prismraw/camera/DngColor;->white(DD)[D

    move-result-object v1

    invoke-static {v0, v1}, Lcom/prismraw/camera/ColorMath;->multiply([[D[D)[D

    move-result-object v2

    array-length v3, v2

    move-wide v8, v5

    move v7, v12

    :goto_4
    if-ge v7, v3, :cond_7

    aget-wide v10, v2, v7

    cmpl-double v15, v10, v5

    if-lez v15, :cond_6

    invoke-static {v10, v11}, Ljava/lang/Double;->isFinite(D)Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "5000K\u6807\u5b9a\u65e0\u6548"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    new-array v3, v4, [D

    move v5, v12

    :goto_5
    if-ge v5, v4, :cond_8

    aget-wide v6, v2, v5

    div-double v6, v8, v6

    aput-wide v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 14
    :cond_8
    sget-object v2, Lcom/prismraw/camera/ColorMath;->SRGB_TO_XYZ:[[D

    invoke-static {v2}, Lcom/prismraw/camera/ColorMath;->inverse([[D)[[D

    move-result-object v2

    sget-object v5, Lcom/prismraw/camera/ColorMath;->D65:[D

    invoke-static {v1, v5}, Lcom/prismraw/camera/DngColor;->adaptation([D[D)[[D

    move-result-object v1

    invoke-static {v0}, Lcom/prismraw/camera/ColorMath;->inverse([[D)[[D

    move-result-object v0

    aget-wide v5, v3, v12

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    div-double v5, v7, v5

    aget-wide v9, v3, v13

    div-double v9, v7, v9

    aget-wide v15, v3, v14

    div-double/2addr v7, v15

    new-array v11, v4, [D

    aput-wide v5, v11, v12

    aput-wide v9, v11, v13

    aput-wide v7, v11, v14

    invoke-static {v11}, Lcom/prismraw/camera/DngColor;->diagonal([D)[[D

    move-result-object v5

    invoke-static {v0, v5}, Lcom/prismraw/camera/DngColor;->product([[D[[D)[[D

    move-result-object v0

    invoke-static {v1, v0}, Lcom/prismraw/camera/DngColor;->product([[D[[D)[[D

    move-result-object v0

    invoke-static {v2, v0}, Lcom/prismraw/camera/DngColor;->product([[D[[D)[[D

    move-result-object v0

    const/16 v1, 0x9

    new-array v1, v1, [Landroid/util/Rational;

    move v2, v12

    :goto_6
    if-ge v2, v4, :cond_b

    aget-object v5, v0, v2

    aget-wide v5, v5, v12

    aget-object v7, v0, v2

    aget-wide v7, v7, v13

    add-double/2addr v5, v7

    aget-object v7, v0, v2

    aget-wide v7, v7, v14

    add-double/2addr v5, v7

    const-wide v7, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpl-double v7, v5, v7

    if-lez v7, :cond_a

    move v7, v12

    :goto_7
    if-ge v7, v4, :cond_9

    mul-int/lit8 v8, v2, 0x3

    add-int/2addr v8, v7

    new-instance v9, Landroid/util/Rational;

    aget-object v10, v0, v2

    aget-wide v10, v10, v7

    div-double/2addr v10, v5

    const-wide v15, 0x412e848000000000L    # 1000000.0

    mul-double/2addr v10, v15

    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    long-to-int v10, v10

    const v11, 0xf4240

    invoke-direct {v9, v10, v11}, Landroid/util/Rational;-><init>(II)V

    aput-object v9, v1, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "5000K\u8272\u5f69\u77e9\u9635\u65e0\u6548"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 15
    :cond_b
    new-instance v0, Lcom/prismraw/camera/InstantWhiteBalance;

    new-instance v2, Landroid/hardware/camera2/params/RggbChannelVector;

    aget-wide v4, v3, v12

    double-to-float v4, v4

    aget-wide v5, v3, v13

    double-to-float v5, v5

    aget-wide v6, v3, v13

    double-to-float v6, v6

    aget-wide v7, v3, v14

    double-to-float v3, v7

    invoke-direct {v2, v4, v5, v6, v3}, Landroid/hardware/camera2/params/RggbChannelVector;-><init>(FFFF)V

    new-instance v3, Landroid/hardware/camera2/params/ColorSpaceTransform;

    invoke-direct {v3, v1}, Landroid/hardware/camera2/params/ColorSpaceTransform;-><init>([Landroid/util/Rational;)V

    invoke-direct {v0, v2, v3}, Lcom/prismraw/camera/InstantWhiteBalance;-><init>(Landroid/hardware/camera2/params/RggbChannelVector;Landroid/hardware/camera2/params/ColorSpaceTransform;)V

    return-object v0

    .line 12
    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u955c\u5934\u7f3a\u5c115000K\u6807\u5b9a"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :array_0
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 8
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
    .end array-data

    :array_2
    .array-data 8
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
    .end array-data
.end method

.method private static matrix(Landroid/hardware/camera2/params/ColorSpaceTransform;)[[D
    .locals 8

    .line 11
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/4 v2, 0x3

    aput v2, v0, v1

    const/4 v1, 0x0

    aput v2, v0, v1

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_1

    move v4, v1

    :goto_1
    if-ge v4, v2, :cond_0

    aget-object v5, v0, v3

    invoke-virtual {p0, v4, v3}, Landroid/hardware/camera2/params/ColorSpaceTransform;->getElement(II)Landroid/util/Rational;

    move-result-object v6

    invoke-virtual {v6}, Landroid/util/Rational;->doubleValue()D

    move-result-wide v6

    aput-wide v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method
