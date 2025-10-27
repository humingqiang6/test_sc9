#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api(url):
    """Make a GET request to the specified URL and return the response"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def save_response_to_file(data, filename):
    """Save the API response to a file"""
    try:
        with open(filename, 'w') as f:
            f.write("# API Response Data\n")
            f.write("api_data = ")
            f.write(json.dumps(data, indent=2))
            f.write("\n")
        print(f"Data saved to {filename}")
    except IOError as e:
        print(f"Error writing to file: {e}")

def main():
    # Example API endpoint (JSONPlaceholder is a common test API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Making API request...")
    api_data = call_rest_api(api_url)
    
    if api_data:
        random_filename = generate_random_filename()
        print(f"Generated random filename: {random_filename}")
        
        save_response_to_file(api_data, random_filename)
        print(f"Script and API response saved to {random_filename}")
    else:
        print("Failed to retrieve data from API")

if __name__ == "__main__":
    main()