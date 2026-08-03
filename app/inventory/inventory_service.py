from app.database.db_operations import fetch_all, fetch_one


def get_all_inventory():
    """
    Get all inventory records with product and warehouse details.
    """

    query = """
        SELECT
            p.product_id,
            p.sku,
            p.product_name,
            w.warehouse_id,
            w.warehouse_name,
            i.quantity_on_hand,
            i.quantity_reserved,
            i.quantity_available,
            i.reorder_level,
            i.safety_stock,

            CASE
                WHEN i.quantity_available < i.safety_stock
                    THEN 'CRITICAL'
                WHEN i.quantity_available <= i.reorder_level
                    THEN 'LOW STOCK'
                ELSE 'AVAILABLE'
            END AS stock_status

        FROM inventory i

        JOIN products p
            ON i.product_id = p.product_id

        JOIN warehouses w
            ON i.warehouse_id = w.warehouse_id

        ORDER BY p.product_name;
    """

    return fetch_all(query)


def get_low_stock_inventory():
    """
    Get products whose available quantity
    is at or below the reorder level.
    """

    query = """
        SELECT
            p.sku,
            p.product_name,
            w.warehouse_name,
            i.quantity_available,
            i.reorder_level,
            i.safety_stock,

            CASE
                WHEN i.quantity_available < i.safety_stock
                    THEN 'CRITICAL'
                ELSE 'LOW STOCK'
            END AS stock_status

        FROM inventory i

        JOIN products p
            ON i.product_id = p.product_id

        JOIN warehouses w
            ON i.warehouse_id = w.warehouse_id

        WHERE i.quantity_available <= i.reorder_level

        ORDER BY i.quantity_available ASC;
    """

    return fetch_all(query)


def get_inventory_by_warehouse(warehouse_id):
    """
    Get inventory for a specific warehouse.
    """

    query = """
        SELECT
            p.sku,
            p.product_name,
            w.warehouse_name,
            i.quantity_on_hand,
            i.quantity_reserved,
            i.quantity_available,
            i.reorder_level,
            i.safety_stock

        FROM inventory i

        JOIN products p
            ON i.product_id = p.product_id

        JOIN warehouses w
            ON i.warehouse_id = w.warehouse_id

        WHERE i.warehouse_id = %s

        ORDER BY p.product_name;
    """

    return fetch_all(query, (warehouse_id,))


def get_product_inventory(product_id):
    """
    Get inventory information for a specific product.
    """

    query = """
        SELECT
            p.sku,
            p.product_name,
            w.warehouse_name,
            i.quantity_on_hand,
            i.quantity_reserved,
            i.quantity_available,
            i.reorder_level,
            i.safety_stock

        FROM inventory i

        JOIN products p
            ON i.product_id = p.product_id

        JOIN warehouses w
            ON i.warehouse_id = w.warehouse_id

        WHERE i.product_id = %s

        ORDER BY w.warehouse_name;
    """

    return fetch_all(query, (product_id,))


def get_inventory_summary():
    """
    Get a summary of the inventory system.
    """

    query = """
        SELECT
            COUNT(*) AS total_inventory_records,

            SUM(quantity_on_hand) AS total_quantity_on_hand,

            SUM(quantity_reserved) AS total_quantity_reserved,

            SUM(quantity_available) AS total_quantity_available,

            SUM(
                CASE
                    WHEN quantity_available <= reorder_level
                    THEN 1
                    ELSE 0
                END
            ) AS low_stock_items,

            SUM(
                CASE
                    WHEN quantity_available < safety_stock
                    THEN 1
                    ELSE 0
                END
            ) AS critical_stock_items

        FROM inventory;
    """

    return fetch_one(query)


if __name__ == "__main__":

    print("\n📦 INVENTORY SUMMARY")
    print("-" * 50)

    summary = get_inventory_summary()

    if summary:
        print(f"Total inventory records: {summary['total_inventory_records']}")
        print(f"Quantity on hand: {summary['total_quantity_on_hand']}")
        print(f"Quantity reserved: {summary['total_quantity_reserved']}")
        print(f"Quantity available: {summary['total_quantity_available']}")
        print(f"Low stock items: {summary['low_stock_items']}")
        print(f"Critical stock items: {summary['critical_stock_items']}")

    print("\n⚠️ LOW STOCK INVENTORY")
    print("-" * 50)

    low_stock = get_low_stock_inventory()

    for item in low_stock:
        print(
            f"{item['sku']} | "
            f"{item['product_name']} | "
            f"{item['warehouse_name']} | "
            f"Available: {item['quantity_available']} | "
            f"Reorder: {item['reorder_level']} | "
            f"{item['stock_status']}"
        )