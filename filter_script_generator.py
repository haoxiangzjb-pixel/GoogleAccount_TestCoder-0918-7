import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def create_filtered_dataframe_script():
    """Create a script that filters a DataFrame and save it to a random .py filename."""
    # Create sample data
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
        'Age': [25, 30, 35, 28, 22],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
        'Salary': [50000, 60000, 70000, 55000, 45000]
    }
    
    # Create DataFrame
    df = pd.DataFrame(data)
    
    # Filter the DataFrame (e.g., people older than 25)
    filtered_df = df[df['Age'] > 25]
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Create the content for the new .py file
    script_content = f'''import pandas as pd

# Sample data
data = {data}

# Create DataFrame
df = pd.DataFrame(data)

# Filter the DataFrame (people older than 25)
filtered_df = df[df['Age'] > 25]

print("Original DataFrame:")
print(df)
print("\\nFiltered DataFrame (Age > 25):")
print(filtered_df)

# Save filtered DataFrame to CSV as well
filtered_df.to_csv('filtered_data.csv', index=False)
print("\\nFiltered data saved to filtered_data.csv")
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script created and saved as: {random_filename}")
    print("The script filters a DataFrame and saves the result to a CSV file.")
    
    return random_filename

if __name__ == "__main__":
    created_file = create_filtered_dataframe_script()
    print(f"\\nYou can run the generated script with: python {created_file}")