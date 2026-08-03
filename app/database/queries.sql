-- ============================================================
-- SmartSupply
-- Business Intelligence & Supply Chain Queries
-- ============================================================

USE smartsupply;


-- ============================================================
-- QUERY 1
-- Show all suppliers
-- ============================================================

SELECT
    supplier_id,
    supplier_code,
    supplier_name,
    city,
    state,
    supplier_rating,
    average_lead_time_days,
    status
FROM suppliers
ORDER BY supplier_rating DESC;


-- ============================================================
-- QUERY 2
-- Products with current inventory
-- ============================================================

SELECT
    p.sku,
    p.product_name,
    w.warehouse_name,
    i.quantity_on_hand,
    i.quantity_reserved,
    i.quantity_available,
    i.reorder_level
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id
ORDER BY p.product_name;


-- ============================================================
-- QUERY 3
-- Low-stock products
-- ============================================================

SELECT
    p.sku,
    p.product_name,
    w.warehouse_name,
    i.quantity_available,
    i.reorder_level
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id
WHERE i.quantity_available <= i.reorder_level
ORDER BY i.quantity_available ASC;


-- ============================================================
-- QUERY 4
-- Critical inventory shortage
-- ============================================================

SELECT
    p.sku,
    p.product_name,
    w.warehouse_name,
    i.quantity_available,
    i.safety_stock,
    (i.safety_stock - i.quantity_available) AS shortage_quantity
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id
WHERE i.quantity_available < i.safety_stock
ORDER BY shortage_quantity DESC;


-- ============================================================
-- QUERY 5
-- Inventory value by warehouse
-- ============================================================

SELECT
    w.warehouse_name,

    SUM(
        i.quantity_on_hand * p.unit_cost
    ) AS inventory_value

FROM inventory i

JOIN products p
    ON i.product_id = p.product_id

JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id

GROUP BY
    w.warehouse_id,
    w.warehouse_name

ORDER BY inventory_value DESC;


-- ============================================================
-- QUERY 6
-- Total inventory value
-- ============================================================

SELECT
    SUM(
        i.quantity_on_hand * p.unit_cost
    ) AS total_inventory_value

FROM inventory i

JOIN products p
    ON i.product_id = p.product_id;


-- ============================================================
-- QUERY 7
-- Supplier performance ranking
-- ============================================================

SELECT
    s.supplier_name,

    ROUND(
        AVG(sp.performance_score),
        2
    ) AS average_performance_score,

    ROUND(
        AVG(sp.delivery_delay_days),
        2
    ) AS average_delivery_delay,

    SUM(sp.quality_issue_count)
        AS total_quality_issues

FROM supplier_performance sp

JOIN suppliers s
    ON sp.supplier_id = s.supplier_id

GROUP BY
    s.supplier_id,
    s.supplier_name

ORDER BY
    average_performance_score DESC;


-- ============================================================
-- QUERY 8
-- Suppliers with longest lead time
-- ============================================================

SELECT
    supplier_name,
    average_lead_time_days,
    supplier_rating

FROM suppliers

WHERE status = 'ACTIVE'

ORDER BY
    average_lead_time_days DESC;


-- ============================================================
-- QUERY 9
-- Purchase order status summary
-- ============================================================

SELECT
    status,
    COUNT(*) AS purchase_order_count,
    SUM(total_amount) AS total_value

FROM purchase_orders

GROUP BY status

ORDER BY purchase_order_count DESC;


-- ============================================================
-- QUERY 10
-- Delayed purchase orders
-- ============================================================

SELECT
    po.po_number,
    s.supplier_name,
    po.expected_delivery_date,
    po.actual_delivery_date,

    DATEDIFF(
        po.actual_delivery_date,
        po.expected_delivery_date
    ) AS delay_days

FROM purchase_orders po

JOIN suppliers s
    ON po.supplier_id = s.supplier_id

WHERE
    po.actual_delivery_date IS NOT NULL

    AND po.actual_delivery_date
        > po.expected_delivery_date

ORDER BY delay_days DESC;


-- ============================================================
-- QUERY 11
-- Sales revenue by product
-- ============================================================

SELECT
    p.sku,
    p.product_name,

    SUM(soi.quantity)
        AS units_sold,

    SUM(soi.quantity * soi.unit_price)
        AS revenue

FROM sales_order_items soi

JOIN products p
    ON soi.product_id = p.product_id

JOIN sales_orders so
    ON soi.order_id = so.order_id

WHERE so.status <> 'CANCELLED'

GROUP BY
    p.product_id,
    p.sku,
    p.product_name

ORDER BY revenue DESC;


-- ============================================================
-- QUERY 12
-- Top-selling products
-- ============================================================

SELECT
    p.product_name,

    SUM(soi.quantity)
        AS total_units_sold

FROM sales_order_items soi

JOIN products p
    ON soi.product_id = p.product_id

JOIN sales_orders so
    ON soi.order_id = so.order_id

WHERE so.status <> 'CANCELLED'

GROUP BY
    p.product_id,
    p.product_name

ORDER BY
    total_units_sold DESC

LIMIT 10;


-- ============================================================
-- QUERY 13
-- Shipment performance
-- ============================================================

SELECT
    status,
    COUNT(*) AS shipment_count,

    SUM(shipping_cost)
        AS total_shipping_cost

FROM shipments

GROUP BY status

ORDER BY shipment_count DESC;


-- ============================================================
-- QUERY 14
-- Delayed shipments
-- ============================================================

SELECT
    shipment_number,
    carrier_name,
    destination_city,
    expected_delivery_date,
    actual_delivery_date,

    DATEDIFF(
        COALESCE(
            actual_delivery_date,
            CURRENT_DATE
        ),
        expected_delivery_date
    ) AS delay_days

FROM shipments

WHERE
    COALESCE(
        actual_delivery_date,
        CURRENT_DATE
    ) > expected_delivery_date

ORDER BY delay_days DESC;


-- ============================================================
-- QUERY 15
-- Warehouse utilization
-- ============================================================

SELECT
    w.warehouse_name,

    w.capacity_units,

    SUM(i.quantity_on_hand)
        AS current_inventory,

    ROUND(
        (
            SUM(i.quantity_on_hand)
            / w.capacity_units
        ) * 100,
        2
    ) AS utilization_percentage

FROM warehouses w

JOIN inventory i
    ON w.warehouse_id = i.warehouse_id

GROUP BY
    w.warehouse_id,
    w.warehouse_name,
    w.capacity_units

ORDER BY utilization_percentage DESC;


-- ============================================================
-- QUERY 16
-- Pending reorder recommendations
-- ============================================================

SELECT
    r.recommendation_id,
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

WHERE r.status = 'PENDING'

ORDER BY
    FIELD(
        r.priority,
        'CRITICAL',
        'HIGH',
        'MEDIUM',
        'LOW'
    );


-- ============================================================
-- QUERY 17
-- Forecast accuracy
-- ============================================================

SELECT
    product_id,

    ROUND(
        AVG(
            ABS(
                forecast_quantity
                - actual_quantity
            )
        ),
        2
    ) AS mean_absolute_error

FROM demand_forecasts

WHERE actual_quantity IS NOT NULL

GROUP BY product_id

ORDER BY mean_absolute_error ASC;


-- ============================================================
-- QUERY 18
-- Forecast vs actual demand
-- ============================================================

SELECT
    p.product_name,

    df.forecast_date,

    df.forecast_quantity,

    df.actual_quantity,

    (
        df.actual_quantity
        - df.forecast_quantity
    ) AS forecast_error

FROM demand_forecasts df

JOIN products p
    ON df.product_id = p.product_id

ORDER BY
    df.forecast_date;


-- ============================================================
-- QUERY 19
-- Products requiring reorder
-- ============================================================

SELECT
    p.sku,
    p.product_name,

    w.warehouse_name,

    i.quantity_available,
    i.reorder_level,

    CASE
        WHEN i.quantity_available < i.safety_stock
            THEN 'CRITICAL'

        WHEN i.quantity_available <= i.reorder_level
            THEN 'HIGH'

        ELSE 'NORMAL'
    END AS stock_status

FROM inventory i

JOIN products p
    ON i.product_id = p.product_id

JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id

ORDER BY
    CASE
        WHEN i.quantity_available < i.safety_stock
            THEN 1

        WHEN i.quantity_available <= i.reorder_level
            THEN 2

        ELSE 3
    END;


-- ============================================================
-- QUERY 20
-- Overall SmartSupply KPI summary
-- ============================================================

SELECT

    (
        SELECT COUNT(*)
        FROM products
        WHERE status = 'ACTIVE'
    ) AS active_products,

    (
        SELECT COUNT(*)
        FROM suppliers
        WHERE status = 'ACTIVE'
    ) AS active_suppliers,

    (
        SELECT COUNT(*)
        FROM warehouses
        WHERE status = 'ACTIVE'
    ) AS active_warehouses,

    (
        SELECT COUNT(*)
        FROM purchase_orders
    ) AS total_purchase_orders,

    (
        SELECT COUNT(*)
        FROM sales_orders
    ) AS total_sales_orders,

    (
        SELECT COUNT(*)
        FROM shipments
    ) AS total_shipments,

    (
        SELECT
            SUM(
                i.quantity_on_hand * p.unit_cost
            )
        FROM inventory i
        JOIN products p
            ON i.product_id = p.product_id
    ) AS total_inventory_value;


-- ============================================================
-- QUERIES COMPLETE
-- ============================================================