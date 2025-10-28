import random
import string

# Read the content of the main script
with open('main_script.py', 'r') as f:
    script_content = f.read()

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
random_filename = f"{random_name}.py"

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Main script saved to randomly named file: {random_filename}")