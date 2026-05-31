# Load built-in iris dataset
data<-iris
# Select only numeric features
df <- data[, 1:4]
# Apply K-Means clustering
kmeans_model <- kmeans(df, centers = 3)
# Add cluster labels
df$Cluster <- kmeans_model$cluster
# Print cluster centers
cat("Cluster Centers:\n")
print(kmeans_model$centers)
# Scatter plot
plot(df$Sepal.Length, df$Sepal.Width,
     col = df$Cluster,
     pch = 19,
     xlab = "Sepal Length",
     ylab = "Sepal Width",
     main = "K-Means Clustering on Iris Dataset")