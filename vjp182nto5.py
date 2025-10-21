# Filtered DataFrame saved to this file
import pandas as pd

# Data for the filtered DataFrame
filtered_data = {'Name': ['Alice', 'David', 'Eve', 'Henry'], 'Age': [25, 28, 22, 27], 'City': ['New York', 'Tokyo', 'Sydney', 'Rome'], 'Salary': [50000, 55000, 45000, 58000]}

# Convert to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(filtered_df)
