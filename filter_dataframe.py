import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'age': [25, 30, 35, 40, 45],
    'city': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix'],
    'salary': [50000, 60000, 75000, 90000, 85000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: age > 30 and salary > 60000
filtered_df = df[(df['age'] > 30) & (df['salary'] > 60000)]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (age > 30 AND salary > 60000):")
print(filtered_df)

# Generate a random filename
def generate_random_filename():
    chars = string.ascii_lowercase + string.digits
    random_suffix = ''.join(random.choices(chars, k=8))
    return f"filter_output_{random_suffix}.py"

# Save the filtered DataFrame to a randomly named .py file
filename = generate_random_filename()

with open(filename, 'w') as f:
    f.write("# Filtered DataFrame output\n")
    f.write("import pandas as pd\n\n")
    f.write("filtered_data = {\n")
    
    # Write column names
    columns = list(filtered_df.columns)
    f.write("    'columns': " + str(columns) + ",\n")
    
    # Write data rows
    f.write("    'data': [\n")
    for idx, row in filtered_df.iterrows():
        row_data = {col: row[col] if isinstance(row[col], str) else row[col] for col in columns}
        f.write("        " + str(row_data) + ",\n")
    f.write("    ]\n")
    f.write("}\n\n")
    f.write("# Create DataFrame from filtered data\n")
    f.write("filtered_df = pd.DataFrame(filtered_data['data'])\n")
    f.write("filtered_df.columns = filtered_data['columns']\n")

print(f"\nFiltered DataFrame saved to: {filename}")
