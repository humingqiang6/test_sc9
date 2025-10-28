import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or access a database
db = client['sample_database']

# Create or access a collection
collection = db['sample_collection']

# Create a document to insert
document = {
    'name': 'John Doe',
    'age': 30,
    'email': 'john.doe@example.com',
    'city': 'New York',
    'timestamp': '2025-10-28'
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the inserted document's ID
print(f'Document inserted with ID: {result.inserted_id}')

# Verify the document was inserted by finding it
retrieved_doc = collection.find_one({'_id': result.inserted_id})
print(f'Retrieved document: {retrieved_doc}')

# Close the connection
client.close()
