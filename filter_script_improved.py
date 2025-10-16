import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame (for example, people with age > 29)
filtered_df = df[df['Age'] > 29]

print("Filtered DataFrame (Age > 29):")
print(filtered_df)
print("\n")

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
# Convert DataFrame to a format that can be reconstructed in Python
df_dict = filtered_df.to_dict('list')
df_str = str(df_dict)

with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n\n")
    f.write("import pandas as pd\n\n")
    f.write("data = ")
    f.write(df_str)
    f.write("\n\nfiltered_data = pd.DataFrame(data)\n\n")
    f.write("print('Filtered DataFrame:')\nprint(filtered_data)")

print(f"Filtered DataFrame saved to {random_filename}")

# Let's also run the generated file to verify it works
print(f"\nRunning the generated file {random_filename}:")
os.system(f"python {random_filename}")