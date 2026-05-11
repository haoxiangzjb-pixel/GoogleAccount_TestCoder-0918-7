import psycopg2

def connect_to_postgresql():
    """Connect to PostgreSQL database using psycopg2."""
    try:
        # Connection parameters - update these with your actual database credentials
        conn = psycopg2.connect(
            host='localhost',
            database='your_database',
            user='your_username',
            password='your_password',
            port='5432'
        )
        
        # Create a cursor object
        cur = conn.cursor()
        
        # Execute a sample query
        cur.execute('SELECT version();')
        
        # Fetch the result
        db_version = cur.fetchone()
        print(f'Connected to PostgreSQL version: {db_version[0]}')
        
        # Close cursor and connection
        cur.close()
        conn.close()
        print('Connection closed.')
        
        return conn
        
    except psycopg2.Error as e:
        print(f'Error connecting to PostgreSQL: {e}')
        return None

if __name__ == '__main__':
    connect_to_postgresql()
