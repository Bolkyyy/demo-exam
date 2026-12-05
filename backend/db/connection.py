import psycopg

def get_connection():
    return psycopg.connect(
        host="localhost",
        port=5432,
        dbname="chudo_obuv",
        user="postgres",
        password="artur1yura2",
        connect_timeout=5
    )