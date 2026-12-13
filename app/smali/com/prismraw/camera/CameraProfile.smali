.class final Lcom/prismraw/camera/CameraProfile;
.super Ljava/lang/Object;
.source "CameraProfile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/prismraw/camera/CameraProfile$Tag;
    }
.end annotation


# instance fields
.field private final cameraId:Ljava/lang/String;

.field final dualGain:Lcom/prismraw/camera/DualGainProfile;

.field final name:Ljava/lang/String;

.field private final preview:Landroid/util/Size;

.field private final raw:Landroid/util/Size;

.field private final rawFormat:I

.field final sessionOpMode:I

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/prismraw/camera/CameraProfile$Tag;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/util/Size;ILandroid/util/Size;ILjava/util/List;Lcom/prismraw/camera/DualGainProfile;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/util/Size;",
            "I",
            "Landroid/util/Size;",
            "I",
            "Ljava/util/List<",
            "Lcom/prismraw/camera/CameraProfile$Tag;",
            ">;",
            "Lcom/prismraw/camera/DualGainProfile;",
            ")V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/prismraw/camera/CameraProfile;->cameraId:Ljava/lang/String;

    .line 24
    iput-object p2, p0, Lcom/prismraw/camera/CameraProfile;->name:Ljava/lang/String;

    .line 25
    iput-object p3, p0, Lcom/prismraw/camera/CameraProfile;->raw:Landroid/util/Size;

    .line 26
    iput p4, p0, Lcom/prismraw/camera/CameraProfile;->rawFormat:I

    .line 27
    iput-object p5, p0, Lcom/prismraw/camera/CameraProfile;->preview:Landroid/util/Size;

    .line 28
    iput p6, p0, Lcom/prismraw/camera/CameraProfile;->sessionOpMode:I

    .line 29
    iput-object p7, p0, Lcom/prismraw/camera/CameraProfile;->tags:Ljava/util/List;

    .line 30
    iput-object p8, p0, Lcom/prismraw/camera/CameraProfile;->dualGain:Lcom/prismraw/camera/DualGainProfile;

    .line 31
    return-void
.end method

.method static synthetic lambda$hasPhysicalParameters$2(Ljava/util/Set;Lcom/prismraw/camera/CameraProfile$Tag;)Z
    .locals 0

    .line 117
    iget-object p1, p1, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$hasSessionParameters$1(Lcom/prismraw/camera/CameraProfile$Tag;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Lcom/prismraw/camera/CameraProfile$Tag;->session:Z

    return p0
.end method

.method static synthetic lambda$parse$0(Lcom/prismraw/camera/CameraProfile$Tag;Lcom/prismraw/camera/CameraProfile$Tag;)Z
    .locals 0

    .line 62
    iget-object p1, p1, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    iget-object p0, p0, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static parse(Ljava/lang/String;)Lcom/prismraw/camera/CameraProfile;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 34
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 35
    const-string p0, "profileSchemaVersion"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 36
    :cond_0
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "\u4e0d\u652f\u6301\u7684\u955c\u5934\u914d\u7f6e\u7248\u672c"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 37
    :cond_1
    :goto_0
    const-string p0, "settings"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 38
    if-nez p0, :cond_2

    move-object p0, v0

    .line 39
    :cond_2
    const-string v1, "rawOutput"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 40
    const-string v2, "rawOutputAuto"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    move-object v1, v4

    .line 41
    :cond_3
    const-string v2, "viewfinderOutput"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 42
    invoke-static {v1}, Lcom/prismraw/camera/CameraProfile;->readSize(Lorg/json/JSONObject;)Landroid/util/Size;

    move-result-object v8

    invoke-static {v2}, Lcom/prismraw/camera/CameraProfile;->readSize(Lorg/json/JSONObject;)Landroid/util/Size;

    move-result-object v10

    .line 43
    nop

    .line 44
    const/16 v2, 0x20

    if-eqz v1, :cond_7

    .line 45
    const-string v5, "bits"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 46
    const/16 v5, 0x10

    if-ne v1, v5, :cond_4

    move v9, v2

    goto :goto_1

    .line 47
    :cond_4
    const/16 v5, 0xa

    if-ne v1, v5, :cond_5

    const/16 v1, 0x25

    move v9, v1

    goto :goto_1

    .line 48
    :cond_5
    const/16 v5, 0xc

    if-ne v1, v5, :cond_6

    const/16 v1, 0x26

    move v9, v1

    goto :goto_1

    .line 49
    :cond_6
    new-instance p0, Lorg/json/JSONException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e0d\u652f\u6301\u6b64 RAW \u4f4d\u6df1\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 44
    :cond_7
    move v9, v3

    .line 51
    :goto_1
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 52
    nop

    .line 53
    const-string v1, "vendorOverrides"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 54
    if-eqz v1, :cond_d

    const-string v5, "enabled"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 55
    const-string v5, "sessionOpMode"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_2

    :cond_8
    move v5, v3

    .line 56
    :goto_2
    if-eqz v5, :cond_a

    const v6, 0x8000

    if-lt v5, v6, :cond_9

    goto :goto_3

    .line 57
    :cond_9
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "\u6b64\u4f1a\u8bdd\u7c7b\u578b\u4e0d\u9002\u7528\u4e8e RAW \u9759\u6001\u62cd\u6444"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 58
    :cond_a
    :goto_3
    const-string v6, "requestTags"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 59
    if-eqz v1, :cond_c

    .line 60
    nop

    :goto_4
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_c

    .line 61
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v6}, Lcom/prismraw/camera/CameraProfile$Tag;->parse(Lorg/json/JSONObject;)Lcom/prismraw/camera/CameraProfile$Tag;

    move-result-object v6

    .line 62
    invoke-interface {v12}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v7

    new-instance v11, Lcom/prismraw/camera/CameraProfile$$ExternalSyntheticLambda1;

    invoke-direct {v11, v6}, Lcom/prismraw/camera/CameraProfile$$ExternalSyntheticLambda1;-><init>(Lcom/prismraw/camera/CameraProfile$Tag;)V

    invoke-interface {v7, v11}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v7

    if-nez v7, :cond_b

    .line 64
    invoke-interface {v12, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 63
    :cond_b
    new-instance p0, Lorg/json/JSONException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5382\u5546\u53c2\u6570\u91cd\u590d\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v6, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 68
    :cond_c
    move v11, v5

    goto :goto_5

    :cond_d
    move v11, v3

    :goto_5
    const-string v1, "cameraId"

    const-string v3, ""

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 69
    if-eqz v11, :cond_f

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_6

    .line 70
    :cond_e
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "\u5382\u5546\u4e13\u7528\u4f1a\u8bdd\u914d\u7f6e\u9700\u8981\u660e\u786e\u7684\u955c\u5934 ID"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 71
    :cond_f
    :goto_6
    const-string v1, "dualGainRaw"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 72
    nop

    .line 73
    if-eqz p0, :cond_11

    .line 74
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_10

    if-eqz v8, :cond_10

    if-ne v9, v2, :cond_10

    .line 76
    invoke-static {p0}, Lcom/prismraw/camera/DualGainProfile;->parse(Lorg/json/JSONObject;)Lcom/prismraw/camera/DualGainProfile;

    move-result-object v4

    move-object v13, v4

    goto :goto_7

    .line 75
    :cond_10
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "\u53cc\u589e\u76ca\u914d\u7f6e\u9700\u8981\u660e\u786e\u7684\u955c\u5934\u4e0e RAW_SENSOR \u51e0\u4f55\u5c3a\u5bf8"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 73
    :cond_11
    move-object v13, v4

    .line 78
    :goto_7
    new-instance p0, Lcom/prismraw/camera/CameraProfile;

    const-string v1, "name"

    const-string v2, "\u955c\u5934\u914d\u7f6e"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v5, p0

    invoke-direct/range {v5 .. v13}, Lcom/prismraw/camera/CameraProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/util/Size;ILandroid/util/Size;ILjava/util/List;Lcom/prismraw/camera/DualGainProfile;)V

    return-object p0
.end method

.method private static readSize(Lorg/json/JSONObject;)Landroid/util/Size;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 83
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 84
    :cond_0
    const-string v0, "width"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "height"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 85
    if-lez v0, :cond_1

    if-lez p0, :cond_1

    .line 86
    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, v0, p0}, Landroid/util/Size;-><init>(II)V

    return-object v1

    .line 85
    :cond_1
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "\u65e0\u6548\u7684\u6d41\u5c3a\u5bf8"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static vendorNames(Landroid/hardware/camera2/CameraCharacteristics;Z)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CameraCharacteristics;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 90
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCharacteristics;->getAvailableSessionKeys()Ljava/util/List;

    move-result-object p0

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCharacteristics;->getAvailableCaptureRequestKeys()Ljava/util/List;

    move-result-object p0

    .line 92
    :goto_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 93
    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 94
    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 95
    :cond_2
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 96
    return-object p1
.end method


# virtual methods
.method apply(Landroid/hardware/camera2/CaptureRequest$Builder;Z)V
    .locals 3

    .line 121
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->tags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/prismraw/camera/CameraProfile$Tag;

    if-eqz p2, :cond_1

    iget-boolean v2, v1, Lcom/prismraw/camera/CameraProfile$Tag;->session:Z

    if-eqz v2, :cond_0

    :cond_1
    invoke-virtual {v1, p1}, Lcom/prismraw/camera/CameraProfile$Tag;->apply(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    goto :goto_0

    .line 122
    :cond_2
    return-void
.end method

.method applyPhysical(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/String;Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->tags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/prismraw/camera/CameraProfile$Tag;

    iget-object v2, v1, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, p1, p2}, Lcom/prismraw/camera/CameraProfile$Tag;->applyPhysical(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/String;)V

    goto :goto_0

    .line 126
    :cond_1
    return-void
.end method

.method hasPhysicalParameters(Ljava/util/Set;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->tags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/prismraw/camera/CameraProfile$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lcom/prismraw/camera/CameraProfile$$ExternalSyntheticLambda2;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    return p1
.end method

.method hasSessionParameters()Z
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->tags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/prismraw/camera/CameraProfile$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/prismraw/camera/CameraProfile$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method supports(Lcom/prismraw/camera/CameraEngine$Lens;Lcom/prismraw/camera/CameraCatalog$Stream;)Z
    .locals 5

    .line 100
    invoke-virtual {p1}, Lcom/prismraw/camera/CameraEngine$Lens;->javaAvailable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 101
    :cond_0
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->cameraId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->cameraId:Ljava/lang/String;

    iget-object v2, p1, Lcom/prismraw/camera/CameraEngine$Lens;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->cameraId:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/prismraw/camera/CameraEngine$Lens;->openId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lcom/prismraw/camera/CameraEngine$Lens;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 102
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 103
    :cond_1
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->raw:Landroid/util/Size;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->raw:Landroid/util/Size;

    iget-object v2, p2, Lcom/prismraw/camera/CameraCatalog$Stream;->raw:Landroid/util/Size;

    invoke-virtual {v0, v2}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p2, Lcom/prismraw/camera/CameraCatalog$Stream;->format:I

    iget v2, p0, Lcom/prismraw/camera/CameraProfile;->rawFormat:I

    if-eq v0, v2, :cond_3

    :cond_2
    return v1

    .line 104
    :cond_3
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->preview:Landroid/util/Size;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->preview:Landroid/util/Size;

    iget-object v2, p2, Lcom/prismraw/camera/CameraCatalog$Stream;->preview:Landroid/util/Size;

    invoke-virtual {v0, v2}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_4
    iget-boolean v0, p2, Lcom/prismraw/camera/CameraCatalog$Stream;->preferredPreview:Z

    if-nez v0, :cond_5

    :goto_0
    return v1

    .line 105
    :cond_5
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->raw:Landroid/util/Size;

    if-nez v0, :cond_6

    invoke-virtual {p2}, Lcom/prismraw/camera/CameraCatalog$Stream;->highResolution()Z

    move-result v0

    if-eqz v0, :cond_6

    return v1

    .line 106
    :cond_6
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->tags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/prismraw/camera/CameraProfile$Tag;

    .line 107
    iget-object v3, p1, Lcom/prismraw/camera/CameraEngine$Lens;->vendorRequestKeys:Ljava/util/Set;

    iget-object v4, v2, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v1

    .line 108
    :cond_7
    iget-boolean v3, v2, Lcom/prismraw/camera/CameraProfile$Tag;->session:Z

    if-eqz v3, :cond_8

    iget-object v3, p1, Lcom/prismraw/camera/CameraEngine$Lens;->vendorSessionKeys:Ljava/util/Set;

    iget-object v2, v2, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    return v1

    .line 109
    :cond_8
    goto :goto_1

    .line 110
    :cond_9
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->dualGain:Lcom/prismraw/camera/DualGainProfile;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile;->dualGain:Lcom/prismraw/camera/DualGainProfile;

    invoke-virtual {v0, p1, p2}, Lcom/prismraw/camera/DualGainProfile;->supports(Lcom/prismraw/camera/CameraEngine$Lens;Lcom/prismraw/camera/CameraCatalog$Stream;)Z

    move-result p1

    if-nez p1, :cond_a

    return v1

    .line 111
    :cond_a
    const/4 p1, 0x1

    return p1
.end method
