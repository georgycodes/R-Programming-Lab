x <- readline(prompt = "Enter a number or string: ")

rev_x <- paste(rev(strsplit(x, "")[[1]]), collapse = "")

if (x == rev_x) {
  cat("It is a Palindrome\n")
} else {
  cat("It is NOT a Palindrome\n")
}