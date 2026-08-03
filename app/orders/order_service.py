from app.database.db_operations import fetch_all, fetch_one


# ============================================================
# PURCHASE ORDERS
# ============================================================

def get_all_purchase_orders():
    """
    Get all purchase orders with supplier and warehouse details.
    """

    query = """
        SELECT
            po.purchase_order_id,
            po.po_number,
            s.supplier_name,
            w.warehouse_name,
            po.order_date,
            po.expected_delivery_date,
            po.actual_delivery_date,
            po.status,
            po.total_amount

        FROM purchase_orders po

        JOIN suppliers s
            ON po.supplier_id = s.supplier_id

        JOIN warehouses w
            ON po.warehouse_id = w.warehouse_id

        ORDER BY po.order_date DESC;
    """

    return fetch_all(query)


def get_purchase_order_by_id(purchase_order_id):
    """
    Get a specific purchase order.
    """

    query = """
        SELECT
            po.purchase_order_id,
            po.po_number,
            s.supplier_name,
            w.warehouse_name,
            po.order_date,
            po.expected_delivery_date,
            po.actual_delivery_date,
            po.status,
            po.total_amount

        FROM purchase_orders po

        JOIN suppliers s
            ON po.supplier_id = s.supplier_id

        JOIN warehouses w
            ON po.warehouse_id = w.warehouse_id

        WHERE po.purchase_order_id = %s;
    """

    return fetch_one(query, (purchase_order_id,))


def get_purchase_order_items(purchase_order_id):
    """
    Get all products/items belonging to a purchase order.
    """

    query = """
        SELECT
            poi.po_item_id,
            p.sku,
            p.product_name,
            poi.quantity_ordered,
            poi.quantity_received,
            poi.unit_price,
            poi.total_price

        FROM purchase_order_items poi

        JOIN products p
            ON poi.product_id = p.product_id

        WHERE poi.purchase_order_id = %s

        ORDER BY p.product_name;
    """

    return fetch_all(query, (purchase_order_id,))


# ============================================================
# SALES ORDERS
# ============================================================

def get_all_sales_orders():
    """
    Get all sales orders with warehouse details.
    """

    query = """
        SELECT
            so.order_id,
            so.order_number,
            so.customer_id,
            w.warehouse_name,
            so.order_date,
            so.expected_delivery_date,
            so.actual_delivery_date,
            so.status,
            so.total_amount

        FROM sales_orders so

        JOIN warehouses w
            ON so.warehouse_id = w.warehouse_id

        ORDER BY so.order_date DESC;
    """

    return fetch_all(query)


def get_sales_order_by_id(order_id):
    """
    Get a specific sales order.
    """

    query = """
        SELECT
            so.order_id,
            so.order_number,
            so.customer_id,
            w.warehouse_name,
            so.order_date,
            so.expected_delivery_date,
            so.actual_delivery_date,
            so.status,
            so.total_amount

        FROM sales_orders so

        JOIN warehouses w
            ON so.warehouse_id = w.warehouse_id

        WHERE so.order_id = %s;
    """

    return fetch_one(query, (order_id,))


def get_sales_order_items(order_id):
    """
    Get all products/items belonging to a sales order.
    """

    query = """
        SELECT
            soi.order_item_id,
            p.sku,
            p.product_name,
            soi.quantity,
            soi.unit_price,
            soi.total_price

        FROM sales_order_items soi

        JOIN products p
            ON soi.product_id = p.product_id

        WHERE soi.order_id = %s

        ORDER BY p.product_name;
    """

    return fetch_all(query, (order_id,))


# ============================================================
# ORDER SUMMARIES
# ============================================================

def get_purchase_order_summary():
    """
    Get purchase order counts and total value.
    """

    query = """
        SELECT
            COUNT(*) AS total_purchase_orders,

            SUM(
                CASE
                    WHEN status = 'PLACED'
                    THEN 1
                    ELSE 0
                END
            ) AS placed_orders,

            SUM(
                CASE
                    WHEN status = 'RECEIVED'
                    THEN 1
                    ELSE 0
                END
            ) AS received_orders,

            SUM(total_amount) AS total_purchase_value

        FROM purchase_orders;
    """

    return fetch_one(query)


def get_sales_order_summary():
    """
    Get sales order counts and total value.
    """

    query = """
        SELECT
            COUNT(*) AS total_sales_orders,

            SUM(
                CASE
                    WHEN status = 'PLACED'
                    THEN 1
                    ELSE 0
                END
            ) AS placed_orders,

            SUM(
                CASE
                    WHEN status = 'DELIVERED'
                    THEN 1
                    ELSE 0
                END
            ) AS delivered_orders,

            SUM(total_amount) AS total_sales_value

        FROM sales_orders;
    """

    return fetch_one(query)


# ============================================================
# MAIN TEST
# ============================================================

if __name__ == "__main__":

    print("\n🛒 PURCHASE ORDER SUMMARY")
    print("-" * 50)

    purchase_summary = get_purchase_order_summary()

    if purchase_summary:
        print(
            f"Total purchase orders: "
            f"{purchase_summary['total_purchase_orders']}"
        )

        print(
            f"Placed orders: "
            f"{purchase_summary['placed_orders']}"
        )

        print(
            f"Received orders: "
            f"{purchase_summary['received_orders']}"
        )

        print(
            f"Total purchase value: "
            f"{purchase_summary['total_purchase_value']}"
        )

    print("\n📦 PURCHASE ORDERS")
    print("-" * 50)

    purchase_orders = get_all_purchase_orders()

    for order in purchase_orders:
        print(
            f"{order['po_number']} | "
            f"{order['supplier_name']} | "
            f"{order['warehouse_name']} | "
            f"{order['status']} | "
            f"₹{order['total_amount']}"
        )

    print("\n🛍️ SALES ORDER SUMMARY")
    print("-" * 50)

    sales_summary = get_sales_order_summary()

    if sales_summary:
        print(
            f"Total sales orders: "
            f"{sales_summary['total_sales_orders']}"
        )

        print(
            f"Placed orders: "
            f"{sales_summary['placed_orders']}"
        )

        print(
            f"Delivered orders: "
            f"{sales_summary['delivered_orders']}"
        )

        print(
            f"Total sales value: "
            f"{sales_summary['total_sales_value']}"
        )

    print("\n🛍️ SALES ORDERS")
    print("-" * 50)

    sales_orders = get_all_sales_orders()

    for order in sales_orders:
        print(
            f"{order['order_number']} | "
            f"Customer ID: {order['customer_id']} | "
            f"{order['warehouse_name']} | "
            f"{order['status']} | "
            f"₹{order['total_amount']}"
        )