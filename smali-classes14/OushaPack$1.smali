.class LOushaPack$1;
.super Ljava/lang/Object;
.source "OushaPack.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LOushaPack;->ensureLoaded(Landroid/content/Context;)V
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

    .line 84
    iput-object p1, p0, LOushaPack$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 87
    :try_start_0
    iget-object v0, p0, LOushaPack$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, LOushaPack;->packDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    iget-object v3, p0, LOushaPack$1;->val$ctx:Landroid/content/Context;

    .line 88
    const-string v2, "crossings.tsv"

    const v1, 0xb72

    invoke-static {v0, v2, v1}, LOushaPack;->refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z

    move-result v1

    const-string v1, "crossings.tsv"

    const-string v2, "rail"

    invoke-static {v3, v0, v1, v2}, LOushaPack;->loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    const-string v2, "schools.tsv"

    const v1, 0x2fab

    invoke-static {v0, v2, v1}, LOushaPack;->refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z

    move-result v1

    const-string v1, "schools.tsv"

    const-string v2, "school"

    invoke-static {v3, v0, v1, v2}, LOushaPack;->loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string v2, "bumps.tsv"

    const v1, 0x139e

    invoke-static {v0, v2, v1}, LOushaPack;->refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z

    move-result v1

    const-string v1, "bumps.tsv"

    const-string v2, "bump"

    invoke-static {v3, v0, v1, v2}, LOushaPack;->loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    const-string v2, "signs.tsv"

    const/16 v1, 0x9

    invoke-static {v0, v2, v1}, LOushaPack;->refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z

    move-result v1

    const-string v1, "signs.tsv"

    const-string v2, "sign"

    invoke-static {v3, v0, v1, v2}, LOushaPack;->loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    const-string v2, "signals.tsv"

    const v1, 0x19a

    invoke-static {v0, v2, v1}, LOushaPack;->refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z

    move-result v1

    const-string v1, "signals.tsv"

    const-string v2, "signal"

    invoke-static {v3, v0, v1, v2}, LOushaPack;->loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string v2, "zebra.tsv"

    const v1, 0x270

    invoke-static {v0, v2, v1}, LOushaPack;->refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z

    move-result v1

    const-string v1, "zebra.tsv"

    const-string v2, "zebra"

    invoke-static {v3, v0, v1, v2}, LOushaPack;->loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string v2, "cameras.tsv"

    const v1, 0x299

    invoke-static {v0, v2, v1}, LOushaPack;->refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z

    move-result v1

    const-string v1, "cameras.tsv"

    const-string v2, "camera"

    invoke-static {v3, v0, v1, v2}, LOushaPack;->loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string v2, "residential2.tsv"

    const v1, 0x1882

    invoke-static {v0, v2, v1}, LOushaPack;->refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z

    move-result v1

    const-string v1, "residential2.tsv"

    const-string v2, "residential"

    invoke-static {v3, v0, v1, v2}, LOushaPack;->loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "places.tsv"

    const v1, 0xb2b09

    invoke-static {v0, v2, v1}, LOushaPack;->refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z

    move-result v1

    const-string v1, "places.tsv"

    const-string v2, "places"

    invoke-static {v3, v0, v1, v2}, LOushaPack;->loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_51
    .catchall {:try_start_0 .. :try_end_51} :catchall_52

    goto :goto_53

    .line 94
    :catchall_52
    move-exception v0

    :goto_53
    nop

    .line 95
    const/4 v0, 0x1

    # setter for: LOushaPack;->sLoaded:Z
    invoke-static {v0}, LOushaPack;->access$102(Z)Z

    .line 96
    const/4 v0, 0x0

    # setter for: LOushaPack;->sLoading:Z
    invoke-static {v0}, LOushaPack;->access$202(Z)Z

    .line 97
    return-void
.end method
