import os
import pyodbc
from dotenv import load_dotenv

# Load variables from .env file
load_dotenv()

# Build the connection string using environment variables
server = os.getenv('DB_SERVER')
database = os.getenv('DB_NAME')

# Check if environment variables were actually loaded
if not server or not database:
    print("❌ Error: DB_SERVER or DB_NAME not found in .env file.")
else:
    # Double braces around the driver are necessary because it's an f-string
    conn_str = f'DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={server};DATABASE={database};Trusted_Connection=yes;'

def get_connection():
    """Establishes and returns a connection to the SQL Server."""
    try:
        conn = pyodbc.connect(conn_str)
        print("Successfully connected to SQL Server!")
        return conn
    except Exception as e:
        print(f"Error connecting to SQL Server: {e}")
        return None
