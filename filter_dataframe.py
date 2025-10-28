import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 45, 33, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: people with age less than 30
filtered_df = df[df['Age'] < 30]

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create content to save
content = f"""# Filtered DataFrame
import pandas as pd

# Filtered data where Age < 30
data = {filtered_df.to_dict('records')}

filtered_df = pd.DataFrame(data)
print("Filtered DataFrame:")
print(filtered_df)
"""

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(content)

print(f"Filtered DataFrame saved to {random_filename}")
print("Filtered DataFrame:")
print(filtered_df)