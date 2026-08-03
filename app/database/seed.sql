-- ============================================================
-- SmartSupply
-- Sample / Seed Data
-- ============================================================

USE smartsupply;


-- ============================================================
-- 1. PRODUCT CATEGORIES
-- ============================================================

INSERT INTO product_categories
(category_name, description)
VALUES
('Electronics', 'Electronic devices and components'),
('Automotive', 'Automotive parts and components'),
('Industrial Equipment', 'Industrial machinery and equipment'),
('Packaging', 'Packaging materials'),
('Office Supplies', 'Office and administrative supplies'),
('Safety Equipment', 'Workplace safety products'),
('Raw Materials', 'Manufacturing raw materials'),
('Consumer Goods', 'General consumer products');


-- ============================================================
-- 2. SUPPLIERS
-- ============================================================

INSERT INTO suppliers
(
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
)
VALUES
(
    'SUP001',
    'TechSource India',
    'Rajiv Sharma',
    'rajiv@techsource.in',
    '9876500001',
    'Industrial Area Phase 1',
    'New Delhi',
    'Delhi',
    'India',
    4.70,
    7,
    'Net 30',
    'ACTIVE'
),
(
    'SUP002',
    'Prime Components Pvt Ltd',
    'Ankit Verma',
    'ankit@primecomponents.in',
    '9876500002',
    'Sector 62 Industrial Area',
    'Noida',
    'Uttar Pradesh',
    'India',
    4.50,
    10,
    'Net 45',
    'ACTIVE'
),
(
    'SUP003',
    'Metro Industrial Supplies',
    'Suresh Kumar',
    'suresh@metroindustrial.in',
    '9876500003',
    'Industrial Estate',
    'Gurugram',
    'Haryana',
    'India',
    4.20,
    12,
    'Net 30',
    'ACTIVE'
),
(
    'SUP004',
    'Reliable Packaging Solutions',
    'Neha Gupta',
    'neha@reliablepackaging.in',
    '9876500004',
    'MIDC Industrial Zone',
    'Mumbai',
    'Maharashtra',
    'India',
    4.60,
    6,
    'Net 30',
    'ACTIVE'
),
(
    'SUP005',
    'Global Auto Parts',
    'Vikas Mehta',
    'vikas@globalauto.in',
    '9876500005',
    'Auto Industrial Park',
    'Pune',
    'Maharashtra',
    'India',
    4.30,
    14,
    'Net 45',
    'ACTIVE'
),
(
    'SUP006',
    'SafetyFirst Industries',
    'Pooja Singh',
    'pooja@safetyfirst.in',
    '9876500006',
    'Industrial Area',
    'Ahmedabad',
    'Gujarat',
    'India',
    4.80,
    5,
    'Net 30',
    'ACTIVE'
),
(
    'SUP007',
    'Industrial Raw Materials Ltd',
    'Amit Patel',
    'amit@irmaterials.in',
    '9876500007',
    'Industrial Zone',
    'Vadodara',
    'Gujarat',
    'India',
    4.10,
    15,
    'Net 60',
    'ACTIVE'
),
(
    'SUP008',
    'OfficePro Supplies',
    'Karan Malhotra',
    'karan@officepro.in',
    '9876500008',
    'Okhla Industrial Area',
    'New Delhi',
    'Delhi',
    'India',
    4.40,
    8,
    'Net 30',
    'ACTIVE'
);


-- ============================================================
-- 3. PRODUCTS
-- ============================================================

INSERT INTO products
(
    sku,
    product_name,
    category_id,
    description,
    unit_of_measure,
    unit_cost,
    selling_price,
    reorder_level,
    safety_stock,
    reorder_quantity,
    status
)
VALUES
(
    'ELEC001',
    'Industrial Control Panel',
    1,
    'Industrial electrical control panel',
    'UNIT',
    18500.00,
    24500.00,
    20,
    10,
    50,
    'ACTIVE'
),
(
    'ELEC002',
    'Lithium Battery Pack',
    1,
    'Rechargeable lithium battery pack',
    'UNIT',
    4500.00,
    6500.00,
    50,
    20,
    100,
    'ACTIVE'
),
(
    'ELEC003',
    'Temperature Sensor',
    1,
    'Industrial temperature monitoring sensor',
    'UNIT',
    1200.00,
    1800.00,
    75,
    25,
    150,
    'ACTIVE'
),
(
    'AUTO001',
    'Brake Assembly',
    2,
    'Automotive brake assembly',
    'UNIT',
    3200.00,
    4800.00,
    40,
    20,
    100,
    'ACTIVE'
),
(
    'AUTO002',
    'Oil Filter',
    2,
    'Automotive engine oil filter',
    'UNIT',
    450.00,
    700.00,
    100,
    50,
    300,
    'ACTIVE'
),
(
    'IND001',
    'Hydraulic Pump',
    3,
    'Industrial hydraulic pump',
    'UNIT',
    12500.00,
    17500.00,
    15,
    5,
    30,
    'ACTIVE'
),
(
    'IND002',
    'Industrial Motor',
    3,
    'Heavy duty industrial motor',
    'UNIT',
    22000.00,
    29500.00,
    10,
    5,
    25,
    'ACTIVE'
),
(
    'PACK001',
    'Corrugated Box',
    4,
    'Standard industrial corrugated box',
    'UNIT',
    35.00,
    60.00,
    500,
    200,
    1500,
    'ACTIVE'
),
(
    'PACK002',
    'Bubble Wrap Roll',
    4,
    'Protective bubble wrap packaging roll',
    'ROLL',
    250.00,
    400.00,
    100,
    50,
    300,
    'ACTIVE'
),
(
    'OFF001',
    'Printer Paper Box',
    5,
    'A4 printer paper box',
    'BOX',
    1800.00,
    2300.00,
    30,
    10,
    75,
    'ACTIVE'
),
(
    'SAFE001',
    'Safety Helmet',
    6,
    'Industrial protective safety helmet',
    'UNIT',
    350.00,
    550.00,
    100,
    50,
    300,
    'ACTIVE'
),
(
    'SAFE002',
    'Safety Gloves',
    6,
    'Industrial protective gloves',
    'PAIR',
    120.00,
    200.00,
    250,
    100,
    700,
    'ACTIVE'
),
(
    'RAW001',
    'Steel Sheet',
    7,
    'Industrial grade steel sheet',
    'KG',
    85.00,
    120.00,
    1000,
    500,
    3000,
    'ACTIVE'
),
(
    'RAW002',
    'Aluminium Sheet',
    7,
    'Industrial grade aluminium sheet',
    'KG',
    210.00,
    290.00,
    500,
    250,
    1500,
    'ACTIVE'
),
(
    'CON001',
    'Industrial Cleaning Kit',
    8,
    'Industrial cleaning and maintenance kit',
    'KIT',
    650.00,
    950.00,
    75,
    30,
    200,
    'ACTIVE'
);


-- ============================================================
-- 4. SUPPLIER-PRODUCT RELATIONSHIPS
-- ============================================================

INSERT INTO supplier_products
(
    supplier_id,
    product_id,
    supplier_price,
    minimum_order_quantity,
    lead_time_days,
    supplier_product_code,
    is_primary_supplier
)
VALUES
(1, 1, 18000.00, 10, 7, 'TS-ICP-001', TRUE),
(1, 2, 4300.00, 20, 7, 'TS-LBP-002', TRUE),
(1, 3, 1100.00, 30, 8, 'TS-TEMP-003', TRUE),

(2, 4, 3000.00, 20, 10, 'PC-BRAKE-001', TRUE),
(2, 5, 420.00, 50, 9, 'PC-FILTER-002', TRUE),

(3, 6, 12000.00, 5, 12, 'MIS-PUMP-001', TRUE),
(3, 7, 21000.00, 5, 14, 'MIS-MOTOR-002', TRUE),

(4, 8, 32.00, 200, 6, 'RPS-BOX-001', TRUE),
(4, 9, 230.00, 50, 6, 'RPS-BUBBLE-002', TRUE),

(8, 10, 1750.00, 10, 8, 'OPS-PAPER-001', TRUE),

(6, 11, 330.00, 50, 5, 'SFI-HELMET-001', TRUE),
(6, 12, 110.00, 100, 5, 'SFI-GLOVES-002', TRUE),

(7, 13, 82.00, 500, 15, 'IRM-STEEL-001', TRUE),
(7, 14, 205.00, 250, 15, 'IRM-AL-002', TRUE),

(5, 15, 620.00, 25, 14, 'GAP-CLEAN-001', TRUE);


-- ============================================================
-- 5. WAREHOUSES
-- ============================================================

INSERT INTO warehouses
(
    warehouse_code,
    warehouse_name,
    address,
    city,
    state,
    country,
    capacity_units,
    manager_name,
    status
)
VALUES
(
    'WH001',
    'Delhi Central Warehouse',
    'Okhla Industrial Area',
    'New Delhi',
    'Delhi',
    'India',
    10000,
    'Rohit Sharma',
    'ACTIVE'
),
(
    'WH002',
    'Mumbai Distribution Center',
    'Bhiwandi Industrial Area',
    'Mumbai',
    'Maharashtra',
    'India',
    15000,
    'Priya Mehta',
    'ACTIVE'
),
(
    'WH003',
    'Bangalore Technology Warehouse',
    'Peenya Industrial Area',
    'Bangalore',
    'Karnataka',
    'India',
    8000,
    'Arjun Rao',
    'ACTIVE'
),
(
    'WH004',
    'Pune Manufacturing Warehouse',
    'Chakan Industrial Area',
    'Pune',
    'Maharashtra',
    'India',
    12000,
    'Nikhil Patil',
    'ACTIVE'
),
(
    'WH005',
    'Ahmedabad Regional Warehouse',
    'Vatva Industrial Area',
    'Ahmedabad',
    'Gujarat',
    'India',
    9000,
    'Mehul Shah',
    'ACTIVE'
);


-- ============================================================
-- 6. INVENTORY
-- ============================================================

INSERT INTO inventory
(
    product_id,
    warehouse_id,
    quantity_on_hand,
    quantity_reserved,
    reorder_level,
    safety_stock
)
VALUES
(1, 1, 45, 5, 20, 10),
(2, 1, 180, 20, 50, 20),
(3, 1, 60, 10, 75, 25),
(4, 1, 75, 15, 40, 20),
(5, 1, 250, 30, 100, 50),

(6, 2, 30, 5, 15, 5),
(7, 2, 18, 2, 10, 5),
(8, 2, 850, 100, 500, 200),
(9, 2, 140, 10, 100, 50),

(10, 3, 45, 5, 30, 10),
(11, 3, 180, 20, 100, 50),
(12, 3, 600, 50, 250, 100),

(13, 4, 2500, 300, 1000, 500),
(14, 4, 850, 100, 500, 250),
(15, 4, 120, 15, 75, 30),

(1, 5, 25, 3, 20, 10),
(2, 5, 95, 10, 50, 20),
(3, 5, 40, 5, 75, 25);


-- ============================================================
-- 7. CUSTOMERS
-- ============================================================

INSERT INTO customers
(
    customer_code,
    customer_name,
    email,
    phone,
    city,
    state,
    country
)
VALUES
(
    'CUS001',
    'Reliance Industrial Solutions',
    'procurement@relianceindustrial.in',
    '9811100001',
    'Mumbai',
    'Maharashtra',
    'India'
),
(
    'CUS002',
    'Tata Engineering Services',
    'orders@tataengineering.in',
    '9811100002',
    'Pune',
    'Maharashtra',
    'India'
),
(
    'CUS003',
    'Mahindra Manufacturing',
    'purchase@mahindramfg.in',
    '9811100003',
    'Pune',
    'Maharashtra',
    'India'
),
(
    'CUS004',
    'Bharat Electronics Solutions',
    'orders@bes.in',
    '9811100004',
    'Bangalore',
    'Karnataka',
    'India'
),
(
    'CUS005',
    'Hero Industrial Components',
    'procurement@heroindustrial.in',
    '9811100005',
    'Gurugram',
    'Haryana',
    'India'
);


-- ============================================================
-- 8. PURCHASE ORDERS
-- ============================================================

INSERT INTO purchase_orders
(
    po_number,
    supplier_id,
    warehouse_id,
    order_date,
    expected_delivery_date,
    actual_delivery_date,
    status,
    total_amount
)
VALUES
(
    'PO-2026-0001',
    1,
    1,
    '2026-07-01',
    '2026-07-08',
    '2026-07-08',
    'RECEIVED',
    90000.00
),
(
    'PO-2026-0002',
    2,
    1,
    '2026-07-05',
    '2026-07-15',
    '2026-07-17',
    'RECEIVED',
    84000.00
),
(
    'PO-2026-0003',
    3,
    2,
    '2026-07-10',
    '2026-07-22',
    NULL,
    'PLACED',
    105000.00
),
(
    'PO-2026-0004',
    4,
    2,
    '2026-07-12',
    '2026-07-18',
    '2026-07-18',
    'RECEIVED',
    48000.00
),
(
    'PO-2026-0005',
    6,
    3,
    '2026-07-15',
    '2026-07-20',
    NULL,
    'PLACED',
    55500.00
);


-- ============================================================
-- 9. PURCHASE ORDER ITEMS
-- ============================================================

INSERT INTO purchase_order_items
(
    purchase_order_id,
    product_id,
    quantity_ordered,
    quantity_received,
    unit_price
)
VALUES
(1, 1, 5, 5, 18000.00),

(2, 4, 20, 20, 3000.00),
(2, 5, 50, 50, 480.00),

(3, 6, 5, 0, 12000.00),
(3, 7, 5, 0, 21000.00),

(4, 8, 1000, 1000, 32.00),
(4, 9, 100, 100, 160.00),

(5, 11, 100, 0, 330.00),
(5, 12, 200, 0, 110.00);


-- ============================================================
-- 10. SALES ORDERS
-- ============================================================

INSERT INTO sales_orders
(
    order_number,
    customer_id,
    warehouse_id,
    order_date,
    expected_delivery_date,
    actual_delivery_date,
    status,
    total_amount
)
VALUES
(
    'SO-2026-0001',
    1,
    1,
    '2026-07-03',
    '2026-07-07',
    '2026-07-07',
    'DELIVERED',
    32500.00
),
(
    'SO-2026-0002',
    2,
    4,
    '2026-07-08',
    '2026-07-13',
    '2026-07-14',
    'DELIVERED',
    48000.00
),
(
    'SO-2026-0003',
    3,
    2,
    '2026-07-15',
    '2026-07-20',
    NULL,
    'SHIPPED',
    87500.00
),
(
    'SO-2026-0004',
    4,
    3,
    '2026-07-20',
    '2026-07-25',
    NULL,
    'PROCESSING',
    36000.00
),
(
    'SO-2026-0005',
    5,
    1,
    '2026-07-25',
    '2026-07-30',
    NULL,
    'CONFIRMED',
    24500.00
);


-- ============================================================
-- 11. SALES ORDER ITEMS
-- ============================================================

INSERT INTO sales_order_items
(
    order_id,
    product_id,
    quantity,
    unit_price
)
VALUES
(1, 2, 5, 6500.00),

(2, 4, 10, 4800.00),

(3, 6, 5, 17500.00),

(4, 10, 10, 2300.00),
(4, 11, 40, 550.00),

(5, 1, 1, 24500.00);


-- ============================================================
-- 12. SHIPMENTS
-- ============================================================

INSERT INTO shipments
(
    shipment_number,
    order_id,
    carrier_name,
    tracking_number,
    origin_warehouse_id,
    destination_city,
    destination_state,
    shipping_date,
    expected_delivery_date,
    actual_delivery_date,
    shipping_cost,
    status
)
VALUES
(
    'SHP-2026-0001',
    1,
    'BlueDart',
    'BD100001',
    1,
    'Mumbai',
    'Maharashtra',
    '2026-07-04',
    '2026-07-07',
    '2026-07-07',
    2500.00,
    'DELIVERED'
),
(
    'SHP-2026-0002',
    2,
    'Delhivery',
    'DL100002',
    4,
    'Pune',
    'Maharashtra',
    '2026-07-09',
    '2026-07-13',
    '2026-07-14',
    1800.00,
    'DELIVERED'
),
(
    'SHP-2026-0003',
    3,
    'DHL',
    'DHL100003',
    2,
    'Pune',
    'Maharashtra',
    '2026-07-16',
    '2026-07-20',
    NULL,
    4200.00,
    'IN_TRANSIT'
);


-- ============================================================
-- 13. INVENTORY TRANSACTIONS
-- ============================================================

INSERT INTO inventory_transactions
(
    product_id,
    warehouse_id,
    transaction_type,
    quantity,
    reference_type,
    reference_id,
    transaction_date,
    notes
)
VALUES
(1, 1, 'PURCHASE', 5, 'PURCHASE_ORDER', 1, '2026-07-08', 'Purchase received'),

(2, 1, 'SALE', 5, 'SALES_ORDER', 1, '2026-07-03', 'Customer order'),

(4, 1, 'PURCHASE', 20, 'PURCHASE_ORDER', 2, '2026-07-17', 'Purchase received'),

(4, 1, 'SALE', 10, 'SALES_ORDER', 2, '2026-07-08', 'Customer order'),

(8, 2, 'PURCHASE', 1000, 'PURCHASE_ORDER', 4, '2026-07-18', 'Packaging stock received'),

(6, 2, 'SALE', 5, 'SALES_ORDER', 3, '2026-07-15', 'Customer order'),

(11, 3, 'SALE', 40, 'SALES_ORDER', 4, '2026-07-20', 'Customer order');


-- ============================================================
-- 14. SUPPLIER PERFORMANCE
-- ============================================================

INSERT INTO supplier_performance
(
    supplier_id,
    purchase_order_id,
    delivery_date,
    promised_date,
    delivery_delay_days,
    ordered_quantity,
    received_quantity,
    quality_issue_count,
    performance_score
)
VALUES
(
    1,
    1,
    '2026-07-08',
    '2026-07-08',
    0,
    5,
    5,
    0,
    98.00
),
(
    2,
    2,
    '2026-07-17',
    '2026-07-15',
    2,
    70,
    70,
    1,
    91.00
),
(
    4,
    4,
    '2026-07-18',
    '2026-07-18',
    0,
    1100,
    1100,
    0,
    97.00
);


-- ============================================================
-- 15. DEMAND FORECASTS
-- ============================================================

INSERT INTO demand_forecasts
(
    product_id,
    warehouse_id,
    forecast_date,
    forecast_quantity,
    actual_quantity,
    model_name,
    confidence_score
)
VALUES
(1, 1, '2026-07-01', 8, 7, 'Moving Average', 91.50),
(1, 1, '2026-07-08', 9, 10, 'Moving Average', 92.00),
(1, 1, '2026-07-15', 11, 12, 'Moving Average', 93.00),
(1, 1, '2026-07-22', 12, 13, 'Moving Average', 94.00),

(2, 1, '2026-07-01', 30, 28, 'Moving Average', 90.00),
(2, 1, '2026-07-08', 32, 35, 'Moving Average', 91.00),
(2, 1, '2026-07-15', 34, 36, 'Moving Average', 92.00),
(2, 1, '2026-07-22', 36, 38, 'Moving Average', 92.50),

(4, 1, '2026-07-01', 20, 18, 'Moving Average', 89.00),
(4, 1, '2026-07-08', 22, 24, 'Moving Average', 90.00),
(4, 1, '2026-07-15', 25, 27, 'Moving Average', 91.00),
(4, 1, '2026-07-22', 27, 29, 'Moving Average', 92.00);


-- ============================================================
-- 16. REORDER RECOMMENDATIONS
-- ============================================================

INSERT INTO reorder_recommendations
(
    product_id,
    warehouse_id,
    current_stock,
    forecasted_demand,
    safety_stock,
    recommended_quantity,
    recommended_supplier_id,
    priority,
    reason,
    status
)
VALUES
(
    3,
    1,
    50,
    85,
    25,
    60,
    1,
    'HIGH',
    'Forecasted demand exceeds available stock and safety stock.',
    'PENDING'
),
(
    1,
    5,
    22,
    30,
    10,
    18,
    1,
    'MEDIUM',
    'Inventory approaching reorder threshold.',
    'PENDING'
),
(
    11,
    3,
    160,
    220,
    50,
    110,
    6,
    'HIGH',
    'Projected demand may cause inventory shortage.',
    'PENDING'
);


-- ============================================================
-- 17. USERS
-- ============================================================

INSERT INTO users
(
    username,
    email,
    password_hash,
    role,
    status
)
VALUES
(
    'admin',
    'admin@smartsupply.local',
    'CHANGE_THIS_HASH',
    'ADMIN',
    'ACTIVE'
),
(
    'supply_manager',
    'supply.manager@smartsupply.local',
    'CHANGE_THIS_HASH',
    'SUPPLY_MANAGER',
    'ACTIVE'
),
(
    'warehouse_manager',
    'warehouse.manager@smartsupply.local',
    'CHANGE_THIS_HASH',
    'WAREHOUSE_MANAGER',
    'ACTIVE'
),
(
    'analyst',
    'analyst@smartsupply.local',
    'CHANGE_THIS_HASH',
    'ANALYST',
    'ACTIVE'
);


-- ============================================================
-- SEED DATA COMPLETE
-- ============================================================