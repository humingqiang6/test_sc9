import toml
import datetime
import random
import string

# Create a configuration dictionary with a datetime value
config = {
    "configuration_time": datetime.datetime.now().isoformat(),
    "settings": {
        "debug": True,
        "version": "1.0.0",
        "environment": "development"
    }
}

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".toml"

# Write the configuration to the TOML file
with open(random_filename, 'w') as f:
    toml.dump(config, f)

print(f"Created TOML file: {random_filename}")
print(f"Configuration time: {config['configuration_time']}")