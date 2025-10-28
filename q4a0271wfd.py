import pymongo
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
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "created_at": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document_to_db()
