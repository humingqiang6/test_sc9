#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB.
"""

from pymongo import MongoClient
import datetime

def insert_document():
    # Connect to MongoDB (assuming it's running locally on default port 27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create or access a database
    db = client['sample_database']
    
    # Create or access a collection
    collection = db['sample_collection']
    
    # Create a document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "date_created": datetime.datetime.utcnow()
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    try:
        inserted_id = insert_document()
        print("Document inserted successfully!")
    except Exception as e:
        print(f"An error occurred: {e}")