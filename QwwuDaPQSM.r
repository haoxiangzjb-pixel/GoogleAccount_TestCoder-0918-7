# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current working directory)
# Replace 'data.csv' with the actual filename
data <- read.csv("data.csv")

# Print summary statistics
print(summary(data))

# Optionally, print the structure of the data
print(str(data))

# Print first few rows
print(head(data))