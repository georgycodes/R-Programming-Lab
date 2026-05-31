# Create dataset
hours <- c(1, 2, 3, 4, 5, 6, 7, 8)
result <- c(0,0,0,0,1,1,1,1)

data <- data.frame(hours, result)
# View dataset
print(data)
# Create logistic regression model
model <- glm(result ~ hours, data = data, family = binomial)
# Display model summary
summary(model)
# Predict probability for new hours
newdata <- data.frame(hours = c(4, 6, 9))
prediction <- predict(model, newdata, type = "response")
# Print predictions
print(prediction)
# Convert probability to class (0 or 1)
class_prediction <- ifelse(prediction > 0.5, 1, 0)
print(class_prediction)
# Plot dataset
plot(data$hours, data$result,
     main = "Logistic Regression",
     xlab = "Study Hours",
     ylab = "Result (0=Fail, 1=Pass)",
     pch=16)
# Add logistic curve
curve(predict(model,data.frame(hours = x),type = "response"),
      add = TRUE,col = "blue",lwd=2)