.class final Lcom/prismraw/camera/N7Job$Decoded;
.super Ljava/lang/Object;
.source "N7Job.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/N7Job;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Decoded"
.end annotation


# instance fields
.field final classic:Lorg/json/JSONArray;

.field final flip:I

.field final height:I

.field final metadata:Lorg/json/JSONObject;

.field final phase:[I

.field final width:I


# direct methods
.method constructor <init>(Lorg/json/JSONObject;[ILorg/json/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 517
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 518
    iput-object p1, p0, Lcom/prismraw/camera/N7Job$Decoded;->metadata:Lorg/json/JSONObject;

    .line 519
    iput-object p2, p0, Lcom/prismraw/camera/N7Job$Decoded;->phase:[I

    .line 520
    iput-object p3, p0, Lcom/prismraw/camera/N7Job$Decoded;->classic:Lorg/json/JSONArray;

    .line 521
    const-string p2, "width"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/prismraw/camera/N7Job$Decoded;->width:I

    .line 522
    const-string p2, "height"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/prismraw/camera/N7Job$Decoded;->height:I

    .line 523
    const-string p2, "flip"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/prismraw/camera/N7Job$Decoded;->flip:I

    .line 524
    return-void
.end method
