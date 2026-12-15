.class LOushaPort$1;
.super Ljava/lang/Object;
.source "OushaPort.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LOushaPort;->flashBanner(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    iput-object p1, p0, LOushaPort$1;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 132
    :try_start_0
    # getter for: LOushaPort;->sBannerTv:Landroid/widget/TextView;
    invoke-static {}, LOushaPort;->access$000()Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 133
    :cond_7
    # getter for: LOushaPort;->sBannerTv:Landroid/widget/TextView;
    invoke-static {}, LOushaPort;->access$000()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, LOushaPort$1;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    # getter for: LOushaPort;->sBannerTv:Landroid/widget/TextView;
    invoke-static {}, LOushaPort;->access$000()Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 135
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1388

    add-long/2addr v0, v2

    # setter for: LOushaPort;->sBannerHideAt:J
    invoke-static {v0, v1}, LOushaPort;->access$102(J)J
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    goto :goto_24

    .line 136
    :catchall_23
    move-exception v0

    :goto_24
    nop

    .line 137
    return-void
.end method
