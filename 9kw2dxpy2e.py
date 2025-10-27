#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
from urllib.parse import urljoin, urlparse


def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (URL, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add scheme if missing
            if not urlparse(url).scheme:
                url = 'http://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
            
            results.append((url, title))
            print(f"Scraped: {url} -> {title}")
        
        except requests.exceptions.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Unexpected error processing {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results


def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",       # Example domain
        "https://httpbin.org/json"   # Test page with JSON
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_page_titles(urls)
    
    print("\n--- Results ---")
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Save results to a file
    with open("scraped_titles.txt", "w", encoding="utf-8") as f:
        for url, title in results:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print("Results saved to scraped_titles.txt")


if __name__ == "__main__":
    main()