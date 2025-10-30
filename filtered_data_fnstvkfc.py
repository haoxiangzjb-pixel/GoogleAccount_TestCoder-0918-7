# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame (Age > 28)
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Frank', 'Age': 40, 'City': 'Berlin', 'Salary': 80000}, {'Name': 'Grace', 'Age': 33, 'City': 'Rome', 'Salary': 65000}]

filtered_df = pd.DataFrame(data)

print("Filtered DataFrame loaded from randomly named file:")
print(filtered_df)
