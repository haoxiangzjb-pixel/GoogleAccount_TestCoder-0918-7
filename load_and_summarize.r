# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Structure of the data:")
str(data)

print("Dimensions of the data:")
print(dim(data))

# If the dataset is numeric, we can also calculate means, medians, etc.
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Means of numeric columns:")
  print(sapply(data[numeric_cols], mean, na.rm = TRUE))
  
  print("Standard deviations of numeric columns:")
  print(sapply(data[numeric_cols], sd, na.rm = TRUE))
}