Eurodf = readRDS("Eurodf.rds")
load("distEuroN.RData")

setequal(rownames(Eurodf), colnames(as.matrix(distEuroN))) |> stopifnot()

# remove outliers and fix names
euro_cities_coord = Eurodf[!(rownames(Eurodf) %in% c("Saint_Petersburg", "Moscow")), ]
rownames(euro_cities_coord) = sub("Kiev", "Kyiv", rownames(euro_cities_coord) )

euro_cities_dist = as.matrix(distEuroN)
identical(rownames(euro_cities_dist), colnames(euro_cities_dist)) |> stopifnot()
keep = setdiff(rownames(euro_cities_dist), c("Saint_Petersburg", "Moscow"))
euro_cities_dist = euro_cities_dist[keep, keep]
rownames(euro_cities_dist) = colnames(euro_cities_dist) = sub("Kiev", "Kyiv", rownames(euro_cities_dist))
euro_cities_dist = as.dist(euro_cities_dist)

save(euro_cities_dist, euro_cities_coord, file = "euro_cities.RData")
