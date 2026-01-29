# Filtered DataFrame output
import pandas as pd

filtered_data = {
    'columns': ['name', 'age', 'city', 'salary'],
    'data': [
        {'name': 'Charlie', 'age': 35, 'city': 'Chicago', 'salary': 75000},
        {'name': 'David', 'age': 40, 'city': 'Houston', 'salary': 90000},
        {'name': 'Eve', 'age': 45, 'city': 'Phoenix', 'salary': 85000},
    ]
}

# Create DataFrame from filtered data
filtered_df = pd.DataFrame(filtered_data['data'])
filtered_df.columns = filtered_data['columns']
