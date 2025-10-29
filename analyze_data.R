# R script to load CSV file and print summary statistics

# Load required library (if needed for advanced operations)
# library(readr)  # Alternative CSV loading function

# Load CSV file - replace 'data.csv' with your actual file name
# For demonstration purposes, I'll use a generic name that the user would replace
data_file <- "data.csv"  # User should replace this with their actual CSV file path

# Load the data
if (file.exists(data_file)) {
  data <- read.csv(data_file, header = TRUE)
  
  # Print basic information about the dataset
  cat("Dataset dimensions:", dim(data), "\n")
  cat("Column names:", names(data), "\n\n")
  
  # Print summary statistics
  cat("Summary statistics:\n")
  print(summary(data))
  
  # Additional statistics for numeric columns
  numeric_cols <- sapply(data, is.numeric)
  if (any(numeric_cols)) {
    cat("\nStandard deviations for numeric columns:\n")
    print(sapply(data[numeric_cols], sd, na.rm = TRUE))
    
    cat("\nMeans for numeric columns:\n")
    print(sapply(data[numeric_cols], mean, na.rm = TRUE))
  }
  
  # Show first few rows
  cat("\nFirst 6 rows of the dataset:\n")
  print(head(data))
  
} else {
  cat("Error: File", data_file, "not found. Please specify the correct path to your CSV file.\n")
}