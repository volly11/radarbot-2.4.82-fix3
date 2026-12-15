.class LOushaPlaces$2;
.super Ljava/lang/Object;
.source "OushaPlaces.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LOushaPlaces;->ensureLoaded(Landroid/content/Context;)V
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

    .line 117
    iput-object p1, p0, LOushaPlaces$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 120
    :try_start_0
    iget-object v0, p0, LOushaPlaces$2;->val$ctx:Landroid/content/Context;

    if-eqz v0, :cond_7

    iget-object v0, p0, LOushaPlaces$2;->val$ctx:Landroid/content/Context;

    goto :goto_b

    :cond_7
    # getter for: LOushaPlaces;->sCtx:Landroid/content/Context;
    invoke-static {}, LOushaPlaces;->access$000()Landroid/content/Context;

    move-result-object v0

    .line 121
    :goto_b
    if-eqz v0, :cond_23

    .line 122
    new-instance v1, Ljava/io/File;

    invoke-static {v0}, LOushaPack;->packDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v2, "places.tsv"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, LOushaPlaces;->parse(Ljava/io/File;)Ljava/util/ArrayList;

    move-result-object v0

    .line 123
    if-eqz v0, :cond_23

    invoke-static {v0}, LOushaPlaces;->access$102(Ljava/util/List;)Ljava/util/List;
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    goto :goto_23

    .line 125
    :catchall_22
    move-exception v0

    :cond_23
    :goto_23
    nop

    .line 126
    const/4 v0, 0x0

    # setter for: LOushaPlaces;->sLoading:Z
    invoke-static {v0}, LOushaPlaces;->access$202(Z)Z

    .line 127
    return-void
.end method
