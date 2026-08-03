-- ============================================================
-- SmartSupply
-- AI-Powered Supply Chain & Logistics Management System
-- Database Schema
-- MySQL 8.0+
-- ============================================================


-- ============================================================
-- 1. CREATE DATABASE
-- ============================================================

CREATE DATABASE IF NOT EXISTS smartsupply;

USE smartsupply;


-- ============================================================
-- 2. SUPPLIERS
-- ============================================================

CREATE TABLE suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,

    supplier_code VARCHAR(20) NOT NULL UNIQUE,
    supplier_name VARCHAR(150) NOT NULL,

    contact_person VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(30),

    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100) DEFAULT 'India',

    supplier_rating DECIMAL(3,2) DEFAULT 0.00,

    average_lead_time_days INT DEFAULT 0,

    payment_terms VARCHAR(100),

    status ENUM(
        'ACTIVE',
        'INACTIVE',
        'BLACKLISTED'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);


-- ============================================================
-- 3. PRODUCT CATEGORIES
-- ============================================================

CREATE TABLE product_categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,

    category_name VARCHAR(100) NOT NULL UNIQUE,

    description TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ============================================================
-- 4. PRODUCTS
-- ============================================================

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,

    sku VARCHAR(50) NOT NULL UNIQUE,

    product_name VARCHAR(150) NOT NULL,

    category_id INT,

    description TEXT,

    unit_of_measure VARCHAR(20) DEFAULT 'UNIT',

    unit_cost DECIMAL(12,2) NOT NULL DEFAULT 0.00,

    selling_price DECIMAL(12,2) DEFAULT 0.00,

    reorder_level INT DEFAULT 0,

    safety_stock INT DEFAULT 0,

    reorder_quantity INT DEFAULT 0,

    status ENUM(
        'ACTIVE',
        'INACTIVE',
        'DISCONTINUED'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id)
        REFERENCES product_categories(category_id)
        ON DELETE SET NULL
);


-- ============================================================
-- 5. SUPPLIER-PRODUCT RELATIONSHIP
-- ============================================================

CREATE TABLE supplier_products (
    supplier_product_id INT AUTO_INCREMENT PRIMARY KEY,

    supplier_id INT NOT NULL,

    product_id INT NOT NULL,

    supplier_price DECIMAL(12,2) NOT NULL,

    minimum_order_quantity INT DEFAULT 1,

    lead_time_days INT DEFAULT 0,

    supplier_product_code VARCHAR(100),

    is_primary_supplier BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_sp_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_sp_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE CASCADE,

    UNIQUE(supplier_id, product_id)
);


-- ============================================================
-- 6. WAREHOUSES
-- ============================================================

CREATE TABLE warehouses (
    warehouse_id INT AUTO_INCREMENT PRIMARY KEY,

    warehouse_code VARCHAR(20) NOT NULL UNIQUE,

    warehouse_name VARCHAR(150) NOT NULL,

    address VARCHAR(255),

    city VARCHAR(100),

    state VARCHAR(100),

    country VARCHAR(100) DEFAULT 'India',

    capacity_units INT DEFAULT 0,

    manager_name VARCHAR(100),

    status ENUM(
        'ACTIVE',
        'INACTIVE'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ============================================================
-- 7. INVENTORY
-- ============================================================

CREATE TABLE inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,

    product_id INT NOT NULL,

    warehouse_id INT NOT NULL,

    quantity_on_hand INT NOT NULL DEFAULT 0,

    quantity_reserved INT NOT NULL DEFAULT 0,

    quantity_available INT
        GENERATED ALWAYS AS
        (quantity_on_hand - quantity_reserved)
        STORED,

    reorder_level INT DEFAULT 0,

    safety_stock INT DEFAULT 0,

    last_stock_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_inventory_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_inventory_warehouse
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses(warehouse_id)
        ON DELETE CASCADE,

    UNIQUE(product_id, warehouse_id)
);


-- ============================================================
-- 8. INVENTORY TRANSACTIONS
-- ============================================================

CREATE TABLE inventory_transactions (
    transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    product_id INT NOT NULL,

    warehouse_id INT NOT NULL,

    transaction_type ENUM(
        'PURCHASE',
        'SALE',
        'RETURN',
        'TRANSFER_IN',
        'TRANSFER_OUT',
        'ADJUSTMENT',
        'DAMAGE'
    ) NOT NULL,

    quantity INT NOT NULL,

    reference_type VARCHAR(50),

    reference_id INT,

    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    notes TEXT,

    CONSTRAINT fk_transaction_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    CONSTRAINT fk_transaction_warehouse
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses(warehouse_id)
);


-- ============================================================
-- 9. PURCHASE ORDERS
-- ============================================================

CREATE TABLE purchase_orders (
    purchase_order_id INT AUTO_INCREMENT PRIMARY KEY,

    po_number VARCHAR(30) NOT NULL UNIQUE,

    supplier_id INT NOT NULL,

    warehouse_id INT NOT NULL,

    order_date DATE NOT NULL,

    expected_delivery_date DATE,

    actual_delivery_date DATE,

    status ENUM(
        'DRAFT',
        'PLACED',
        'PARTIALLY_RECEIVED',
        'RECEIVED',
        'CANCELLED'
    ) DEFAULT 'DRAFT',

    total_amount DECIMAL(14,2) DEFAULT 0.00,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_po_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id),

    CONSTRAINT fk_po_warehouse
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses(warehouse_id)
);


-- ============================================================
-- 10. PURCHASE ORDER ITEMS
-- ============================================================

CREATE TABLE purchase_order_items (
    po_item_id INT AUTO_INCREMENT PRIMARY KEY,

    purchase_order_id INT NOT NULL,

    product_id INT NOT NULL,

    quantity_ordered INT NOT NULL,

    quantity_received INT DEFAULT 0,

    unit_price DECIMAL(12,2) NOT NULL,

    total_price DECIMAL(14,2)
        GENERATED ALWAYS AS
        (quantity_ordered * unit_price)
        STORED,

    CONSTRAINT fk_poi_order
        FOREIGN KEY (purchase_order_id)
        REFERENCES purchase_orders(purchase_order_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_poi_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);


-- ============================================================
-- 11. CUSTOMERS
-- ============================================================

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,

    customer_code VARCHAR(30) NOT NULL UNIQUE,

    customer_name VARCHAR(150) NOT NULL,

    email VARCHAR(150),

    phone VARCHAR(30),

    city VARCHAR(100),

    state VARCHAR(100),

    country VARCHAR(100) DEFAULT 'India',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ============================================================
-- 12. SALES ORDERS
-- ============================================================

CREATE TABLE sales_orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,

    order_number VARCHAR(30) NOT NULL UNIQUE,

    customer_id INT,

    warehouse_id INT NOT NULL,

    order_date DATE NOT NULL,

    expected_delivery_date DATE,

    actual_delivery_date DATE,

    status ENUM(
        'PENDING',
        'CONFIRMED',
        'PROCESSING',
        'SHIPPED',
        'DELIVERED',
        'CANCELLED'
    ) DEFAULT 'PENDING',

    total_amount DECIMAL(14,2) DEFAULT 0.00,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_order_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE SET NULL,

    CONSTRAINT fk_order_warehouse
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses(warehouse_id)
);


-- ============================================================
-- 13. SALES ORDER ITEMS
-- ============================================================

CREATE TABLE sales_order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT NOT NULL,

    product_id INT NOT NULL,

    quantity INT NOT NULL,

    unit_price DECIMAL(12,2) NOT NULL,

    total_price DECIMAL(14,2)
        GENERATED ALWAYS AS
        (quantity * unit_price)
        STORED,

    CONSTRAINT fk_soi_order
        FOREIGN KEY (order_id)
        REFERENCES sales_orders(order_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_soi_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);


-- ============================================================
-- 14. SHIPMENTS
-- ============================================================

CREATE TABLE shipments (
    shipment_id INT AUTO_INCREMENT PRIMARY KEY,

    shipment_number VARCHAR(30) NOT NULL UNIQUE,

    order_id INT NOT NULL,

    carrier_name VARCHAR(100),

    tracking_number VARCHAR(100),

    origin_warehouse_id INT NOT NULL,

    destination_city VARCHAR(100),

    destination_state VARCHAR(100),

    shipping_date DATE,

    expected_delivery_date DATE,

    actual_delivery_date DATE,

    shipping_cost DECIMAL(12,2) DEFAULT 0.00,

    status ENUM(
        'READY',
        'IN_TRANSIT',
        'OUT_FOR_DELIVERY',
        'DELIVERED',
        'DELAYED',
        'CANCELLED'
    ) DEFAULT 'READY',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_shipment_order
        FOREIGN KEY (order_id)
        REFERENCES sales_orders(order_id),

    CONSTRAINT fk_shipment_warehouse
        FOREIGN KEY (origin_warehouse_id)
        REFERENCES warehouses(warehouse_id)
);


-- ============================================================
-- 15. DEMAND FORECASTS
-- ============================================================

CREATE TABLE demand_forecasts (
    forecast_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    product_id INT NOT NULL,

    warehouse_id INT NOT NULL,

    forecast_date DATE NOT NULL,

    forecast_quantity DECIMAL(12,2) NOT NULL,

    actual_quantity DECIMAL(12,2),

    model_name VARCHAR(100),

    confidence_score DECIMAL(5,2),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_forecast_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    CONSTRAINT fk_forecast_warehouse
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses(warehouse_id)
);


-- ============================================================
-- 16. REORDER RECOMMENDATIONS
-- ============================================================

CREATE TABLE reorder_recommendations (
    recommendation_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    product_id INT NOT NULL,

    warehouse_id INT NOT NULL,

    current_stock INT NOT NULL,

    forecasted_demand INT NOT NULL,

    safety_stock INT NOT NULL,

    recommended_quantity INT NOT NULL,

    recommended_supplier_id INT,

    priority ENUM(
        'LOW',
        'MEDIUM',
        'HIGH',
        'CRITICAL'
    ) DEFAULT 'MEDIUM',

    reason TEXT,

    status ENUM(
        'PENDING',
        'APPROVED',
        'REJECTED',
        'ORDER_CREATED'
    ) DEFAULT 'PENDING',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_recommendation_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    CONSTRAINT fk_recommendation_warehouse
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses(warehouse_id),

    CONSTRAINT fk_recommendation_supplier
        FOREIGN KEY (recommended_supplier_id)
        REFERENCES suppliers(supplier_id)
);


-- ============================================================
-- 17. SUPPLIER PERFORMANCE
-- ============================================================

CREATE TABLE supplier_performance (
    performance_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    supplier_id INT NOT NULL,

    purchase_order_id INT,

    delivery_date DATE,

    promised_date DATE,

    delivery_delay_days INT DEFAULT 0,

    ordered_quantity INT DEFAULT 0,

    received_quantity INT DEFAULT 0,

    quality_issue_count INT DEFAULT 0,

    performance_score DECIMAL(5,2),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_performance_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id),

    CONSTRAINT fk_performance_po
        FOREIGN KEY (purchase_order_id)
        REFERENCES purchase_orders(purchase_order_id)
        ON DELETE SET NULL
);


-- ============================================================
-- 18. USERS
-- ============================================================

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,

    username VARCHAR(100) NOT NULL UNIQUE,

    email VARCHAR(150) NOT NULL UNIQUE,

    password_hash VARCHAR(255) NOT NULL,

    role ENUM(
        'ADMIN',
        'SUPPLY_MANAGER',
        'WAREHOUSE_MANAGER',
        'PROCUREMENT_MANAGER',
        'ANALYST'
    ) DEFAULT 'ANALYST',

    status ENUM(
        'ACTIVE',
        'INACTIVE'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ============================================================
-- 19. INDEXES
-- ============================================================

CREATE INDEX idx_inventory_product
ON inventory(product_id);

CREATE INDEX idx_inventory_warehouse
ON inventory(warehouse_id);

CREATE INDEX idx_inventory_transactions_date
ON inventory_transactions(transaction_date);

CREATE INDEX idx_purchase_orders_supplier
ON purchase_orders(supplier_id);

CREATE INDEX idx_purchase_orders_status
ON purchase_orders(status);

CREATE INDEX idx_sales_orders_date
ON sales_orders(order_date);

CREATE INDEX idx_sales_orders_status
ON sales_orders(status);

CREATE INDEX idx_shipments_status
ON shipments(status);

CREATE INDEX idx_forecasts_date
ON demand_forecasts(forecast_date);

CREATE INDEX idx_reorder_priority
ON reorder_recommendations(priority);


-- ============================================================
-- SCHEMA COMPLETE
-- ============================================================