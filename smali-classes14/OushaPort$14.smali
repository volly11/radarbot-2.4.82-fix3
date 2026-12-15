.class LOushaPort$14;
.super Ljava/lang/Object;
.source "OushaPort.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LOushaMenu;->showMenu(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 785
    iput-object p1, p0, LOushaPort$14;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 787
    invoke-static {}, LOushaDemo;->isOn()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, LOushaPort$14;->val$ctx:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v1}, LOushaDemo;->stop(Landroid/content/Context;Z)V

    goto :goto_12

    .line 788
    :cond_d
    iget-object v0, p0, LOushaPort$14;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, LOushaDemo;->start(Landroid/content/Context;)Z

    .line 789
    :goto_12
    return-void
.end method
