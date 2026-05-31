# Create dataset
hours <- c(1, 2, 3, 4, 5, 6, 7, 8)
marks <- c(35, 40, 50, 55, 65, 70, 80, 85)

data <- data.frame(hours, marks)
# View dataset
print(data)
# Create linear regression model
model <- lm(marks ~ hours, data = data)
# Display model summary
summary(model)
# Predict marks for new hours
newdata <- data.frame(hours = c(9, 10))
prediction <- predict(model, newdata)
# Print predictions
print(prediction)
# Plot regression line
plot(data$hours, data$marks,
     main = "Linear Regression",
     xlab = "Study Hours",
     ylab = "Marks",
     pch=16)
abline(model, col = "red")