.class final Lcom/prismraw/camera/CameraNdkCatalog;
.super Ljava/lang/Object;
.source "CameraNdkCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/prismraw/camera/CameraNdkCatalog$Entry;
    }
.end annotation


# static fields
.field private static final AVAILABLE:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 154
    nop

    .line 156
    :try_start_0
    const-string v0, "JCamCameraCatalog"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    .line 157
    nop

    .line 160
    const/4 v0, 0x1

    goto :goto_0

    .line 158
    :catch_0
    move-exception v0

    .line 159
    const-string v1, "JCamCamera"

    const-string v2, "NDK catalog unavailable"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 161
    :goto_0
    sput-boolean v0, Lcom/prismraw/camera/CameraNdkCatalog;->AVAILABLE:Z

    .line 162
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000([J)Ljava/lang/Integer;
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/prismraw/camera/CameraNdkCatalog;->integer([J)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100([J)[F
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/prismraw/camera/CameraNdkCatalog;->floats([J)[F

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200([JI)Z
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/prismraw/camera/CameraNdkCatalog;->length([JI)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(J)F
    .locals 0

    .line 20
    invoke-static {p0, p1}, Lcom/prismraw/camera/CameraNdkCatalog;->f32(J)F

    move-result p0

    return p0
.end method

.method static synthetic access$400([J)Landroid/graphics/Rect;
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/prismraw/camera/CameraNdkCatalog;->rect([J)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500([J)[I
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/prismraw/camera/CameraNdkCatalog;->ints([J)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600([J)Landroid/hardware/camera2/params/ColorSpaceTransform;
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/prismraw/camera/CameraNdkCatalog;->matrix([J)Landroid/hardware/camera2/params/ColorSpaceTransform;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700([J)Landroid/util/Range;
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/prismraw/camera/CameraNdkCatalog;->range([J)Landroid/util/Range;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800([J)[Landroid/util/Range;
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/prismraw/camera/CameraNdkCatalog;->fpsRanges([J)[Landroid/util/Range;

    move-result-object p0

    return-object p0
.end method

.method static available()Z
    .locals 1

    .line 169
    sget-boolean v0, Lcom/prismraw/camera/CameraNdkCatalog;->AVAILABLE:Z

    return v0
.end method

.method private static f32(J)F
    .locals 0

    .line 117
    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method private static floats([J)[F
    .locals 5

    .line 121
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 122
    :cond_0
    array-length v0, p0

    new-array v1, v0, [F

    .line 123
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-wide v3, p0, v2

    invoke-static {v3, v4}, Lcom/prismraw/camera/CameraNdkCatalog;->f32(J)F

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 124
    :cond_1
    return-object v1
.end method

.method private static fpsRanges([J)[Landroid/util/Range;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J)[",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 143
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    array-length v1, p0

    rem-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_0

    goto :goto_1

    .line 144
    :cond_0
    array-length v1, p0

    div-int/lit8 v1, v1, 0x2

    new-array v2, v1, [Landroid/util/Range;

    .line 145
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    .line 146
    mul-int/lit8 v4, v3, 0x2

    aget-wide v5, p0, v4

    add-int/lit8 v7, v4, 0x1

    aget-wide v8, p0, v7

    cmp-long v5, v5, v8

    if-lez v5, :cond_1

    return-object v0

    .line 147
    :cond_1
    new-instance v5, Landroid/util/Range;

    aget-wide v8, p0, v4

    long-to-int v4, v8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aget-wide v6, p0, v7

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v5, v4, v6}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    aput-object v5, v2, v3

    .line 145
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 149
    :cond_2
    return-object v2

    .line 143
    :cond_3
    :goto_1
    return-object v0
.end method

.method private static integer([J)Ljava/lang/Integer;
    .locals 2

    .line 109
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/prismraw/camera/CameraNdkCatalog;->length([JI)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    aget-wide v0, p0, v0

    long-to-int p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static ints([J)[I
    .locals 1

    .line 113
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/util/Arrays;->stream([J)Ljava/util/stream/LongStream;

    move-result-object p0

    new-instance v0, Lcom/prismraw/camera/CameraNdkCatalog$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/prismraw/camera/CameraNdkCatalog$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/LongStream;->mapToInt(Ljava/util/function/LongToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static synthetic lambda$ints$0(J)I
    .locals 0

    .line 113
    long-to-int p0, p0

    return p0
.end method

.method private static length([JI)Z
    .locals 0

    .line 105
    if-eqz p0, :cond_0

    array-length p0, p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static matrix([J)Landroid/hardware/camera2/params/ColorSpaceTransform;
    .locals 1

    .line 134
    const/16 v0, 0x12

    invoke-static {p0, v0}, Lcom/prismraw/camera/CameraNdkCatalog;->length([JI)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/hardware/camera2/params/ColorSpaceTransform;

    invoke-static {p0}, Lcom/prismraw/camera/CameraNdkCatalog;->ints([J)[I

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/hardware/camera2/params/ColorSpaceTransform;-><init>([I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static range([J)Landroid/util/Range;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J)",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 138
    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/prismraw/camera/CameraNdkCatalog;->length([JI)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    aget-wide v1, p0, v0

    const/4 v3, 0x1

    aget-wide v4, p0, v3

    cmp-long v1, v1, v4

    if-gtz v1, :cond_0

    new-instance v1, Landroid/util/Range;

    aget-wide v4, p0, v0

    long-to-int v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aget-wide v2, p0, v3

    long-to-int p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {v1, v0, p0}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method private static native read()[Lcom/prismraw/camera/CameraNdkCatalog$Entry;
.end method

.method private static rect([J)Landroid/graphics/Rect;
    .locals 6

    .line 128
    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/prismraw/camera/CameraNdkCatalog;->length([JI)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 129
    :cond_0
    const/4 v0, 0x0

    aget-wide v0, p0, v0

    long-to-int v0, v0

    const/4 v1, 0x1

    aget-wide v1, p0, v1

    long-to-int v1, v1

    .line 130
    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x2

    aget-wide v3, p0, v3

    long-to-int v3, v3

    add-int/2addr v3, v0

    const/4 v4, 0x3

    aget-wide v4, p0, v4

    long-to-int p0, v4

    add-int/2addr p0, v1

    invoke-direct {v2, v0, v1, v3, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v2
.end method

.method static scan()[Lcom/prismraw/camera/CameraNdkCatalog$Entry;
    .locals 1

    .line 165
    sget-boolean v0, Lcom/prismraw/camera/CameraNdkCatalog;->AVAILABLE:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/prismraw/camera/CameraNdkCatalog;->read()[Lcom/prismraw/camera/CameraNdkCatalog$Entry;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
