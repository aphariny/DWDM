# Sorted sales price data
price <- c(5, 10, 11, 13, 15, 35, 50, 55, 72, 92, 204, 215)
k <- 3

# (a) Equal-frequency (equi-depth) partitioning
depth <- length(price) / k
freq_bin <- rep(1:k, each = depth)
cat("(a) Equal-frequency bins\n")
print(split(price, freq_bin))

# (b) Equal-width partitioning
width <- (max(price) - min(price)) / k
breaks <- seq(min(price), max(price), by = width)
width_bin <- cut(price, breaks = breaks, include.lowest = TRUE, right = FALSE)
cat("(b) Equal-width bins, width =", width, "\n")
print(split(price, width_bin))

# (c) Clustering using k-means
set.seed(123)
km <- kmeans(price, centers = k, nstart = 25)
# Number the clusters from lowest to highest centre
cluster_bin <- rank(km$centers)[km$cluster]
cat("(c) Clustering bins\n")
print(split(price, cluster_bin))
cat("Cluster centres:", round(sort(km$centers), 2), "\n")