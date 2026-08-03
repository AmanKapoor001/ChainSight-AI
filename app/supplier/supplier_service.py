from app.database.db_operations import fetch_all, fetch_one


def get_all_suppliers():
    """
    Get all active suppliers.
    """

    query = """
        SELECT
            supplier_id,
            supplier_code,
            supplier_name,
            contact_person,
            email,
            phone,
            address,
            city,
            state,
            country,
            supplier_rating,
            average_lead_time_days,
            payment_terms,
            status
        FROM suppliers
        WHERE status = 'ACTIVE'
        ORDER BY supplier_name;
    """

    return fetch_all(query)


def get_supplier_by_id(supplier_id):
    """
    Get details of a specific supplier.
    """

    query = """
        SELECT
            supplier_id,
            supplier_code,
            supplier_name,
            contact_person,
            email,
            phone,
            address,
            city,
            state,
            country,
            supplier_rating,
            average_lead_time_days,
            payment_terms,
            status
        FROM suppliers
        WHERE supplier_id = %s;
    """

    return fetch_one(query, (supplier_id,))


def get_supplier_products(supplier_id):
    """
    Get products supplied by a specific supplier.
    """

    query = """
        SELECT
            p.product_id,
            p.sku,
            p.product_name,
            sp.supplier_price,
            sp.minimum_order_quantity,
            sp.lead_time_days,
            sp.supplier_product_code,
            sp.is_primary_supplier

        FROM supplier_products sp

        JOIN products p
            ON sp.product_id = p.product_id

        WHERE sp.supplier_id = %s

        ORDER BY p.product_name;
    """

    return fetch_all(query, (supplier_id,))


def get_supplier_performance():
    """
    Get supplier performance information.
    """

    query = """
        SELECT
            s.supplier_name,
            sp.purchase_order_id,
            sp.delivery_date,
            sp.promised_date,
            sp.delivery_delay_days,
            sp.ordered_quantity,
            sp.received_quantity,
            sp.quality_issue_count,
            sp.performance_score

        FROM supplier_performance sp

        JOIN suppliers s
            ON sp.supplier_id = s.supplier_id

        ORDER BY sp.performance_score DESC;
    """

    return fetch_all(query)


def get_top_suppliers(limit=5):
    """
    Get the highest-rated active suppliers.
    """

    query = """
        SELECT
            supplier_id,
            supplier_code,
            supplier_name,
            city,
            state,
            supplier_rating,
            average_lead_time_days

        FROM suppliers

        WHERE status = 'ACTIVE'

        ORDER BY supplier_rating DESC

        LIMIT %s;
    """

    return fetch_all(query, (limit,))


def get_supplier_summary():
    """
    Get a summary of supplier information.
    """

    query = """
        SELECT
            COUNT(*) AS total_suppliers,

            ROUND(
                AVG(supplier_rating),
                2
            ) AS average_rating,

            SUM(
                CASE
                    WHEN status = 'ACTIVE'
                    THEN 1
                    ELSE 0
                END
            ) AS active_suppliers

        FROM suppliers;
    """

    return fetch_one(query)


if __name__ == "__main__":

    print("\n🏭 SUPPLIER SUMMARY")
    print("-" * 50)

    summary = get_supplier_summary()

    if summary:
        print(
            f"Total suppliers: "
            f"{summary['total_suppliers']}"
        )

        print(
            f"Average rating: "
            f"{summary['average_rating']}"
        )

        print(
            f"Active suppliers: "
            f"{summary['active_suppliers']}"
        )

    print("\n⭐ TOP SUPPLIERS")
    print("-" * 50)

    suppliers = get_top_suppliers()

    for supplier in suppliers:

        print(
            f"{supplier['supplier_name']} | "
            f"{supplier['city']}, {supplier['state']} | "
            f"Rating: {supplier['supplier_rating']} | "
            f"Lead time: "
            f"{supplier['average_lead_time_days']} days"
        )

    print("\n📊 SUPPLIER PERFORMANCE")
    print("-" * 50)

    performance = get_supplier_performance()

    for supplier in performance:

        print(
            f"{supplier['supplier_name']} | "
            f"Score: {supplier['performance_score']} | "
            f"Delay: "
            f"{supplier['delivery_delay_days']} days | "
            f"Quality issues: "
            f"{supplier['quality_issue_count']}"
        )