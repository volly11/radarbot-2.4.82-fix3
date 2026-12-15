.class LOushaPlaces$3;
.super Ljava/lang/Object;
.source "OushaPlaces.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LOushaPlaces;->searchAsync(DDLjava/lang/String;ILOushaOsm$OsmCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:LOushaOsm$OsmCallback;

.field final synthetic val$lat:D

.field final synthetic val$lng:D

.field final synthetic val$query:Ljava/lang/String;

.field final synthetic val$radiusMeters:I


# direct methods
.method constructor <init>(DDLjava/lang/String;ILOushaOsm$OsmCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 134
    iput-wide p1, p0, LOushaPlaces$3;->val$lat:D

    iput-wide p3, p0, LOushaPlaces$3;->val$lng:D

    iput-object p5, p0, LOushaPlaces$3;->val$query:Ljava/lang/String;

    iput p6, p0, LOushaPlaces$3;->val$radiusMeters:I

    iput-object p7, p0, LOushaPlaces$3;->val$cb:LOushaOsm$OsmCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 136
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 138
    :try_start_5
    # getter for: LOushaPlaces;->sEntries:Ljava/util/List;
    invoke-static {}, LOushaPlaces;->access$100()Ljava/util/List;

    move-result-object v0

    .line 139
    if-nez v0, :cond_25

    .line 141
    # getter for: LOushaPlaces;->sCtx:Landroid/content/Context;
    invoke-static {}, LOushaPlaces;->access$000()Landroid/content/Context;

    move-result-object v2

    .line 142
    if-eqz v2, :cond_25

    .line 143
    new-instance v0, Ljava/io/File;

    invoke-static {v2}, LOushaPack;->packDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    const-string v3, "places.tsv"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, LOushaPlaces;->parse(Ljava/io/File;)Ljava/util/ArrayList;

    move-result-object v0

    .line 144
    if-eqz v0, :cond_25

    invoke-static {v0}, LOushaPlaces;->access$102(Ljava/util/List;)Ljava/util/List;

    .line 147
    :cond_25
    move-object v2, v0

    if-eqz v2, :cond_36

    iget-wide v3, p0, LOushaPlaces$3;->val$lat:D

    iget-wide v5, p0, LOushaPlaces$3;->val$lng:D

    iget-object v7, p0, LOushaPlaces$3;->val$query:Ljava/lang/String;

    iget v8, p0, LOushaPlaces$3;->val$radiusMeters:I

    invoke-static/range {v2 .. v8}, LOushaPlaces;->searchList(Ljava/util/List;DDLjava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v1
    :try_end_34
    .catchall {:try_start_5 .. :try_end_34} :catchall_35

    goto :goto_36

    .line 148
    :catchall_35
    move-exception v0

    :cond_36
    :goto_36
    nop

    .line 149
    :try_start_37
    iget-object v0, p0, LOushaPlaces$3;->val$cb:LOushaOsm$OsmCallback;

    if-eqz v0, :cond_42

    iget-object v0, p0, LOushaPlaces$3;->val$cb:LOushaOsm$OsmCallback;

    invoke-interface {v0, v1}, LOushaOsm$OsmCallback;->onResult(Ljava/util/List;)V
    :try_end_40
    .catchall {:try_start_37 .. :try_end_40} :catchall_41

    goto :goto_42

    :catchall_41
    move-exception v0

    .line 150
    :cond_42
    :goto_42
    return-void
.end method
