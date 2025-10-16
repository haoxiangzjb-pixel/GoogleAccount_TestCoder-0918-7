# Load a CSV file and print summary statistics

# Specify the path to your CSV file
# Replace 'your_file.csv' with the actual path to your file
file_path <- "your_file.csv"

# Load the CSV file into a data frame
data <- read.csv(file_path)

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Optionally, print the first few rows
print("First 6 rows:")
print(head(data))