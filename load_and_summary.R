# R script to load a CSV file and print summary statistics

# Load the CSV file
# Replace 'data.csv' with the path to your actual CSV file
data <- read.csv("data.csv")

# Print the structure of the data
print("Data Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary(data)

# Print first few rows
print("First 6 rows:")
head(data)

# Print dimensions
print(paste("Data dimensions:", nrow(data), "rows and", ncol(data), "columns"))