#!/usr/bin/env python3
"""
Script to generate an R script that loads a CSV file and prints summary statistics.
The generated R script has a random filename.
"""

import random
import string
from pathlib import Path

def generate_random_filename(extension=".r", prefix="script_"):
    """Generate a random filename with the given extension."""
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{prefix}{random_suffix}{extension}"

def create_r_script(csv_file="data.csv"):
    """
    Create an R script that loads a CSV file and prints summary statistics.
    
    Args:
        csv_file: Path to the CSV file to load (default: "data.csv")
    
    Returns:
        str: The generated R script content
    """
    r_script_content = f'''#!/usr/bin/env Rscript

# Load required library
library(readr)

# Read the CSV file
data <- read_csv("{csv_file}")

# Print summary statistics
cat("=== Summary Statistics ===\\n\\n")
print(summary(data))

# Print column names and data types
cat("\\n=== Column Information ===\\n\\n")
print(str(data))
'''
    return r_script_content

def main():
    # Set seed for reproducibility
    random.seed(42)
    
    # Generate random output filename
    output_filename = generate_random_filename()
    
    # Create sample CSV file if it doesn't exist
    csv_file = "data.csv"
    if not Path(csv_file).exists():
        print(f"Creating sample CSV file: {csv_file}")
        import pandas as pd
        
        # Create sample data
        sample_data = pd.DataFrame({
            'id': range(1, 101),
            'name': [f'Person_{i}' for i in range(1, 101)],
            'age': [random.randint(18, 80) for _ in range(100)],
            'score': [round(random.uniform(50, 100), 2) for _ in range(100)],
            'department': [random.choice(['Sales', 'Marketing', 'Engineering', 'HR']) for _ in range(100)]
        })
        sample_data.to_csv(csv_file, index=False)
        print(f"Sample data created with {len(sample_data)} rows\n")
    
    # Generate R script content
    r_script = create_r_script(csv_file)
    
    # Write the R script to file
    with open(output_filename, 'w') as f:
        f.write(r_script)
    
    print(f"✓ R script generated successfully: {output_filename}")
    print(f"\nTo run the generated script:")
    print(f"  Rscript {output_filename}")
    print(f"\nGenerated R script content:")
    print("=" * 60)
    print(r_script)
    print("=" * 60)

if __name__ == "__main__":
    main()
