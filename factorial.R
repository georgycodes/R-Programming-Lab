n <- as.integer(readline(prompt = "Enter a number: "))
fact <- 1

if (n < 0) {
  cat("Factorial is not defined for negative numbers\n")
} else {
  for (i in 1:n) {
    fact <- fact * i
  }
  cat("Factorial of", n, "is", fact, "\n")
}