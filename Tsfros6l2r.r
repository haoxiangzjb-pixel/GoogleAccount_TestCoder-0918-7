# Load a CSV file and print summary statistics

# Load the CSV file (replace 'your_file.csv' with the actual file path)
# The header parameter is set to TRUE assuming the CSV has column names in the first row
data <- read.csv("your_file.csv", header = TRUE)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print additional information about the dataset
print("Dataset Structure:")
str(data)

print("First few rows:")
head(data)

print("Dimensions of the dataset:")
dim(data)