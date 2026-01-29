import requests
import json


def call_rest_api(url, method='GET', headers=None, params=None, data=None):
    """
    Call a REST API and return the response.
    
    Args:
        url: The API endpoint URL
        method: HTTP method (GET, POST, PUT, DELETE, etc.)
        headers: Optional headers dictionary
        params: Optional query parameters
        data: Optional request body data
    
    Returns:
        dict: Response data if successful, None otherwise
    """
    try:
        # Make the request
        response = requests.request(
            method=method,
            url=url,
            headers=headers,
            params=params,
            json=data,
            timeout=30
        )
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Try to parse JSON response
        try:
            return response.json()
        except ValueError:
            return {"raw_response": response.text}
            
    except requests.exceptions.RequestException as e:
        print(f"API request failed: {e}")
        return None


def main():
    # Example: Call a public REST API (JSONPlaceholder)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling API: {url}")
    result = call_rest_api(url)
    
    if result:
        print("\nResponse received:")
        print(json.dumps(result, indent=2))
    else:
        print("Failed to get response")


if __name__ == "__main__":
    main()
