#' Run K-means clustering
#'
#' @param data A numeric matrix or data frame
#' @param centers Number of clusters
#' @return A kmeans object
#' @export
run_kmeans <- function(data, centers) {
  kmeans(data, centers = centers)
}

#' Plot K-means clustering result
#'
#' @param data A numeric matrix or data frame
#' @param kmeans_result A kmeans object
#' @return A scatterplot with clusters and centers
#' @export
plot_kmeans <- function(data, kmeans_result) {
  plot(data,
       col = kmeans_result$cluster,
       pch = 20, cex = 2)
  points(kmeans_result$centers,
         pch = 4, cex = 3, lwd = 3)
}
