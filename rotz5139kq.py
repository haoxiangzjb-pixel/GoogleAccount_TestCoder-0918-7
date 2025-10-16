import pandas as pd

# Sample data
data = {'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'], 'Age': [25, 30, 35, 28, 22], 'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'], 'Salary': [50000, 60000, 70000, 55000, 45000]}

# Create DataFrame
df = pd.DataFrame(data)

# Filter the DataFrame (people older than 25)
filtered_df = df[df['Age'] > 25]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 25):")
print(filtered_df)

# Save filtered DataFrame to CSV as well
filtered_df.to_csv('filtered_data.csv', index=False)
print("\nFiltered data saved to filtered_data.csv")
