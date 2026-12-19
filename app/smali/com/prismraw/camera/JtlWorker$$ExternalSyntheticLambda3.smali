.class public final synthetic Lcom/prismraw/camera/JtlWorker$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/JtlWorker;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/JtlWorker;Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/JtlWorker$$ExternalSyntheticLambda3;->f$0:Lcom/prismraw/camera/JtlWorker;

    iput-object p2, p0, Lcom/prismraw/camera/JtlWorker$$ExternalSyntheticLambda3;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/prismraw/camera/JtlWorker$$ExternalSyntheticLambda3;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/prismraw/camera/JtlWorker$$ExternalSyntheticLambda3;->f$3:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/JtlWorker$$ExternalSyntheticLambda3;->f$0:Lcom/prismraw/camera/JtlWorker;

    iget-object v1, p0, Lcom/prismraw/camera/JtlWorker$$ExternalSyntheticLambda3;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/prismraw/camera/JtlWorker$$ExternalSyntheticLambda3;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/prismraw/camera/JtlWorker$$ExternalSyntheticLambda3;->f$3:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/JtlWorker;->lambda$emit$0$com-prismraw-camera-JtlWorker(Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    return-void
.end method
