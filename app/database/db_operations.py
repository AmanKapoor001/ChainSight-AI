from app.config.database import get_connection


def fetch_all(query, params=None):
    """Execute a SELECT query and return all rows."""

    connection = get_connection()

    if connection is None:
        return []

    cursor = None

    try:
        cursor = connection.cursor(dictionary=True)
        cursor.execute(query, params or ())
        return cursor.fetchall()

    except Exception as e:
        print(f"❌ Query failed: {e}")
        return []

    finally:
        if cursor:
            cursor.close()

        connection.close()


def fetch_one(query, params=None):
    """Execute a SELECT query and return one row."""

    connection = get_connection()

    if connection is None:
        return None

    cursor = None

    try:
        cursor = connection.cursor(dictionary=True)
        cursor.execute(query, params or ())
        return cursor.fetchone()

    except Exception as e:
        print(f"❌ Query failed: {e}")
        return None

    finally:
        if cursor:
            cursor.close()

        connection.close()


def execute_query(query, params=None):
    """Execute INSERT, UPDATE, or DELETE query."""

    connection = get_connection()

    if connection is None:
        return False

    cursor = None

    try:
        cursor = connection.cursor()
        cursor.execute(query, params or ())
        connection.commit()

        return True

    except Exception as e:
        connection.rollback()
        print(f"❌ Database operation failed: {e}")
        return False

    finally:
        if cursor:
            cursor.close()

        connection.close()


if __name__ == "__main__":

    products = fetch_all("""
        SELECT
            product_id,
            sku,
            product_name
        FROM products
        LIMIT 5
    """)

    print("\n📦 SmartSupply Products:")

    for product in products:
        print(
            product["product_id"],
            product["sku"],
            product["product_name"]
        )