# Filtered DataFrame saved to this Python file
import pandas as pd

# Data as a dictionary
filtered_data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Eve', 'Age': 28, 'City': 'Sydney', 'Salary': 55000}, {'Name': 'Frank', 'Age': 33, 'City': 'Berlin', 'Salary': 65000}, {'Name': 'Henry', 'Age': 31, 'City': 'Madrid', 'Salary': 68000}]

# Convert to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(filtered_df)
