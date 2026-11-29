
from database.connection import get_connection


connection = None
cursor = None

try:
    # Establish connection
    connection = get_connection()

    print("Successfully connected to MySQL!")

    # Create a cursor to execute SQL statements
    cursor = connection.cursor()

    # Execute a SQL query
    cursor.execute("SELECT DATABASE(), VERSION()")

    # Retrieve the query result
    result = cursor.fetchone()

    print("Database:", result[0])
    print("MySQL version:", result[1])

except Exception as error:
    print("Database connection failed:")
    print(error)

finally:
    # Clean up database resources
    if cursor is not None:
        cursor.close()

    if connection is not None and connection.is_connected():
        connection.close()
        print("Database connection closed.")
