USE smartsupply;

DELIMITER //

-- ============================================================
-- PROCEDURE: Update Inventory
-- ============================================================

CREATE PROCEDURE update_inventory(
    IN pid INT,
    IN wid INT,
    IN qty INT
)
BEGIN

    UPDATE inventory

    SET quantity_on_hand = quantity_on_hand + qty

    WHERE product_id = pid
      AND warehouse_id = wid;

END //

DELIMITER ;