#!/usr/bin/env python3
"""
Python script to connect to PostgreSQL using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os
from typing import Optional


def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database
    
    Args:
        host: Database host
        database: Database name
        user: Database user
        password: Database password
        port: Database port
    
    Returns:
        Connection object or None if connection fails
    """
    try:
        # Create connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None


def test_connection(connection: psycopg2.extensions.connection) -> bool:
    """
    Test the database connection by executing a simple query
    
    Args:
        connection: Active PostgreSQL connection
    
    Returns:
        True if test query succeeds, False otherwise
    """
    try:
        cursor = connection.cursor()
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        cursor.close()
        return True
        
    except psycopg2.Error as e:
        print(f"Error executing test query: {e}")
        return False


def main():
    """Main function to demonstrate PostgreSQL connection"""
    
    # You can set these as environment variables for security
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_password = os.getenv("DB_PASSWORD", "")  # In production, use secure methods to handle passwords
    db_port = int(os.getenv("DB_PORT", "5432"))
    
    print(f"Attempting to connect to PostgreSQL database: {db_name} at {db_host}:{db_port}")
    
    # Connect to the database
    conn = connect_to_postgres(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    if conn:
        # Test the connection
        if test_connection(conn):
            print("Database connection test successful!")
        else:
            print("Database connection test failed!")
        
        # Close the connection
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to establish database connection.")


if __name__ == "__main__":
    main()