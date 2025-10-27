import pandas as pd
import random
import string

# Create a sample DataFrame for demonstration
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 27, 32, 29, 31],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 52000, 65000, 58000, 67000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - for example, filter for people older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named file in proper format
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n")
    f.write("import pandas as pd\n\n")
    # Convert DataFrame to a dictionary format that can be properly reconstructed
    f.write("filtered_data_dict = " + str(filtered_df.to_dict('records')) + "\n")
    f.write("filtered_data = pd.DataFrame(filtered_data_dict)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")