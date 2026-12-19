.class public final synthetic Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/prismraw/camera/JtlWorker$Listener;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/ColorActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/ColorActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda11;->f$0:Lcom/prismraw/camera/ColorActivity;

    return-void
.end method


# virtual methods
.method public final event(Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda11;->f$0:Lcom/prismraw/camera/ColorActivity;

    invoke-virtual {v0, p1, p2, p3}, Lcom/prismraw/camera/ColorActivity;->receive(Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    return-void
.end method
