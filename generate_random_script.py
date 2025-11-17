import random
import string
import os

# PyMongo script content
pymongo_script = '''import pymongo
import random
import string

# Connect to MongoDB (assuming MongoDB is running locally on default port 27017)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create/access a database
db = client["sample_database"]

# Create/access a collection
collection = db["sample_collection"]

# Create a sample document to insert
sample_document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York",
    "timestamp": "2023-01-01T00:00:00Z"  # Using a static timestamp for simplicity
}

# Insert the document
result = collection.insert_one(sample_document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
found_document = collection.find_one({"_id": result.inserted_id})
print(f"Inserted document: {found_document}")

# Close the connection
client.close()
'''

# Generate a random filename
random_filename = "pymongo_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"

# Write the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(pymongo_script)

print(f"PyMongo script saved to: {random_filename}")