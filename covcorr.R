# Load iris dataset (built-in in R)
data<-iris
# Select only numeric columns (exclude Species)
df <- data[, 1:4]
# Correlation matrix
correlation_matrix <- cor(df)
# Covariance matrix
covariance_matrix <- cov(df)
# Variance
variance <- apply(df, 2, var)
# Print outputs
cat("CORRELATION MATRIX\n")
print(correlation_matrix)
cat("\nCOVARIANCE MATRIX\n")
print(covariance_matrix)
cat("\nVARIANCE\n")
print(variance)