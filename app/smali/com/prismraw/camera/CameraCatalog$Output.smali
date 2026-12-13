.class final Lcom/prismraw/camera/CameraCatalog$Output;
.super Ljava/lang/Object;
.source "CameraCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/CameraCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Output"
.end annotation


# static fields
.field static final DEFAULT:Lcom/prismraw/camera/CameraCatalog$Output;


# instance fields
.field final dcg:Lcom/prismraw/camera/VendorDcg;

.field final id:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final profile:Lcom/prismraw/camera/CameraProfile;

.field final rawId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 38
    new-instance v0, Lcom/prismraw/camera/CameraCatalog$Output;

    const-string v1, "\u9ed8\u8ba4 RAW"

    const/4 v2, 0x0

    const-string v3, "default"

    invoke-direct {v0, v3, v1, v2}, Lcom/prismraw/camera/CameraCatalog$Output;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/prismraw/camera/VendorDcg;)V

    sput-object v0, Lcom/prismraw/camera/CameraCatalog$Output;->DEFAULT:Lcom/prismraw/camera/CameraCatalog$Output;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/prismraw/camera/VendorDcg;)V
    .locals 1

    .line 44
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/prismraw/camera/CameraCatalog$Output;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/prismraw/camera/VendorDcg;Lcom/prismraw/camera/CameraProfile;)V

    .line 45
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/prismraw/camera/VendorDcg;Lcom/prismraw/camera/CameraProfile;)V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    if-nez p3, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Lcom/prismraw/camera/VendorDcg;->id()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/prismraw/camera/CameraCatalog$Output;->id:Ljava/lang/String;

    .line 49
    iput-object p1, p0, Lcom/prismraw/camera/CameraCatalog$Output;->rawId:Ljava/lang/String;

    .line 50
    iput-object p2, p0, Lcom/prismraw/camera/CameraCatalog$Output;->label:Ljava/lang/String;

    .line 51
    iput-object p3, p0, Lcom/prismraw/camera/CameraCatalog$Output;->dcg:Lcom/prismraw/camera/VendorDcg;

    .line 52
    iput-object p4, p0, Lcom/prismraw/camera/CameraCatalog$Output;->profile:Lcom/prismraw/camera/CameraProfile;

    .line 53
    return-void
.end method
