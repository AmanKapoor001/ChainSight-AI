from app.database.db_operations import fetch_all, fetch_one


# ============================================================
# SHIPMENT MANAGEMENT
# ============================================================

def get_all_shipments():
    """
    Get all shipments with order and warehouse information.
    """

    query = """
        SELECT
            sh.shipment_id,
            sh.shipment_number,
            sh.order_id,
            sh.carrier_name,
            sh.tracking_number,
            w.warehouse_name AS origin_warehouse,
            sh.destination_city,
            sh.destination_state,
            sh.shipping_date,
            sh.expected_delivery_date,
            sh.actual_delivery_date,
            sh.shipping_cost,
            sh.status

        FROM shipments sh

        JOIN warehouses w
            ON sh.origin_warehouse_id = w.warehouse_id

        ORDER BY sh.shipping_date DESC;
    """

    return fetch_all(query)


def get_shipment_by_id(shipment_id):
    """
    Get details of a specific shipment.
    """

    query = """
        SELECT
            sh.shipment_id,
            sh.shipment_number,
            sh.order_id,
            sh.carrier_name,
            sh.tracking_number,
            w.warehouse_name AS origin_warehouse,
            sh.destination_city,
            sh.destination_state,
            sh.shipping_date,
            sh.expected_delivery_date,
            sh.actual_delivery_date,
            sh.shipping_cost,
            sh.status

        FROM shipments sh

        JOIN warehouses w
            ON sh.origin_warehouse_id = w.warehouse_id

        WHERE sh.shipment_id = %s;
    """

    return fetch_one(query, (shipment_id,))


def get_shipments_by_status(status):
    """
    Get shipments filtered by status.
    """

    query = """
        SELECT
            sh.shipment_id,
            sh.shipment_number,
            sh.order_id,
            sh.carrier_name,
            sh.tracking_number,
            w.warehouse_name AS origin_warehouse,
            sh.destination_city,
            sh.destination_state,
            sh.shipping_date,
            sh.expected_delivery_date,
            sh.actual_delivery_date,
            sh.shipping_cost,
            sh.status

        FROM shipments sh

        JOIN warehouses w
            ON sh.origin_warehouse_id = w.warehouse_id

        WHERE sh.status = %s

        ORDER BY sh.shipping_date DESC;
    """

    return fetch_all(query, (status,))


def get_delayed_shipments():
    """
    Get shipments where the actual delivery date
    was later than the expected delivery date.
    """

    query = """
        SELECT
            sh.shipment_id,
            sh.shipment_number,
            sh.order_id,
            sh.carrier_name,
            sh.tracking_number,
            w.warehouse_name AS origin_warehouse,
            sh.destination_city,
            sh.destination_state,
            sh.expected_delivery_date,
            sh.actual_delivery_date,

            DATEDIFF(
                sh.actual_delivery_date,
                sh.expected_delivery_date
            ) AS delay_days,

            sh.status

        FROM shipments sh

        JOIN warehouses w
            ON sh.origin_warehouse_id = w.warehouse_id

        WHERE sh.actual_delivery_date IS NOT NULL

          AND sh.actual_delivery_date >
              sh.expected_delivery_date

        ORDER BY delay_days DESC;
    """

    return fetch_all(query)


def get_shipment_summary():
    """
    Get overall shipment statistics.
    """

    query = """
        SELECT

            COUNT(*) AS total_shipments,

            SUM(
                CASE
                    WHEN status = 'DELIVERED'
                    THEN 1
                    ELSE 0
                END
            ) AS delivered_shipments,

            SUM(
                CASE
                    WHEN status = 'IN_TRANSIT'
                    THEN 1
                    ELSE 0
                END
            ) AS in_transit_shipments,

            SUM(
                CASE
                    WHEN status = 'PENDING'
                    THEN 1
                    ELSE 0
                END
            ) AS pending_shipments,

            SUM(shipping_cost) AS total_shipping_cost

        FROM shipments;
    """

    return fetch_one(query)


# ============================================================
# MAIN TEST
# ============================================================

if __name__ == "__main__":

    print("\n🚚 SHIPMENT SUMMARY")
    print("-" * 50)

    summary = get_shipment_summary()

    if summary:

        print(
            f"Total shipments: "
            f"{summary['total_shipments']}"
        )

        print(
            f"Delivered shipments: "
            f"{summary['delivered_shipments']}"
        )

        print(
            f"In-transit shipments: "
            f"{summary['in_transit_shipments']}"
        )

        print(
            f"Pending shipments: "
            f"{summary['pending_shipments']}"
        )

        print(
            f"Total shipping cost: "
            f"₹{summary['total_shipping_cost']}"
        )

    print("\n🚚 ALL SHIPMENTS")
    print("-" * 50)

    shipments = get_all_shipments()

    for shipment in shipments:

        print(
            f"{shipment['shipment_number']} | "
            f"{shipment['carrier_name']} | "
            f"{shipment['tracking_number']} | "
            f"{shipment['origin_warehouse']} → "
            f"{shipment['destination_city']} | "
            f"{shipment['status']}"
        )

    print("\n⚠️ DELAYED SHIPMENTS")
    print("-" * 50)

    delayed_shipments = get_delayed_shipments()

    if delayed_shipments:

        for shipment in delayed_shipments:

            print(
                f"{shipment['shipment_number']} | "
                f"{shipment['carrier_name']} | "
                f"Delay: "
                f"{shipment['delay_days']} days"
            )

    else:

        print("No delayed shipments found.")