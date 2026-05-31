cat("Enter numbers separated by space: ")
data <- scan()
n <- length(data)

sum_val <- 0
for (i in data) {
  sum_val <- sum_val + i
}
mean_value <- sum_val / n

sorted_data <- sort(data)
if (n %% 2 == 1) {
  median_value <- sorted_data[(n + 1) / 2]
} else {
  median_value <- (sorted_data[n / 2] + sorted_data[(n / 2) + 1]) / 2
}

freq <- table(data)
max_freq <- max(freq)

if (max_freq == 1) {
  mode_value <- "No mode"
} else {
  mode_value <- names(freq[freq == max_freq])
}

cat("Mean:", mean_value, "\n")
cat("Median:", median_value, "\n")
cat("Mode:", mode_value, "\n")
