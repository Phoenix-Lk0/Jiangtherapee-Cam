.class final Lcom/prismraw/camera/CameraProfile$Tag;
.super Ljava/lang/Object;
.source "CameraProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/CameraProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tag"
.end annotation


# instance fields
.field final name:Ljava/lang/String;

.field final session:Z

.field private final type:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final value:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Ljava/lang/String;ZLjava/lang/Class;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    iput-object p1, p0, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    .line 136
    iput-boolean p2, p0, Lcom/prismraw/camera/CameraProfile$Tag;->session:Z

    .line 137
    iput-object p3, p0, Lcom/prismraw/camera/CameraProfile$Tag;->type:Ljava/lang/Class;

    .line 138
    iput-object p4, p0, Lcom/prismraw/camera/CameraProfile$Tag;->value:Ljava/lang/Object;

    .line 139
    return-void
.end method

.method private static byteValue(Ljava/lang/String;)B
    .locals 1

    .line 179
    invoke-static {p0}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 180
    const/16 v0, -0x80

    if-lt p0, v0, :cond_0

    const/16 v0, 0xff

    if-gt p0, v0, :cond_0

    .line 181
    int-to-byte p0, p0

    return p0

    .line 180
    :cond_0
    new-instance p0, Ljava/lang/NumberFormatException;

    invoke-direct {p0}, Ljava/lang/NumberFormatException;-><init>()V

    throw p0
.end method

.method private static finite(Ljava/lang/String;)F
    .locals 1

    .line 185
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    .line 186
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 187
    return p0

    .line 186
    :cond_0
    new-instance p0, Ljava/lang/NumberFormatException;

    invoke-direct {p0}, Ljava/lang/NumberFormatException;-><init>()V

    throw p0
.end method

.method static parse(Lorg/json/JSONObject;)Lcom/prismraw/camera/CameraProfile$Tag;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 142
    const-string v0, "keyName"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 143
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "android."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "motioncam."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 145
    const-string v1, "isSessionKey"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 146
    const-string v2, "valueType"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 147
    const-string v3, "value"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 148
    const-string v3, ","

    const/4 v4, -0x1

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 150
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x0

    sparse-switch v5, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v5, "i64[]"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x5

    goto :goto_0

    :sswitch_1
    const-string v5, "i32[]"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :sswitch_2
    const-string v5, "float"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x2

    goto :goto_0

    :sswitch_3
    const-string v5, "u8[]"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x7

    goto :goto_0

    :sswitch_4
    const-string v5, "i64"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :sswitch_5
    const-string v5, "i32"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v4, v6

    goto :goto_0

    :sswitch_6
    const-string v5, "u8"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x3

    goto :goto_0

    :sswitch_7
    const-string v5, "float[]"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x6

    :goto_0
    packed-switch v4, :pswitch_data_0

    .line 171
    new-instance p0, Lorg/json/JSONException;

    goto/16 :goto_5

    .line 168
    :pswitch_0
    array-length p0, v3

    new-array v2, p0, [B

    .line 169
    nop

    :goto_1
    if-ge v6, p0, :cond_1

    aget-object v4, v3, v6

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/prismraw/camera/CameraProfile$Tag;->byteValue(Ljava/lang/String;)B

    move-result v4

    aput-byte v4, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 170
    :cond_1
    new-instance p0, Lcom/prismraw/camera/CameraProfile$Tag;

    const-class v3, [B

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/prismraw/camera/CameraProfile$Tag;-><init>(Ljava/lang/String;ZLjava/lang/Class;Ljava/lang/Object;)V

    return-object p0

    .line 164
    :pswitch_1
    array-length p0, v3

    new-array v2, p0, [F

    .line 165
    nop

    :goto_2
    if-ge v6, p0, :cond_2

    aget-object v4, v3, v6

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/prismraw/camera/CameraProfile$Tag;->finite(Ljava/lang/String;)F

    move-result v4

    aput v4, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 166
    :cond_2
    new-instance p0, Lcom/prismraw/camera/CameraProfile$Tag;

    const-class v3, [F

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/prismraw/camera/CameraProfile$Tag;-><init>(Ljava/lang/String;ZLjava/lang/Class;Ljava/lang/Object;)V

    return-object p0

    .line 160
    :pswitch_2
    array-length p0, v3

    new-array v2, p0, [J

    .line 161
    nop

    :goto_3
    if-ge v6, p0, :cond_3

    aget-object v4, v3, v6

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    aput-wide v4, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 162
    :cond_3
    new-instance p0, Lcom/prismraw/camera/CameraProfile$Tag;

    const-class v3, [J

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/prismraw/camera/CameraProfile$Tag;-><init>(Ljava/lang/String;ZLjava/lang/Class;Ljava/lang/Object;)V

    return-object p0

    .line 156
    :pswitch_3
    array-length p0, v3

    new-array v2, p0, [I

    .line 157
    nop

    :goto_4
    if-ge v6, p0, :cond_4

    aget-object v4, v3, v6

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 158
    :cond_4
    new-instance p0, Lcom/prismraw/camera/CameraProfile$Tag;

    const-class v3, [I

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/prismraw/camera/CameraProfile$Tag;-><init>(Ljava/lang/String;ZLjava/lang/Class;Ljava/lang/Object;)V

    return-object p0

    .line 154
    :pswitch_4
    new-instance v2, Lcom/prismraw/camera/CameraProfile$Tag;

    const-class v3, Ljava/lang/Byte;

    invoke-static {p0}, Lcom/prismraw/camera/CameraProfile$Tag;->byteValue(Ljava/lang/String;)B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    invoke-direct {v2, v0, v1, v3, p0}, Lcom/prismraw/camera/CameraProfile$Tag;-><init>(Ljava/lang/String;ZLjava/lang/Class;Ljava/lang/Object;)V

    return-object v2

    .line 153
    :pswitch_5
    new-instance v2, Lcom/prismraw/camera/CameraProfile$Tag;

    const-class v3, Ljava/lang/Float;

    invoke-static {p0}, Lcom/prismraw/camera/CameraProfile$Tag;->finite(Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-direct {v2, v0, v1, v3, p0}, Lcom/prismraw/camera/CameraProfile$Tag;-><init>(Ljava/lang/String;ZLjava/lang/Class;Ljava/lang/Object;)V

    return-object v2

    .line 152
    :pswitch_6
    new-instance v2, Lcom/prismraw/camera/CameraProfile$Tag;

    const-class v3, Ljava/lang/Long;

    invoke-static {p0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-direct {v2, v0, v1, v3, p0}, Lcom/prismraw/camera/CameraProfile$Tag;-><init>(Ljava/lang/String;ZLjava/lang/Class;Ljava/lang/Object;)V

    return-object v2

    .line 151
    :pswitch_7
    new-instance v2, Lcom/prismraw/camera/CameraProfile$Tag;

    const-class v3, Ljava/lang/Integer;

    invoke-static {p0}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {v2, v0, v1, v3, p0}, Lcom/prismraw/camera/CameraProfile$Tag;-><init>(Ljava/lang/String;ZLjava/lang/Class;Ljava/lang/Object;)V

    return-object v2

    .line 171
    :goto_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u672a\u77e5\u53c2\u6570\u7c7b\u578b\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    :catch_0
    move-exception p0

    .line 174
    new-instance p0, Lorg/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u65e0\u6548\u53c2\u6570\u503c\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 144
    :cond_5
    new-instance p0, Lorg/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b64\u914d\u7f6e\u9879\u4e0d\u662f\u76f8\u673a\u5382\u5546\u53c2\u6570\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    :sswitch_data_0
    .sparse-switch
        -0x2daef942 -> :sswitch_7
        0xe63 -> :sswitch_6
        0x19088 -> :sswitch_5
        0x190e7 -> :sswitch_4
        0x360d05 -> :sswitch_3
        0x5d0225c -> :sswitch_2
        0x5df99ea -> :sswitch_1
        0x5e0fe89 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method apply(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 3

    .line 192
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v1, p0, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/prismraw/camera/CameraProfile$Tag;->type:Ljava/lang/Class;

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/prismraw/camera/CameraProfile$Tag;->value:Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 193
    return-void
.end method

.method applyPhysical(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/String;)V
    .locals 3

    .line 197
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v1, p0, Lcom/prismraw/camera/CameraProfile$Tag;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/prismraw/camera/CameraProfile$Tag;->type:Ljava/lang/Class;

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/prismraw/camera/CameraProfile$Tag;->value:Ljava/lang/Object;

    invoke-virtual {p1, v0, v1, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->setPhysicalCameraKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;Ljava/lang/String;)Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 198
    return-void
.end method
