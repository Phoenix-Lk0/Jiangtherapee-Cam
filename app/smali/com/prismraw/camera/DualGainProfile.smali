.class final Lcom/prismraw/camera/DualGainProfile;
.super Ljava/lang/Object;
.source "DualGainProfile.java"


# instance fields
.field final calibration:Lcom/prismraw/camera/DualGainFusion$Calibration;

.field final cfa:I

.field final device:Ljava/lang/String;

.field final evidence:Ljava/lang/String;

.field final isoMax:I

.field final isoMin:I

.field final maximumResolution:Z

.field final secondFormat:I


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIZLcom/prismraw/camera/DualGainFusion$Calibration;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/prismraw/camera/DualGainProfile;->device:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Lcom/prismraw/camera/DualGainProfile;->evidence:Ljava/lang/String;

    .line 23
    iput p3, p0, Lcom/prismraw/camera/DualGainProfile;->secondFormat:I

    .line 24
    iput p4, p0, Lcom/prismraw/camera/DualGainProfile;->isoMin:I

    .line 25
    iput p5, p0, Lcom/prismraw/camera/DualGainProfile;->isoMax:I

    .line 26
    iput p6, p0, Lcom/prismraw/camera/DualGainProfile;->cfa:I

    .line 27
    iput-boolean p7, p0, Lcom/prismraw/camera/DualGainProfile;->maximumResolution:Z

    .line 28
    iput-object p8, p0, Lcom/prismraw/camera/DualGainProfile;->calibration:Lcom/prismraw/camera/DualGainFusion$Calibration;

    .line 29
    return-void
.end method

.method static parse(Lorg/json/JSONObject;)Lcom/prismraw/camera/DualGainProfile;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 32
    move-object/from16 v0, p0

    const-string v1, "device"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 33
    const-string v1, "calibrationSource"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 34
    const-string v1, "lowRawBits"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 35
    const/16 v2, 0xa

    if-ne v1, v2, :cond_0

    const/16 v2, 0x25

    :goto_0
    move v5, v2

    goto :goto_1

    :cond_0
    const/16 v2, 0xc

    if-ne v1, v2, :cond_1

    const/16 v2, 0x26

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    goto :goto_0

    .line 36
    :goto_1
    const-string v2, "isoMin"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v2, "isoMax"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v2, "cfa"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 37
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v5, :cond_3

    if-lez v6, :cond_3

    if-lt v7, v6, :cond_3

    if-ltz v8, :cond_3

    const/4 v2, 0x3

    if-gt v8, v2, :cond_3

    .line 40
    :try_start_0
    new-instance v2, Lcom/prismraw/camera/DualGainFusion$Calibration;

    const-string v9, "blackHigh"

    .line 41
    invoke-static {v0, v9}, Lcom/prismraw/camera/DualGainProfile;->phases(Lorg/json/JSONObject;Ljava/lang/String;)[F

    move-result-object v10

    const-string v9, "blackLow"

    invoke-static {v0, v9}, Lcom/prismraw/camera/DualGainProfile;->phases(Lorg/json/JSONObject;Ljava/lang/String;)[F

    move-result-object v11

    const-string v9, "scaleHigh"

    invoke-static {v0, v9}, Lcom/prismraw/camera/DualGainProfile;->phases(Lorg/json/JSONObject;Ljava/lang/String;)[F

    move-result-object v12

    const-string v9, "scaleLow"

    invoke-static {v0, v9}, Lcom/prismraw/camera/DualGainProfile;->phases(Lorg/json/JSONObject;Ljava/lang/String;)[F

    move-result-object v13

    const-string v9, "transitionStart"

    .line 42
    invoke-static {v0, v9}, Lcom/prismraw/camera/DualGainProfile;->phases(Lorg/json/JSONObject;Ljava/lang/String;)[F

    move-result-object v14

    const-string v9, "transitionEnd"

    invoke-static {v0, v9}, Lcom/prismraw/camera/DualGainProfile;->phases(Lorg/json/JSONObject;Ljava/lang/String;)[F

    move-result-object v15

    const-string v9, "whiteHigh"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    const-string v9, "whiteLow"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    move-object v9, v2

    invoke-direct/range {v9 .. v17}, Lcom/prismraw/camera/DualGainFusion$Calibration;-><init>([F[F[F[F[F[FII)V

    .line 43
    iget v9, v2, Lcom/prismraw/camera/DualGainFusion$Calibration;->whiteLow:I

    const/4 v10, 0x1

    shl-int v1, v10, v1

    if-ge v9, v1, :cond_2

    .line 44
    new-instance v1, Lcom/prismraw/camera/DualGainProfile;

    const-string v9, "maximumResolution"

    .line 45
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v9

    move-object v0, v2

    move-object v2, v1

    move-object v10, v0

    invoke-direct/range {v2 .. v10}, Lcom/prismraw/camera/DualGainProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIZLcom/prismraw/camera/DualGainFusion$Calibration;)V

    .line 44
    return-object v1

    .line 43
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u4f4e\u589e\u76ca\u767d\u7535\u5e73\u8d85\u51fa\u4f4d\u6df1"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    :catch_0
    move-exception v0

    .line 47
    new-instance v1, Lorg/json/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53cc\u589e\u76ca\u6821\u51c6\u65e0\u6548\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 38
    :cond_3
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "\u53cc\u589e\u76ca\u955c\u5934\u7f3a\u5c11\u6709\u6548\u7684\u8bbe\u5907\u3001\u4f4d\u6df1\u6216\u6821\u51c6\u6761\u4ef6"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static phases(Lorg/json/JSONObject;Ljava/lang/String;)[F
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 52
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 53
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 54
    new-array p1, v1, [F

    .line 55
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v2

    double-to-float v2, v2

    aput v2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 56
    :cond_0
    return-object p1

    .line 53
    :cond_1
    new-instance p0, Lorg/json/JSONException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9700\u8981\u56db\u4e2a Bayer \u76f8\u4f4d\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method synthetic lambda$supports$0$com-prismraw-camera-DualGainProfile(Lcom/prismraw/camera/CameraCatalog$Stream;Lcom/prismraw/camera/CameraCatalog$Stream;)Z
    .locals 2

    .line 62
    iget v0, p2, Lcom/prismraw/camera/CameraCatalog$Stream;->format:I

    iget v1, p0, Lcom/prismraw/camera/DualGainProfile;->secondFormat:I

    if-ne v0, v1, :cond_0

    iget-object v0, p2, Lcom/prismraw/camera/CameraCatalog$Stream;->raw:Landroid/util/Size;

    iget-object v1, p1, Lcom/prismraw/camera/CameraCatalog$Stream;->raw:Landroid/util/Size;

    .line 63
    invoke-virtual {v0, v1}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p2, p2, Lcom/prismraw/camera/CameraCatalog$Stream;->maximumResolution:Z

    iget-boolean p1, p1, Lcom/prismraw/camera/CameraCatalog$Stream;->maximumResolution:Z

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 62
    :goto_0
    return p1
.end method

.method supports(Lcom/prismraw/camera/CameraEngine$Lens;Lcom/prismraw/camera/CameraCatalog$Stream;)Z
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/prismraw/camera/DualGainProfile;->device:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p2, Lcom/prismraw/camera/CameraCatalog$Stream;->maximumResolution:Z

    iget-boolean v1, p0, Lcom/prismraw/camera/DualGainProfile;->maximumResolution:Z

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/prismraw/camera/DualGainProfile;->cfa:I

    .line 61
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p1, Lcom/prismraw/camera/CameraEngine$Lens;->characteristics:Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_COLOR_FILTER_ARRANGEMENT:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 62
    :cond_0
    iget-object p1, p1, Lcom/prismraw/camera/CameraEngine$Lens;->streams:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/prismraw/camera/DualGainProfile$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/prismraw/camera/DualGainProfile$$ExternalSyntheticLambda0;-><init>(Lcom/prismraw/camera/DualGainProfile;Lcom/prismraw/camera/CameraCatalog$Stream;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    return p1

    .line 61
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method validate(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 68
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_WHITE_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 69
    if-nez p1, :cond_0

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_WHITE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 70
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget v1, p0, Lcom/prismraw/camera/DualGainProfile;->isoMin:I

    if-lt p2, v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget v0, p0, Lcom/prismraw/camera/DualGainProfile;->isoMax:I

    if-gt p2, v0, :cond_1

    iget-object p2, p0, Lcom/prismraw/camera/DualGainProfile;->calibration:Lcom/prismraw/camera/DualGainFusion$Calibration;

    iget p2, p2, Lcom/prismraw/camera/DualGainFusion$Calibration;->whiteHigh:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 72
    return-void

    .line 71
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u53cc\u589e\u76ca\u5e27\u8d85\u51fa\u955c\u5934\u6821\u51c6\u8303\u56f4"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
