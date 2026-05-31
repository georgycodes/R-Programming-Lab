data <- iris
data$IsNotSetosa <- ifelse(data$Species == "setosa", 0, 1)
model <- glm(IsNotSetosa ~ Sepal.Length, data = data, family = binomial)
print(summary(model))
data$Predicted_Probability <- predict(model, type = "response")
data$Predicted_Result <- ifelse(data$Predicted_Probability > 0.5, 1, 0)
print(head(data))

plot(data$Sepal.Length, data$IsNotSetosa,
     xlab = "Sepal Length",
     ylab = "Is Not Setosa (0 = Setosa, 1 = Others)",
     main = "Logistic Regression on Iris Dataset",
     pch = 16)
curve(predict(model, data.frame(Sepal.Length = x),type = "response"),
      add = TRUE, col = "blue", lwd = 2)

