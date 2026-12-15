.class public LOushaPort;
.super Ljava/lang/Object;
.source "OushaPort.java"


# static fields
.field private static sAppCtx:Landroid/content/Context;

.field private static sBannerHideAt:J

.field private static sBannerTv:Landroid/widget/TextView;

.field private static volatile sCurFix:Landroid/location/Location;

.field private static sLoopStarted:Z

.field private static sMain:Landroid/os/Handler;

.field private static volatile sRealFix:Landroid/location/Location;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 55
    const/4 v0, 0x0

    sput-object v0, LOushaPort;->sMain:Landroid/os/Handler;

    .line 56
    const/4 v1, 0x0

    sput-boolean v1, LOushaPort;->sLoopStarted:Z

    .line 57
    sput-object v0, LOushaPort;->sBannerTv:Landroid/widget/TextView;

    .line 58
    const-wide/16 v1, 0x0

    sput-wide v1, LOushaPort;->sBannerHideAt:J

    .line 59
    sput-object v0, LOushaPort;->sAppCtx:Landroid/content/Context;

    sput-object v0, LOushaPort;->sRealFix:Landroid/location/Location;

    sput-object v0, LOushaPort;->sCurFix:Landroid/location/Location;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/widget/TextView;
    .registers 1

    .line 32
    sget-object v0, LOushaPort;->sBannerTv:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$100()J
    .registers 2

    .line 32
    sget-wide v0, LOushaPort;->sBannerHideAt:J

    return-wide v0
.end method

.method static synthetic access$102(J)J
    .registers 2

    .line 32
    sput-wide p0, LOushaPort;->sBannerHideAt:J

    return-wide p0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 32
    invoke-static {}, LOushaPort;->mainHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method private static attachBanner(Landroid/app/Activity;)V
    .registers 9

    .line 117
    :try_start_0
    sget-object v0, LOushaPort;->sBannerTv:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    sget-object v0, LOushaPort;->sBannerTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    if-ne v0, p0, :cond_d

    return-void

    .line 118
    :cond_d
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 119
    if-nez v0, :cond_19

    return-void

    .line 120
    :cond_19
    const/16 v6, 0x10

    const/4 v7, 0x1

    const/16 v2, 0x11

    const/16 v3, 0x31

    const/16 v4, 0xa8

    const/16 v5, 0x10

    move-object v1, p0

    invoke-static/range {v1 .. v7}, LOushaPort;->mkTv(Landroid/app/Activity;IIIIIZ)Landroid/widget/TextView;

    move-result-object p0

    sput-object p0, LOushaPort;->sBannerTv:Landroid/widget/TextView;

    .line 121
    sget-object p0, LOushaPort;->sBannerTv:Landroid/widget/TextView;

    const v1, -0x3375b500    # -7.2505344E7f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 122
    sget-object p0, LOushaPort;->sBannerTv:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    goto :goto_3a

    .line 123
    :catchall_39
    move-exception v0

    :goto_3a
    nop

    .line 124
    return-void
.end method

.method public static demoTick()V
    .registers 1

    :try_start_0
    sget-object v0, LOushaPort;->sAppCtx:Landroid/content/Context;

    if-eqz v0, :cond_7

    invoke-static {v0}, LOushaDemo;->tick(Landroid/content/Context;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    :catchall_7
    :cond_7
    return-void
.end method

.method public static dispatchFix(Landroid/content/Context;Landroid/location/Location;)V
    .registers 2

    .line 82
    if-eqz p0, :cond_e

    if-nez p1, :cond_5

    goto :goto_e

    .line 83
    :cond_5
    :try_start_5
    sput-object p1, LOushaPort;->sCurFix:Landroid/location/Location;

    .line 84
    invoke-static {p0, p1}, LOushaPack;->onFix(Landroid/content/Context;Landroid/location/Location;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    .line 85
    goto :goto_c

    .line 86
    :catchall_b
    move-exception p0

    :goto_c
    nop

    .line 87
    return-void

    .line 82
    :cond_e
    :goto_e
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 110
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .registers 4

    .line 75
    nop

    .line 76
    const/4 v0, 0x0

    .line 77
    :goto_2
    if-eqz p0, :cond_1e

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0xc

    if-ge v0, v2, :cond_1e

    .line 78
    :try_start_a
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_11

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 79
    :cond_11
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1e

    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0
    :try_end_1b
    .catchall {:try_start_a .. :try_end_1b} :catchall_1d

    move v0, v1

    goto :goto_2

    .line 82
    :catchall_1d
    move-exception p0

    :cond_1e
    nop

    .line 83
    const/4 p0, 0x0

    return-object p0
.end method

.method public static flashBanner(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 129
    :try_start_0
    invoke-static {}, LOushaPort;->mainHandler()Landroid/os/Handler;

    move-result-object p0

    new-instance v0, LOushaPort$1;

    invoke-direct {v0, p1}, LOushaPort$1;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    goto :goto_e

    .line 139
    :catchall_d
    move-exception p0

    :goto_e
    nop

    .line 140
    return-void
.end method

.method public static fmtDist(D)Ljava/lang/String;
    .registers 5

    .line 161
    const-wide v0, 0x408f400000000000L    # 1000.0

    cmpg-double v2, p0, v0

    if-gez v2, :cond_1a

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.0f \u0645"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 162
    :cond_1a
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f \u0643\u0645"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static injectDemoFix(Landroid/content/Context;Landroid/location/Location;)V
    .registers 3

    if-eqz p1, :cond_d

    :try_start_2
    invoke-static {}, Lgx6;->getLocationManager()Lry3;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v0, p1}, Lry3;->notifyLocation(Landroid/location/Location;)V
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_c

    goto :goto_d

    :catchall_c
    move-exception v0

    :cond_d
    :goto_d
    return-void
.end method

.method private static mainHandler()Landroid/os/Handler;
    .registers 2

    .line 87
    sget-object v0, LOushaPort;->sMain:Landroid/os/Handler;

    if-nez v0, :cond_f

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, LOushaPort;->sMain:Landroid/os/Handler;

    .line 88
    :cond_f
    sget-object v0, LOushaPort;->sMain:Landroid/os/Handler;

    return-object v0
.end method

.method private static mkTv(Landroid/app/Activity;IIIIIZ)Landroid/widget/TextView;
    .registers 9

    .line 92
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 93
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 95
    const p1, -0x55efebe8

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 96
    const/16 p1, 0xa

    const/4 v1, 0x4

    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 97
    if-eqz p6, :cond_20

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 98
    :cond_20
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p6, -0x2

    invoke-direct {p1, p6, p6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 100
    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 101
    invoke-static {p0, p3}, LOushaPort;->dp(Landroid/content/Context;I)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 102
    invoke-static {p0, p4}, LOushaPort;->dp(Landroid/content/Context;I)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 103
    invoke-static {p0, p5}, LOushaPort;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 104
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    const/16 p0, 0x8

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 106
    return-object v0
.end method

.method public static onDemoStopped(Landroid/content/Context;)V
    .registers 2

    .line 76
    if-eqz p0, :cond_d

    :try_start_2
    sget-object v0, LOushaPort;->sRealFix:Landroid/location/Location;

    if-eqz v0, :cond_d

    sget-object v0, LOushaPort;->sRealFix:Landroid/location/Location;

    invoke-static {p0, v0}, LOushaPort;->dispatchFix(Landroid/content/Context;Landroid/location/Location;)V
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_c

    goto :goto_d

    .line 77
    :catchall_c
    move-exception p0

    :cond_d
    :goto_d
    nop

    .line 78
    return-void
.end method

.method public static onFix(Landroid/content/Context;Landroid/location/Location;)V
    .registers 3

    .line 48
    if-eqz p0, :cond_18

    if-nez p1, :cond_5

    goto :goto_18

    .line 49
    :cond_5
    :try_start_5
    sput-object p1, LOushaPort;->sRealFix:Landroid/location/Location;

    invoke-static {p0}, LOushaPlaces;->noteContext(Landroid/content/Context;)V

    invoke-static {}, LOushaDemo;->isOn()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_16

    .line 50
    :cond_11
    invoke-static {p0, p1}, LOushaPort;->dispatchFix(Landroid/content/Context;Landroid/location/Location;)V
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_15

    goto :goto_16

    .line 51
    :catchall_15
    move-exception p0

    :goto_16
    nop

    .line 52
    return-void

    .line 48
    :cond_18
    :goto_18
    return-void
.end method

.method public static onForeground(Landroid/content/Context;)V
    .registers 2

    .line 63
    if-nez p0, :cond_3

    return-void

    .line 64
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, LOushaPort;->sAppCtx:Landroid/content/Context;

    .line 65
    invoke-static {p0}, LOushaPort;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 66
    if-eqz v0, :cond_12

    invoke-static {v0}, LOushaPort;->attachBanner(Landroid/app/Activity;)V

    .line 67
    :cond_12
    invoke-static {p0}, LOushaPack;->ensureLoaded(Landroid/content/Context;)V

    .line 68
    invoke-static {p0}, LOushaPlaces;->ensureLoaded(Landroid/content/Context;)V

    .line 69
    invoke-static {}, LOushaPort;->startBannerLoop()V
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1c

    goto :goto_1d

    .line 70
    :catchall_1c
    move-exception p0

    :goto_1d
    nop

    .line 71
    return-void
.end method

.method public static prefBool(Landroid/content/Context;Ljava/lang/String;Z)Z
    .registers 3

    .line 40
    :try_start_0
    invoke-static {p0}, LOushaPort;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    :catchall_9
    move-exception p0

    return p2
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 36
    const-string v0, "ousha_port"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static realLocation(Landroid/content/Context;)Landroid/location/Location;
    .registers 2

    .line 91
    :try_start_0
    sget-object v0, LOushaPort;->sRealFix:Landroid/location/Location;

    if-eqz v0, :cond_7

    sget-object p0, LOushaPort;->sRealFix:Landroid/location/Location;

    return-object p0

    .line 92
    :cond_7
    invoke-static {p0}, LOushaNav;->getLocation(Landroid/content/Context;)Landroid/location/Location;

    move-result-object p0
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    return-object p0

    .line 93
    :catchall_c
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static startBannerLoop()V
    .registers 4

    .line 145
    sget-boolean v0, LOushaPort;->sLoopStarted:Z

    if-eqz v0, :cond_5

    return-void

    .line 146
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, LOushaPort;->sLoopStarted:Z

    .line 147
    invoke-static {}, LOushaPort;->mainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, LOushaPort$2;

    invoke-direct {v1}, LOushaPort$2;-><init>()V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 158
    return-void
.end method
