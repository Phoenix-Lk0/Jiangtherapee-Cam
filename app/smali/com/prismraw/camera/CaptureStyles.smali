.class final Lcom/prismraw/camera/CaptureStyles;
.super Ljava/lang/Object;
.source "CaptureStyles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/prismraw/camera/CaptureStyles$Selection;,
        Lcom/prismraw/camera/CaptureStyles$Shot;
    }
.end annotation


# static fields
.field static final DAYLIGHT:I = 0x6

.field static final FILM:I = 0x1

.field static final GREEN_MONO:I = 0x2

.field static final JTL:I = 0x9

.field static final LOW_LIGHT:I = 0x7

.field static final NONE:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static instantPreset(I)Ljava/lang/String;
    .locals 1

    .line 21
    const/4 v0, 0x6

    if-ne p0, v0, :cond_0

    const-string p0, "high"

    return-object p0

    .line 22
    :cond_0
    const/4 v0, 0x7

    if-ne p0, v0, :cond_1

    const-string p0, "low"

    return-object p0

    .line 23
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static jtlProfile(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    const-string p0, "vivid"

    return-object p0
.end method

.method static synthetic lambda$show$0(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 67
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$show$1(Lcom/prismraw/camera/CaptureStyles$Selection;ILandroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 71
    const/4 p3, 0x0

    invoke-interface {p0, p3, p1}, Lcom/prismraw/camera/CaptureStyles$Selection;->apply(II)V

    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$show$2(Landroid/app/Activity;Ljava/lang/String;Lcom/prismraw/camera/CaptureStyles$Selection;ILandroid/app/Dialog;Landroid/view/View;)V
    .locals 1

    .line 74
    const-string p5, "processing"

    const/4 v0, 0x0

    invoke-virtual {p0, p5, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p5, "jtlLook"

    invoke-interface {p0, p5, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 p0, 0x9

    invoke-interface {p2, p0, p3}, Lcom/prismraw/camera/CaptureStyles$Selection;->apply(II)V

    invoke-virtual {p4}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$show$3(Lcom/prismraw/camera/CaptureStyles$Selection;IILandroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 81
    invoke-interface {p0, p1, p2}, Lcom/prismraw/camera/CaptureStyles$Selection;->apply(II)V

    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$show$4(Lcom/prismraw/camera/CaptureStyles$Selection;ILandroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 116
    const/4 p3, 0x1

    invoke-interface {p0, p3, p1}, Lcom/prismraw/camera/CaptureStyles$Selection;->apply(II)V

    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$show$5(Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;I)V
    .locals 2

    .line 123
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    sub-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    const/4 p1, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p0, p2, p1}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    return-void
.end method

.method static show(Landroid/app/Activity;IILcom/prismraw/camera/CaptureStyles$Selection;)V
    .locals 24

    .line 55
    move-object/from16 v6, p0

    move/from16 v7, p1

    move/from16 v8, p2

    move-object/from16 v9, p3

    new-instance v10, Landroid/app/Dialog;

    const v0, 0x1030228

    invoke-direct {v10, v6, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 56
    invoke-static/range {p0 .. p0}, Lcom/prismraw/camera/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 57
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v6, v0}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 58
    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v6, v12}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v11, v0, v1, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 59
    const v0, -0xdfdee1

    const/16 v1, 0x18

    invoke-static {v6, v0, v1}, Lcom/prismraw/camera/Ui;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 60
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 61
    const v1, -0x88898f

    const/4 v13, 0x2

    invoke-static {v6, v1, v13}, Lcom/prismraw/camera/Ui;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 62
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-static {v6, v2}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v6, v3}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 63
    const/4 v14, 0x1

    iput v14, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 64
    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    invoke-static/range {p0 .. p0}, Lcom/prismraw/camera/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 66
    const-string v1, "\u6ee4\u955c\u5e93"

    const/16 v15, 0x16

    const v5, -0xc0b11

    invoke-static {v6, v1, v15, v5}, Lcom/prismraw/camera/Ui;->title(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v3, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v1, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda0;

    invoke-direct {v1, v10}, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;)V

    const-string v2, "\u6536\u8d77"

    invoke-static {v6, v2, v4, v14, v1}, Lcom/prismraw/camera/Ui;->button(Landroid/content/Context;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42800000    # 64.0f

    invoke-static {v6, v2}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v15, -0x1

    invoke-direct {v1, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    const-string v0, "\u7528\u4e8e\u5355\u5e27\u7167\u7247"

    const/16 v2, 0xc

    const v1, -0x595c62

    invoke-static {v6, v0, v2, v1}, Lcom/prismraw/camera/Ui;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    const/16 v0, 0x8

    invoke-static {v11, v0}, Lcom/prismraw/camera/Ui;->gap(Landroid/widget/LinearLayout;I)V

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u65e0\u6ee4\u955c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v19, "  \u2713"

    const-string v20, ""

    if-nez v7, :cond_0

    move-object/from16 v3, v19

    goto :goto_0

    :cond_0
    move-object/from16 v3, v20

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v7, :cond_1

    move v3, v14

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    new-instance v12, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda1;

    invoke-direct {v12, v9, v8, v10}, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda1;-><init>(Lcom/prismraw/camera/CaptureStyles$Selection;ILandroid/app/Dialog;)V

    invoke-static {v6, v1, v3, v14, v12}, Lcom/prismraw/camera/Ui;->button(Landroid/content/Context;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v6, v3}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v12, 0xe

    invoke-static {v11, v12}, Lcom/prismraw/camera/Ui;->gap(Landroid/widget/LinearLayout;I)V

    .line 72
    const-string v1, "JTL"

    const/16 v3, 0x10

    invoke-static {v6, v1, v3, v5}, Lcom/prismraw/camera/Ui;->title(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v11, v0}, Lcom/prismraw/camera/Ui;->gap(Landroid/widget/LinearLayout;I)V

    .line 73
    invoke-static/range {p0 .. p0}, Lcom/prismraw/camera/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    const-string v1, "processing"

    invoke-virtual {v6, v1, v4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v15, "vivid"

    move-object v1, v15

    move v0, v4

    :goto_2
    if-nez v0, :cond_5

    move-object v13, v15

    const/16 v3, 0x9

    if-ne v7, v3, :cond_2

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v14

    goto :goto_3

    :cond_2
    move v3, v4

    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v22, "\u751f\u52a8"

    move-object/from16 v5, v22

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_3

    move-object/from16 v5, v19

    goto :goto_4

    :cond_3
    move-object/from16 v5, v20

    :goto_4
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v4, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;

    move v12, v0

    move-object v0, v4

    move-object/from16 v17, v1

    move-object/from16 v1, p0

    move-object/from16 v23, v2

    move-object v2, v13

    move-object/from16 v18, v15

    move v15, v3

    move-object/from16 v3, p3

    move-object v8, v4

    move/from16 v4, p2

    move-object v9, v5

    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Ljava/lang/String;Lcom/prismraw/camera/CaptureStyles$Selection;ILandroid/app/Dialog;)V

    invoke-static {v6, v9, v15, v14, v8}, Lcom/prismraw/camera/Ui;->button(Landroid/content/Context;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "camera_jtl_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {v6, v2}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-ne v12, v14, :cond_4

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v6, v2}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_4
    move-object/from16 v2, v23

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v12, 0x1

    move/from16 v8, p2

    move-object/from16 v9, p3

    move v4, v3

    move-object/from16 v1, v17

    move-object/from16 v15, v18

    const/16 v3, 0x10

    const v5, -0xc0b11

    const/16 v12, 0xe

    const/4 v13, 0x2

    goto/16 :goto_2

    :cond_5
    move v3, v4

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v0, 0x12

    invoke-static {v11, v0}, Lcom/prismraw/camera/Ui;->gap(Landroid/widget/LinearLayout;I)V

    .line 75
    const-string v1, "JTL \u4fdd\u7559\u539f\u59cb DNG\uff0c\u5728\u56fe\u5e93\u70b9\u51fb\u201c\u5f00\u59cbJTL\u663e\u5f71\u201d\u3002"

    const/16 v2, 0xc

    const v4, -0x595c62

    invoke-static {v6, v1, v2, v4}, Lcom/prismraw/camera/Ui;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v11, v0}, Lcom/prismraw/camera/Ui;->gap(Landroid/widget/LinearLayout;I)V

    .line 76
    invoke-static/range {p0 .. p0}, Lcom/prismraw/camera/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 77
    const/4 v4, 0x2

    filled-new-array {v4}, [I

    move-result-object v5

    move v4, v3

    :goto_5
    if-ge v4, v14, :cond_b

    aget v8, v5, v4

    .line 78
    if-ne v7, v8, :cond_6

    move v9, v14

    goto :goto_6

    :cond_6
    move v9, v3

    .line 79
    :goto_6
    if-nez v8, :cond_7

    const-string v12, "\u539f\u8272"

    goto :goto_7

    :cond_7
    const-string v12, "\u7eff\u8272\u9ed1\u767d"

    .line 80
    :goto_7
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    if-eqz v9, :cond_8

    move-object/from16 v13, v19

    goto :goto_8

    :cond_8
    move-object/from16 v13, v20

    :goto_8
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;

    move/from16 v15, p2

    move-object/from16 v0, p3

    invoke-direct {v13, v0, v8, v15, v10}, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;-><init>(Lcom/prismraw/camera/CaptureStyles$Selection;IILandroid/app/Dialog;)V

    invoke-static {v6, v12, v3, v14, v13}, Lcom/prismraw/camera/Ui;->button(Landroid/content/Context;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v12

    .line 82
    invoke-virtual {v12, v9}, Landroid/widget/Button;->setSelected(Z)V

    .line 83
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "capture_mode_"

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 84
    if-eqz v9, :cond_9

    const v2, -0xbabbc0

    goto :goto_9

    :cond_9
    const v2, -0xd2d1d5

    :goto_9
    const/16 v9, 0xe

    invoke-static {v6, v2, v9}, Lcom/prismraw/camera/Ui;->ripple(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 85
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42480000    # 50.0f

    invoke-static {v6, v9}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 86
    const/4 v9, 0x2

    if-ne v8, v9, :cond_a

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v6, v8}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 87
    :cond_a
    invoke-virtual {v1, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    add-int/lit8 v4, v4, 0x1

    const/16 v0, 0x12

    const/16 v2, 0xc

    goto/16 :goto_5

    .line 89
    :cond_b
    move/from16 v15, p2

    move-object/from16 v0, p3

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    const/16 v1, 0x16

    invoke-static {v11, v1}, Lcom/prismraw/camera/Ui;->gap(Landroid/widget/LinearLayout;I)V

    .line 91
    const-string v1, "\u5149\u8c31\u80f6\u7247"

    const/16 v2, 0x10

    const v4, -0xc0b11

    invoke-static {v6, v1, v2, v4}, Lcom/prismraw/camera/Ui;->title(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    const/16 v1, 0xa

    invoke-static {v11, v1}, Lcom/prismraw/camera/Ui;->gap(Landroid/widget/LinearLayout;I)V

    .line 93
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v6}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 95
    invoke-static/range {p0 .. p0}, Lcom/prismraw/camera/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 96
    move v5, v3

    :goto_a
    sget-object v8, Lcom/prismraw/camera/FilmStocks;->NAMES:[Ljava/lang/String;

    array-length v8, v8

    if-ge v5, v8, :cond_11

    .line 97
    nop

    .line 98
    if-ne v7, v14, :cond_c

    if-ne v5, v15, :cond_c

    move v8, v14

    goto :goto_b

    :cond_c
    move v8, v3

    .line 99
    :goto_b
    sget-object v9, Lcom/prismraw/camera/FilmStocks;->COLORS:[I

    aget v9, v9, v5

    .line 100
    invoke-static/range {p0 .. p0}, Lcom/prismraw/camera/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v12

    .line 101
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "stock_choice_"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 102
    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 103
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 104
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v13, Lcom/prismraw/camera/FilmStocks;->NAMES:[Ljava/lang/String;

    aget-object v13, v13, v5

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v8, :cond_d

    const-string v13, "\uff0c\u5df2\u9009\u4e2d"

    goto :goto_c

    :cond_d
    move-object/from16 v13, v20

    :goto_c
    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 105
    if-eqz v8, :cond_e

    const v4, -0xb9bcc5

    goto :goto_d

    :cond_e
    const v4, -0xcfced3

    :goto_d
    const/16 v13, 0xc

    invoke-static {v6, v4, v13}, Lcom/prismraw/camera/Ui;->ripple(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 106
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v6, v4}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 107
    invoke-virtual {v12, v13, v13, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    invoke-static/range {p0 .. p0}, Lcom/prismraw/camera/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 109
    sget-object v16, Lcom/prismraw/camera/FilmStocks;->MAKERS:[Ljava/lang/String;

    aget-object v4, v16, v5

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4, v9}, Lcom/prismraw/camera/Ui;->overline(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v14, v3, v15, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v4, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    if-eqz v8, :cond_f

    const-string v4, "\u2713"

    const/16 v7, 0xe

    invoke-static {v6, v4, v7, v9}, Lcom/prismraw/camera/Ui;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_e

    :cond_f
    const/16 v7, 0xe

    .line 111
    :goto_e
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 112
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, 0x1

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v8, v13, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    sget-object v4, Lcom/prismraw/camera/FilmStocks;->NAMES:[Ljava/lang/String;

    aget-object v4, v4, v5

    const/16 v8, 0x12

    const v13, -0xc0b11

    invoke-static {v6, v4, v8, v13}, Lcom/prismraw/camera/Ui;->title(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 114
    const/16 v4, 0x8

    invoke-static {v12, v4}, Lcom/prismraw/camera/Ui;->gap(Landroid/widget/LinearLayout;I)V

    .line 115
    invoke-static {v12, v9}, Lcom/prismraw/camera/Ui;->line(Landroid/widget/LinearLayout;I)V

    .line 116
    new-instance v9, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda4;

    invoke-direct {v9, v0, v5, v10}, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda4;-><init>(Lcom/prismraw/camera/CaptureStyles$Selection;ILandroid/app/Dialog;)V

    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x43040000    # 132.0f

    invoke-static {v6, v4}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v7, 0x42b40000    # 90.0f

    invoke-static {v6, v7}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v9, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 118
    if-lez v5, :cond_10

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v6, v4}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_f

    :cond_10
    const/high16 v4, 0x41000000    # 8.0f

    .line 119
    :goto_f
    invoke-virtual {v2, v12, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    add-int/lit8 v5, v5, 0x1

    move/from16 v7, p1

    move/from16 v15, p2

    move v4, v13

    const/4 v14, 0x1

    goto/16 :goto_a

    .line 121
    :cond_11
    const/4 v15, -0x2

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 122
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    move/from16 v0, p1

    const/4 v4, 0x1

    if-ne v0, v4, :cond_12

    new-instance v0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda5;

    move/from16 v4, p2

    move v5, v15

    invoke-direct {v0, v1, v2, v4}, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda5;-><init>(Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;I)V

    invoke-virtual {v1, v0}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    goto :goto_10

    :cond_12
    move v5, v15

    .line 124
    :goto_10
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 125
    invoke-virtual {v0, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 126
    invoke-virtual {v10, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 127
    invoke-virtual {v10}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 128
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 129
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 130
    const/4 v1, -0x1

    invoke-virtual {v0, v1, v5}, Landroid/view/Window;->setLayout(II)V

    .line 131
    const v1, 0x3ea3d70a    # 0.32f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 132
    invoke-virtual {v10}, Landroid/app/Dialog;->show()V

    .line 133
    return-void
.end method

.method static supported(I)Z
    .locals 2

    .line 17
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    if-eq p0, v0, :cond_1

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    const/16 v1, 0x9

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method
