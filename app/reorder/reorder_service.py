from app.database.db_operations import fetch_all, fetch_one


# ============================================================
# REORDER SUMMARY
# ============================================================

def get_reorder_summary():
    """
    Get summary of pending reorder recommendations.
    """

    query = """
        SELECT
            COUNT(*) AS total_recommendations,

            SUM(
                CASE
                    WHEN priority = 'CRITICAL'
                    THEN 1
                    ELSE 0
                END
            ) AS critical_recommendations,

            SUM(
                CASE
                    WHEN priority = 'HIGH'
                    THEN 1
                    ELSE 0
                END
            ) AS high_recommendations,

            SUM(
                CASE
                    WHEN priority = 'MEDIUM'
                    THEN 1
                    ELSE 0
                END
            ) AS medium_recommendations,

            SUM(
                CASE
                    WHEN priority = 'LOW'
                    THEN 1
                    ELSE 0
                END
            ) AS low_recommendations,

            SUM(recommended_quantity)
                AS total_recommended_quantity

        FROM reorder_recommendations

        WHERE status = 'PENDING';
    """

    return fetch_one(query)


# ============================================================
# PENDING REORDER RECOMMENDATIONS
# ============================================================

def get_pending_recommendations():
    """
    Get all pending reorder recommendations
    with product, warehouse and supplier information.
    """

    query = """
        SELECT
            r.recommendation_id,

            p.sku,
            p.product_name,

            w.warehouse_name,

            r.current_stock,
            r.forecasted_demand,
            r.safety_stock,
            r.recommended_quantity,

            s.supplier_name,

            r.priority,
            r.reason,
            r.status,
            r.created_at

        FROM reorder_recommendations r

        JOIN products p
            ON r.product_id = p.product_id

        JOIN warehouses w
            ON r.warehouse_id = w.warehouse_id

        LEFT JOIN suppliers s
            ON r.recommended_supplier_id = s.supplier_id

        WHERE r.status = 'PENDING'

        ORDER BY
            CASE
                WHEN r.priority = 'CRITICAL'
                    THEN 1
                WHEN r.priority = 'HIGH'
                    THEN 2
                WHEN r.priority = 'MEDIUM'
                    THEN 3
                WHEN r.priority = 'LOW'
                    THEN 4
                ELSE 5
            END,

            r.recommended_quantity DESC;
    """

    return fetch_all(query)


# ============================================================
# CRITICAL REORDERS
# ============================================================

def get_critical_recommendations():
    """
    Get critical reorder recommendations.
    """

    query = """
        SELECT
            r.recommendation_id,

            p.sku,
            p.product_name,

            w.warehouse_name,

            r.current_stock,
            r.forecasted_demand,
            r.safety_stock,
            r.recommended_quantity,

            s.supplier_name,

            r.priority,
            r.reason

        FROM reorder_recommendations r

        JOIN products p
            ON r.product_id = p.product_id

        JOIN warehouses w
            ON r.warehouse_id = w.warehouse_id

        LEFT JOIN suppliers s
            ON r.recommended_supplier_id = s.supplier_id

        WHERE r.priority = 'CRITICAL'
          AND r.status = 'PENDING'

        ORDER BY r.recommended_quantity DESC;
    """

    return fetch_all(query)


# ============================================================
# REORDER RECOMMENDATIONS BY SUPPLIER
# ============================================================

def get_recommendations_by_supplier():
    """
    Summarize pending reorder quantities by supplier.
    """

    query = """
        SELECT

            COALESCE(
                s.supplier_name,
                'No Supplier Assigned'
            ) AS supplier_name,

            COUNT(
                r.recommendation_id
            ) AS recommendation_count,

            SUM(
                r.recommended_quantity
            ) AS total_recommended_quantity

        FROM reorder_recommendations r

        LEFT JOIN suppliers s
            ON r.recommended_supplier_id =
               s.supplier_id

        WHERE r.status = 'PENDING'

        GROUP BY
            r.recommended_supplier_id,
            s.supplier_name

        ORDER BY
            total_recommended_quantity DESC;
    """

    return fetch_all(query)


# ============================================================
# MAIN TEST
# ============================================================

if __name__ == "__main__":

    print("\n🔄 REORDER SUMMARY")
    print("-" * 50)

    summary = get_reorder_summary()

    if summary:

        print(
            f"Total recommendations: "
            f"{summary['total_recommendations']}"
        )

        print(
            f"Critical recommendations: "
            f"{summary['critical_recommendations']}"
        )

        print(
            f"High recommendations: "
            f"{summary['high_recommendations']}"
        )

        print(
            f"Medium recommendations: "
            f"{summary['medium_recommendations']}"
        )

        print(
            f"Low recommendations: "
            f"{summary['low_recommendations']}"
        )

        print(
            f"Total recommended quantity: "
            f"{summary['total_recommended_quantity']}"
        )

    print("\n⚠️ PENDING REORDER RECOMMENDATIONS")
    print("-" * 50)

    recommendations = get_pending_recommendations()

    if recommendations:

        for row in recommendations:

            print(
                f"{row['sku']} | "
                f"{row['product_name']} | "
                f"{row['warehouse_name']} | "
                f"Current: {row['current_stock']} | "
                f"Forecast: {row['forecasted_demand']} | "
                f"Safety: {row['safety_stock']} | "
                f"Reorder: {row['recommended_quantity']} | "
                f"Supplier: {row['supplier_name']} | "
                f"Priority: {row['priority']}"
            )

    else:

        print("No pending reorder recommendations.")

    print("\n🚨 CRITICAL REORDERS")
    print("-" * 50)

    critical = get_critical_recommendations()

    if critical:

        for row in critical:

            print(
                f"{row['sku']} | "
                f"{row['product_name']} | "
                f"{row['warehouse_name']} | "
                f"Current: {row['current_stock']} | "
                f"Recommended: {row['recommended_quantity']} | "
                f"Priority: {row['priority']} | "
                f"{row['reason']}"
            )

    else:

        print("No critical reorder recommendations.")

    print("\n🏭 REORDER QUANTITY BY SUPPLIER")
    print("-" * 50)

    supplier_reorders = get_recommendations_by_supplier()

    for row in supplier_reorders:

        print(
            f"{row['supplier_name']} | "
            f"Recommendations: "
            f"{row['recommendation_count']} | "
            f"Quantity: "
            f"{row['total_recommended_quantity']}"
        )