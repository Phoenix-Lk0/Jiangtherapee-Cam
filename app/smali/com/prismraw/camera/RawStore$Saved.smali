.class final Lcom/prismraw/camera/RawStore$Saved;
.super Ljava/lang/Object;
.source "RawStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/RawStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Saved"
.end annotation


# instance fields
.field final metadata:Lorg/json/JSONObject;

.field final name:Ljava/lang/String;

.field final uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/net/Uri;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/RawStore$Saved;->uri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/prismraw/camera/RawStore$Saved;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/prismraw/camera/RawStore$Saved;->metadata:Lorg/json/JSONObject;

    return-void
.end method
