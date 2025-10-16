import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}
df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame - for example, people with age less than 30
filtered_df = df[df['Age'] < 30]

print("\nFiltered DataFrame (Age < 30):")
print(filtered_df)

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to a Python file with the random name
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved as Python file\n")
    f.write("import pandas as pd\n\n")
    f.write("filtered_data = ")
    f.write(str(filtered_df.values.tolist()))
    f.write("\n\n# Column names\n")
    f.write("columns = ")
    f.write(str(filtered_df.columns.tolist()))
    f.write("\n\n# Create DataFrame from the saved data\n")
    f.write("filtered_df = pd.DataFrame(filtered_data, columns=columns)\n")
    f.write("print('Filtered DataFrame loaded from file:')\n")
    f.write("print(filtered_df)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")