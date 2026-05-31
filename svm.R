library(e1071)
library(caret)
data <- iris
set.seed(42)
train_index <- createDataPartition(data$Species, p = 0.7, list = FALSE)
train_data <- data[train_index, ]
test_data <- data[-train_index, ]
model <- svm(
  Species ~ .,
  data = train_data,
  kernel = "linear",
  cost = 0.01
)
pred <- predict(model, test_data)
acc <- sum(pred == test_data$Species) / nrow(test_data)
cat("Accuracy =", acc, "\n")
# Confusion Matrix
cm <- table(
  Predicted = pred,
  Actual = test_data$Species
)
print(cm)
# Display confusion matrix with values
image(
  1:nrow(cm),
  1:ncol(cm),
  t(as.matrix(cm)),
  axes = FALSE,
  xlab = "Actual",
  ylab = "Predicted",
  main = "Confusion Matrix"
)

axis(1, at = 1:nrow(cm), labels = colnames(cm))
axis(2, at = 1:ncol(cm), labels = rownames(cm))

# Add values inside boxes
for(i in 1:nrow(cm)) {
  for(j in 1:ncol(cm)) {
    text(i, j, labels = cm[j, i])
  }
}

