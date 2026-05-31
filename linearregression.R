# Step 1: Load iris dataset
data <- iris
# Step 2: Fit linear regression model
# Predict Sepal.Length using Sepal.Width
model <- lm(Sepal.Length ~ Sepal.Width, data = data)
# Step 3: Display model summary
print(summary(model))
# Step 4: Predict values
data$Predicted_Sepal_Length <- predict(model)
# Step 5: Display results
print(head(data))
# Step 6: Plot regression line
plot(data$Sepal.Width, data$Sepal.Length,
     xlab = "Sepal Width",
     ylab = "Sepal Length",
     main = "Linear Regression (Iris Dataset)",
     pch = 16)
abline(model, col = "red")