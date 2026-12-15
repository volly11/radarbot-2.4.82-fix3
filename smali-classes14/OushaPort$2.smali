.class LOushaPort$2;
.super Ljava/lang/Object;
.source "OushaPort.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LOushaPort;->startBannerLoop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 150
    :try_start_0
    # getter for: LOushaPort;->sBannerTv:Landroid/widget/TextView;
    invoke-static {}, LOushaPort;->access$000()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_27

    # getter for: LOushaPort;->sBannerTv:Landroid/widget/TextView;
    invoke-static {}, LOushaPort;->access$000()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_27

    .line 151
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    # getter for: LOushaPort;->sBannerHideAt:J
    invoke-static {}, LOushaPort;->access$100()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_27

    .line 152
    # getter for: LOushaPort;->sBannerTv:Landroid/widget/TextView;
    invoke-static {}, LOushaPort;->access$000()Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    goto :goto_27

    .line 154
    :catchall_26
    move-exception v0

    :cond_27
    :goto_27
    nop

    .line 155
    invoke-static {}, LOushaPort;->demoTick()V

    # invokes: LOushaPort;->mainHandler()Landroid/os/Handler;
    invoke-static {}, LOushaPort;->access$200()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 156
    return-void
.end method
