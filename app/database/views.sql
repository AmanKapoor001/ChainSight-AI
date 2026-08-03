USE smartsupply;

-- ============================================================
-- VIEW 1 : Inventory Status
-- ============================================================

CREATE OR REPLACE VIEW inventory_status AS

SELECT

    p.product_id,
    p.sku,
    p.product_name,

    w.warehouse_name,

    i.quantity_on_hand,
    i.quantity_reserved,
    i.quantity_available,

    i.reorder_level,
    i.safety_stock,

    CASE
        WHEN i.quantity_available <= i.safety_stock
            THEN 'CRITICAL'

        WHEN i.quantity_available <= i.reorder_level
            THEN 'LOW STOCK'

        ELSE 'AVAILABLE'
    END AS stock_status

FROM inventory i

JOIN products p
    ON i.product_id = p.product_id

JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id;