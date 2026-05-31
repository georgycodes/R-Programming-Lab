# Load libraries
library(rpart)
library(rpart.plot)
library(caret)
# Load dataset
data(iris)
# Split dataset (70% train, 30% test)
set.seed(42)
train_index <- createDataPartition(iris$Species, p = 0.7, list = FALSE)
train_data <- iris[train_index, ]
test_data <- iris[-train_index, ]
# Decision Tree model
dt_model <- rpart(Species ~ ., data = train_data, method = "class")
# Prediction
y_pred <- predict(dt_model, test_data, type = "class")
# Plot Decision Tree
rpart.plot(dt_model,
           type = 2,
           extra = 104,
           fallen.leaves = TRUE,
           main = "Decision Tree for Iris Dataset")
# Accuracy Score
accuracy <- mean(y_pred == test_data$Species) * 100
cat("Accuracy Score:", accuracy, "\n")
# Confusion Matrix
cm <- confusionMatrix(y_pred, test_data$Species)
cat("Confusion Matrix:\n")
print(cm$table)
# Classification Report
cat("\nClassification Report:\n")
print(cm)