# Filtered DataFrame saved as Python file
import pandas as pd

filtered_data = [['Alice', 25, 'New York', 50000], ['Diana', 28, 'Tokyo', 55000], ['Frank', 27, 'Berlin', 58000]]

# Column names
columns = ['Name', 'Age', 'City', 'Salary']

# Create DataFrame from the saved data
filtered_df = pd.DataFrame(filtered_data, columns=columns)
print('Filtered DataFrame loaded from file:')
print(filtered_df)
