import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Execute a SELECT query on MySQL database
    """
    try:
        # Database connection parameters - modify these according to your setup
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        cursor = connection.cursor()
        
        # Example SELECT query - modify this query according to your needs
        select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual table and query
        cursor.execute(select_query)
        
        # Fetch all records
        records = cursor.fetchall()
        
        print("Total number of rows in the result:", cursor.rowcount)
        print("\nPrinting each row:")
        for row in records:
            print(row)
            
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
    finally:
        # Closing database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    print("Executing MySQL SELECT query...")
    execute_mysql_select()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nThis script would normally be saved with a random name like: {random_filename}")
    
    # Note: The actual random naming would happen when saving the file,
    # but the functionality is included in this script