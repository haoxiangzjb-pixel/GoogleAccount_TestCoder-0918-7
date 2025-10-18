# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current directory)
data <- read.csv("data.csv")

# Print summary statistics
print(summary(data))

# Optional: Print structure of the data
print(str(data))