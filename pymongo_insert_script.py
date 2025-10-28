import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # For this example, we'll use a mock connection
        # In a real scenario, you would connect to an actual MongoDB instance
        # client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # For demonstration purposes without an actual MongoDB server
        # we'll just show the code that would be used
        print("This script demonstrates how to insert a document using PyMongo")
        print("In a real environment, you would connect to MongoDB like this:")
        print("# client = pymongo.MongoClient('mongodb://localhost:27017/')")
        print("# db = client['your_database_name']")
        print("# collection = db['your_collection_name']")
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "created_at": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        print(f"\nSample document to insert: {sample_document}")
        print("\nTo insert this document, you would use:")
        print("# result = collection.insert_one(sample_document)")
        print("# print(f'Document inserted with ID: {result.inserted_id}')")
        
        # Generate random filename
        random_filename = generate_random_filename()
        print(f"\nRandom filename generated: {random_filename}")
        
        # Create the actual script file with PyMongo code
        script_content = f'''import pymongo
from datetime import datetime
import random
import string

def insert_document_to_db():
    try:
        # Connect to MongoDB (replace with your connection string)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        db = client['sample_database']
        collection = db['sample_collection']
        
        # Document to insert
        document = {{
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "created_at": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }}
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {{result.inserted_id}}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {{e}}")

if __name__ == "__main__":
    insert_document_to_db()
'''
        
        # Write the script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"PyMongo script has been saved to {random_filename}")
        print("The script contains the actual MongoDB insertion code.")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()