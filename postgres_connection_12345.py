import psycopg2
from psycopg2 import sql
import os
from typing import Optional

class PostgreSQLConnection:
    """
    A class to handle PostgreSQL database connections using psycopg2
    """
    
    def __init__(self, host: str = "localhost", port: int = 5432, 
                 database: str = None, user: str = None, password: str = None):
        """
        Initialize connection parameters
        """
        self.host = host
        self.port = port
        self.database = database or os.getenv("POSTGRES_DB", "postgres")
        self.user = user or os.getenv("POSTGRES_USER", "postgres")
        self.password = password or os.getenv("POSTGRES_PASSWORD", "")
        self.connection = None
        self.cursor = None
    
    def connect(self) -> bool:
        """
        Establish connection to PostgreSQL database
        """
        try:
            self.connection = psycopg2.connect(
                host=self.host,
                port=self.port,
                database=self.database,
                user=self.user,
                password=self.password
            )
            self.cursor = self.connection.cursor()
            print("Successfully connected to PostgreSQL database")
            return True
        except psycopg2.Error as e:
            print(f"Error connecting to PostgreSQL: {e}")
            return False
    
    def execute_query(self, query: str, params: Optional[tuple] = None):
        """
        Execute a SELECT query
        """
        try:
            self.cursor.execute(query, params)
            return self.cursor.fetchall()
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            return None
    
    def execute_command(self, command: str, params: Optional[tuple] = None):
        """
        Execute an INSERT, UPDATE, DELETE, or other command
        """
        try:
            self.cursor.execute(command, params)
            self.connection.commit()
            return True
        except psycopg2.Error as e:
            print(f"Error executing command: {e}")
            self.connection.rollback()
            return False
    
    def close_connection(self):
        """
        Close the database connection
        """
        if self.cursor:
            self.cursor.close()
        if self.connection:
            self.connection.close()
        print("PostgreSQL connection closed")


# Example usage
if __name__ == "__main__":
    # Create connection instance
    db = PostgreSQLConnection(
        host="localhost",
        database="testdb",
        user="postgres",
        password="password"
    )
    
    # Connect to the database
    if db.connect():
        # Example: Create a table
        create_table_query = """
        CREATE TABLE IF NOT EXISTS users (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(100) UNIQUE NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
        """
        db.execute_command(create_table_query)
        
        # Example: Insert a record
        insert_query = "INSERT INTO users (name, email) VALUES (%s, %s);"
        db.execute_command(insert_query, ("John Doe", "john@example.com"))
        
        # Example: Query records
        select_query = "SELECT * FROM users;"
        results = db.execute_query(select_query)
        if results:
            print("Users in database:")
            for row in results:
                print(f"ID: {row[0]}, Name: {row[1]}, Email: {row[2]}, Created: {row[3]}")
        
        # Close the connection
        db.close_connection()