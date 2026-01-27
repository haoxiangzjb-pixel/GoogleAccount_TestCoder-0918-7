#!/usr/bin/env Rscript

# Load the CSV file (adjust filename as needed)
data <- read.csv("sample_data.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(data))