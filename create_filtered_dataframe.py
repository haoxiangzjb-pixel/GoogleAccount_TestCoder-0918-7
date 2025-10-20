import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def create_and_filter_dataframe():
    """Create a sample DataFrame, filter it, and save the filtered data to a random .py file."""
    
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
    
    # Filter the DataFrame (for example, people older than 28)
    filtered_df = df[df['Age'] > 28]
    print("\nFiltered DataFrame (Age > 28):")
    print(filtered_df)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create content for the random .py file
    file_content = f'''# This file was randomly generated
# Filtered DataFrame with people older than 28

import pandas as pd

# Filtered data
filtered_data = {filtered_df.to_dict('records')}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from {random_filename}:")
print(filtered_df)
'''
    
    # Write the content to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    print(f"\nFiltered DataFrame saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_file = create_and_filter_dataframe()
    print(f"\nRandom .py file created: {random_file}")