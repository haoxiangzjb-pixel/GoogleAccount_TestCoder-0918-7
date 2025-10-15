# Filtered DataFrame saved to a randomly named file
import pandas as pd

# Data for the filtered DataFrame
filtered_data = {'Name': ['Alice', 'David', 'Eva', 'Henry'], 'Age': [25, 28, 22, 27], 'City': ['New York', 'Tokyo', 'Sydney', 'Rome'], 'Salary': [50000, 55000, 45000, 58000]}

# Create the DataFrame
filtered_df = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(filtered_df)
