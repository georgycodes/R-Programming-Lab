x <- c(10, 20, 30, 40, 50)
y <- c(15, 25, 35, 45, 55)
# Create dataframe
data <- data.frame(x, y)
print("Dataset:")
print(data)
# Variance
print("Variance:")
print(var(x))
print(var(y))
# Covariance
print("Covariance:")
print(cov(data))
# Correlation
print("Correlation:")
print(cor(data))