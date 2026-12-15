.class LOushaPlaces$1;
.super Ljava/lang/Object;
.source "OushaPlaces.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LOushaPlaces;->searchList(Ljava/util/List;DDLjava/lang/String;I)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "LOushaOsm$OsmPlace;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(LOushaOsm$OsmPlace;LOushaOsm$OsmPlace;)I
    .registers 5

    .line 89
    iget-wide v0, p1, LOushaOsm$OsmPlace;->distMeters:D

    iget-wide p1, p2, LOushaOsm$OsmPlace;->distMeters:D

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 87
    check-cast p1, LOushaOsm$OsmPlace;

    check-cast p2, LOushaOsm$OsmPlace;

    invoke-virtual {p0, p1, p2}, LOushaPlaces$1;->compare(LOushaOsm$OsmPlace;LOushaOsm$OsmPlace;)I

    move-result p1

    return p1
.end method
