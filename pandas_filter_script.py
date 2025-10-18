import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n" + "="*50 + "\n")

# Filter the DataFrame: Select people older than 28
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)
print("\n" + "="*50 + "\n")

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create content for the new .py file with the filtered data
file_content = f'''# This file was generated with filtered DataFrame data
# Filter condition: Age > 28

import pandas as pd

# Filtered data
filtered_data = {filtered_df.to_dict(orient='records')}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from this file:")
print(filtered_df)
'''

# Write the filtered data to the randomly named .py file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"Filtered DataFrame has been saved to '{random_filename}'")
print(f"The file contains the filtered data and can be executed as a Python script.")