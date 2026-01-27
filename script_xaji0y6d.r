#!/usr/bin/env Rscript

# Load required library
library(readr)

# Read the CSV file
data <- read_csv("data.csv")

# Print summary statistics
cat("=== Summary Statistics ===\n\n")
print(summary(data))

# Print column names and data types
cat("\n=== Column Information ===\n\n")
print(str(data))
