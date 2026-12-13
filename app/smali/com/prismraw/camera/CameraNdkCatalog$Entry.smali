.class final Lcom/prismraw/camera/CameraNdkCatalog$Entry;
.super Ljava/lang/Object;
.source "CameraNdkCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/CameraNdkCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final blackLevels:[I

.field final controls:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;>;"
        }
    .end annotation
.end field

.field final dynamicWhite:Z

.field final id:Ljava/lang/String;

.field final listed:Z

.field final outputs:[I

.field final physicalIds:[Ljava/lang/String;

.field private final sensor:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCharacteristics$Key<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final sessionFps:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Z[Ljava/lang/String;[I[[JIZZ)V
    .locals 16

    .line 32
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v1, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->controls:Ljava/util/Set;

    .line 28
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->sensor:Ljava/util/Map;

    .line 33
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->id:Ljava/lang/String;

    .line 34
    move/from16 v1, p2

    iput-boolean v1, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->listed:Z

    .line 35
    move-object/from16 v1, p3

    iput-object v1, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->physicalIds:[Ljava/lang/String;

    .line 36
    move-object/from16 v1, p4

    iput-object v1, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->outputs:[I

    .line 37
    move/from16 v1, p7

    iput-boolean v1, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->sessionFps:Z

    .line 38
    move/from16 v1, p8

    iput-boolean v1, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->dynamicWhite:Z

    .line 39
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/4 v2, 0x0

    aget-object v3, p5, v2

    invoke-static {v3}, Lcom/prismraw/camera/CameraNdkCatalog;->access$000([J)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 40
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/4 v3, 0x1

    aget-object v4, p5, v3

    invoke-static {v4}, Lcom/prismraw/camera/CameraNdkCatalog;->access$000([J)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 41
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/4 v4, 0x2

    aget-object v5, p5, v4

    invoke-static {v5}, Lcom/prismraw/camera/CameraNdkCatalog;->access$100([J)[F

    move-result-object v5

    invoke-direct {v0, v1, v5}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 42
    const/4 v1, 0x3

    aget-object v5, p5, v1

    invoke-static {v5, v4}, Lcom/prismraw/camera/CameraNdkCatalog;->access$200([JI)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 43
    aget-object v5, p5, v1

    aget-wide v5, v5, v2

    invoke-static {v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$300(J)F

    move-result v5

    aget-object v6, p5, v1

    aget-wide v6, v6, v3

    invoke-static {v6, v7}, Lcom/prismraw/camera/CameraNdkCatalog;->access$300(J)F

    move-result v6

    .line 44
    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-static {v6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 45
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    new-instance v8, Landroid/util/SizeF;

    invoke-direct {v8, v5, v6}, Landroid/util/SizeF;-><init>(FF)V

    invoke-direct {v0, v7, v8}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 47
    :cond_0
    const/4 v5, 0x4

    aget-object v6, p5, v5

    invoke-static {v6, v4}, Lcom/prismraw/camera/CameraNdkCatalog;->access$200([JI)Z

    move-result v6

    if-eqz v6, :cond_1

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    new-instance v7, Landroid/util/Size;

    aget-object v8, p5, v5

    aget-wide v8, v8, v2

    long-to-int v8, v8

    aget-object v9, p5, v5

    aget-wide v9, v9, v3

    long-to-int v9, v9

    invoke-direct {v7, v8, v9}, Landroid/util/Size;-><init>(II)V

    invoke-direct {v0, v6, v7}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 48
    :cond_1
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/4 v7, 0x5

    aget-object v7, p5, v7

    invoke-static {v7}, Lcom/prismraw/camera/CameraNdkCatalog;->access$400([J)Landroid/graphics/Rect;

    move-result-object v7

    invoke-direct {v0, v6, v7}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 49
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/4 v7, 0x6

    aget-object v7, p5, v7

    invoke-static {v7}, Lcom/prismraw/camera/CameraNdkCatalog;->access$400([J)Landroid/graphics/Rect;

    move-result-object v7

    invoke-direct {v0, v6, v7}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 50
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_COLOR_FILTER_ARRANGEMENT:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/4 v7, 0x7

    aget-object v7, p5, v7

    invoke-static {v7}, Lcom/prismraw/camera/CameraNdkCatalog;->access$000([J)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v0, v6, v7}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 51
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_WHITE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v7, 0x8

    aget-object v8, p5, v7

    invoke-static {v8}, Lcom/prismraw/camera/CameraNdkCatalog;->access$000([J)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v0, v6, v8}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 52
    const/16 v6, 0x9

    aget-object v8, p5, v6

    invoke-static {v8, v5}, Lcom/prismraw/camera/CameraNdkCatalog;->access$200([JI)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {v8}, Lcom/prismraw/camera/CameraNdkCatalog;->access$500([J)[I

    move-result-object v8

    goto :goto_0

    :cond_2
    const/4 v8, 0x0

    :goto_0
    iput-object v8, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->blackLevels:[I

    .line 53
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0xa

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$600([J)Landroid/hardware/camera2/params/ColorSpaceTransform;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 54
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0xb

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$600([J)Landroid/hardware/camera2/params/ColorSpaceTransform;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 55
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_CALIBRATION_TRANSFORM1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0xc

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$600([J)Landroid/hardware/camera2/params/ColorSpaceTransform;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 56
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_CALIBRATION_TRANSFORM2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0xd

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$600([J)Landroid/hardware/camera2/params/ColorSpaceTransform;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 57
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_FORWARD_MATRIX1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0xe

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$600([J)Landroid/hardware/camera2/params/ColorSpaceTransform;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 58
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_FORWARD_MATRIX2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0xf

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$600([J)Landroid/hardware/camera2/params/ColorSpaceTransform;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 59
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0x10

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$000([J)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 60
    const/16 v5, 0x11

    aget-object v6, p5, v5

    invoke-static {v6, v3}, Lcom/prismraw/camera/CameraNdkCatalog;->access$200([JI)Z

    move-result v6

    if-eqz v6, :cond_3

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    aget-object v5, p5, v5

    aget-wide v8, v5, v2

    long-to-int v5, v8

    int-to-byte v5, v5

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    invoke-direct {v0, v6, v5}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 61
    :cond_3
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_SENSITIVITY_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0x12

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$700([J)Landroid/util/Range;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 62
    const/16 v5, 0x13

    aget-object v6, p5, v5

    invoke-static {v6, v4}, Lcom/prismraw/camera/CameraNdkCatalog;->access$200([JI)Z

    move-result v6

    if-eqz v6, :cond_4

    aget-object v6, p5, v5

    aget-wide v8, v6, v2

    aget-object v6, p5, v5

    aget-wide v10, v6, v3

    cmp-long v6, v8, v10

    if-gtz v6, :cond_4

    .line 63
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_EXPOSURE_TIME_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    new-instance v8, Landroid/util/Range;

    aget-object v9, p5, v5

    aget-wide v9, v9, v2

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aget-object v5, p5, v5

    aget-wide v10, v5, v3

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-direct {v8, v9, v5}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-direct {v0, v6, v8}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 64
    :cond_4
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0x14

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$700([J)Landroid/util/Range;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 65
    const/16 v5, 0x15

    aget-object v6, p5, v5

    invoke-static {v6, v4}, Lcom/prismraw/camera/CameraNdkCatalog;->access$200([JI)Z

    move-result v6

    if-eqz v6, :cond_5

    aget-object v6, p5, v5

    aget-wide v8, v6, v3

    const-wide/16 v10, 0x0

    cmp-long v6, v8, v10

    if-eqz v6, :cond_5

    .line 66
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_STEP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    new-instance v8, Landroid/util/Rational;

    aget-object v9, p5, v5

    aget-wide v9, v9, v2

    long-to-int v9, v9

    aget-object v5, p5, v5

    aget-wide v10, v5, v3

    long-to-int v5, v10

    invoke-direct {v8, v9, v5}, Landroid/util/Rational;-><init>(II)V

    invoke-direct {v0, v6, v8}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 67
    :cond_5
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0x16

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$800([J)[Landroid/util/Range;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 68
    const/16 v5, 0x17

    aget-object v6, p5, v5

    invoke-static {v6, v3}, Lcom/prismraw/camera/CameraNdkCatalog;->access$200([JI)Z

    move-result v6

    if-eqz v6, :cond_7

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AWB_LOCK_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    aget-object v5, p5, v5

    aget-wide v8, v5, v2

    const-wide/16 v10, 0x1

    cmp-long v5, v8, v10

    if-nez v5, :cond_6

    move v5, v3

    goto :goto_1

    :cond_6
    move v5, v2

    :goto_1
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-direct {v0, v6, v5}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 69
    :cond_7
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AF_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v6, 0x18

    aget-object v6, p5, v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$500([J)[I

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 70
    const/16 v5, 0x19

    aget-object v6, p5, v5

    invoke-static {v6, v1}, Lcom/prismraw/camera/CameraNdkCatalog;->access$200([JI)Z

    move-result v1

    if-eqz v1, :cond_8

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AF:Landroid/hardware/camera2/CameraCharacteristics$Key;

    aget-object v5, p5, v5

    aget-wide v4, v5, v4

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 71
    :cond_8
    const/16 v1, 0x1a

    aget-object v4, p5, v1

    invoke-static {v4, v3}, Lcom/prismraw/camera/CameraNdkCatalog;->access$200([JI)Z

    move-result v4

    if-eqz v4, :cond_9

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_MINIMUM_FOCUS_DISTANCE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    aget-object v1, p5, v1

    aget-wide v5, v1, v2

    invoke-static {v5, v6}, Lcom/prismraw/camera/CameraNdkCatalog;->access$300(J)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 72
    :cond_9
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->STATISTICS_INFO_AVAILABLE_LENS_SHADING_MAP_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v4, 0x1b

    aget-object v4, p5, v4

    invoke-static {v4}, Lcom/prismraw/camera/CameraNdkCatalog;->access$500([J)[I

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 73
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v4, 0x1c

    aget-object v4, p5, v4

    invoke-static {v4}, Lcom/prismraw/camera/CameraNdkCatalog;->access$500([J)[I

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 74
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->STATISTICS_INFO_AVAILABLE_OIS_DATA_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/16 v4, 0x1d

    aget-object v4, p5, v4

    invoke-static {v4}, Lcom/prismraw/camera/CameraNdkCatalog;->access$500([J)[I

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V

    .line 76
    sget-object v8, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v9, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v10, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v11, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v12, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v13, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v14, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v15, Landroid/hardware/camera2/CaptureRequest;->STATISTICS_OIS_DATA_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    filled-new-array/range {v8 .. v15}, [Landroid/hardware/camera2/CaptureRequest$Key;

    move-result-object v1

    .line 80
    nop

    :goto_2
    if-ge v2, v7, :cond_b

    .line 81
    shl-int v4, v3, v2

    and-int v4, p6, v4

    if-eqz v4, :cond_a

    iget-object v4, v0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->controls:Ljava/util/Set;

    aget-object v5, v1, v2

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 80
    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 82
    :cond_b
    return-void
.end method

.method private put(Landroid/hardware/camera2/CameraCharacteristics$Key;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CameraCharacteristics$Key<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 90
    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->sensor:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    :cond_0
    return-void
.end method


# virtual methods
.method get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CameraCharacteristics$Key<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->sensor:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method outputSizes(I)[Landroid/util/Size;
    .locals 7

    .line 94
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 95
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    add-int/lit8 v3, v2, 0x2

    iget-object v4, p0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->outputs:[I

    array-length v4, v4

    if-ge v3, v4, :cond_1

    .line 96
    iget-object v4, p0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->outputs:[I

    aget v4, v4, v2

    if-ne v4, p1, :cond_0

    iget-object v4, p0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->outputs:[I

    add-int/lit8 v5, v2, 0x1

    aget v4, v4, v5

    if-lez v4, :cond_0

    iget-object v4, p0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->outputs:[I

    aget v4, v4, v3

    if-lez v4, :cond_0

    .line 97
    new-instance v4, Landroid/util/Size;

    iget-object v6, p0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->outputs:[I

    aget v5, v6, v5

    iget-object v6, p0, Lcom/prismraw/camera/CameraNdkCatalog$Entry;->outputs:[I

    aget v3, v6, v3

    invoke-direct {v4, v5, v3}, Landroid/util/Size;-><init>(II)V

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 95
    :cond_0
    add-int/lit8 v2, v2, 0x3

    goto :goto_0

    .line 100
    :cond_1
    new-array p1, v1, [Landroid/util/Size;

    invoke-interface {v0, p1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/util/Size;

    return-object p1
.end method
