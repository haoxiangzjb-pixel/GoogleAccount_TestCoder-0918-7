# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace "your_file.csv" with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print first few rows
print("First 6 rows:")
print(head(data))

# Print dimensions
print(paste("Dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# If the dataset has numeric columns, calculate additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Additional statistics for numeric columns:")
  
  # Calculate means for numeric columns
  numeric_data <- data[, numeric_cols]
  means <- sapply(numeric_data, mean, na.rm = TRUE)
  print(paste("Means:", means))
  
  # Calculate standard deviations for numeric columns
  sds <- sapply(numeric_data, sd, na.rm = TRUE)
  print(paste("Standard Deviations:", sds))
}