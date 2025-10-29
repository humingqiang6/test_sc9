import mysql.connector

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
        
        print('Total number of rows in the result:', cursor.rowcount)
        print('
Printing each row:')
        for row in records:
            print(row)
            
    except mysql.connector.Error as error:
        print(f'Error while connecting to MySQL: {error}')
        
    finally:
        # Closing database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print('MySQL connection is closed')

if __name__ == '__main__':
    print('Executing MySQL SELECT query...')
    execute_mysql_select()
