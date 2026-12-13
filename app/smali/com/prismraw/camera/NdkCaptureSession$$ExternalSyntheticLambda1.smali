.class public final synthetic Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/NdkCaptureSession;

.field public final synthetic f$1:J

.field public final synthetic f$10:[I

.field public final synthetic f$11:[F

.field public final synthetic f$12:[F

.field public final synthetic f$2:J

.field public final synthetic f$3:J

.field public final synthetic f$4:I

.field public final synthetic f$5:F

.field public final synthetic f$6:I

.field public final synthetic f$7:I

.field public final synthetic f$8:I

.field public final synthetic f$9:I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/NdkCaptureSession;JJJIFIIII[I[F[F)V
    .locals 3

    .line 0
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$0:Lcom/prismraw/camera/NdkCaptureSession;

    move-wide v1, p2

    iput-wide v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$1:J

    move-wide v1, p4

    iput-wide v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$2:J

    move-wide v1, p6

    iput-wide v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$3:J

    move v1, p8

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$4:I

    move v1, p9

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$5:F

    move v1, p10

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$6:I

    move v1, p11

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$7:I

    move v1, p12

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$8:I

    move/from16 v1, p13

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$9:I

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$10:[I

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$11:[F

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$12:[F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$0:Lcom/prismraw/camera/NdkCaptureSession;

    iget-wide v2, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$1:J

    iget-wide v4, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$2:J

    iget-wide v6, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$3:J

    iget v8, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$4:I

    iget v9, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$5:F

    iget v10, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$6:I

    iget v11, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$7:I

    iget v12, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$8:I

    iget v13, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$9:I

    iget-object v14, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$10:[I

    iget-object v15, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$11:[F

    iget-object v0, v0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda1;->f$12:[F

    move-object/from16 v16, v0

    move-object v0, v1

    move-wide v1, v2

    move-wide v3, v4

    move-wide v5, v6

    move v7, v8

    move v8, v9

    move v9, v10

    move v10, v11

    move v11, v12

    move v12, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v16

    invoke-virtual/range {v0 .. v15}, Lcom/prismraw/camera/NdkCaptureSession;->lambda$onPreview$1$com-prismraw-camera-NdkCaptureSession(JJJIFIIII[I[F[F)V

    return-void
.end method
