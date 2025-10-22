# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- "your_data.csv"  # Replace with your actual CSV file path
data <- read.csv(csv_file)

# Print basic summary statistics
cat("Summary Statistics:\n")
print(summary(data))

# Print structure of the data
cat("\nData Structure:\n")
str(data)

# Print dimensions of the data
cat("\nDimensions (rows, columns):\n")
print(dim(data))

# Print column names
cat("\nColumn Names:\n")
print(names(data))

# If the dataset is not too large, also print the head of the data
cat("\nFirst 6 rows:\n")
print(head(data))