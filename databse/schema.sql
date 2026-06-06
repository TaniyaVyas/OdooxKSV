CREATE DATABASE vendor_bridge;
USE vendor_bridge;
-- 1. Vendors (Suppliers integrated into the bridge)
CREATE TABLE vendors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    status ENUM('pending', 'active', 'suspended') NOT NULL DEFAULT 'pending',
    rating DECIMAL(3, 2) DEFAULT 5.00 CHECK (rating >= 0.00 AND rating <= 5.00),
    payment_terms VARCHAR(100) DEFAULT 'NET30',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 2. Users (Accounts associated with Buyers, Vendors, or Admins)
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vendor_id INT NULL, -- Null for Buyers and Admins
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    role ENUM('admin', 'buyer', 'vendor') NOT NULL DEFAULT 'buyer',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (vendor_id) REFERENCES vendors(id) ON DELETE SET NULL
);

-- 3. Categories (Hierarchical product category tree)
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_id INT NULL, -- Self-referential hierarchy
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (parent_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- 4. Products (Canonical unified product catalog)
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    brand VARCHAR(100) NOT NULL,
    image_url VARCHAR(500),
    gtin VARCHAR(14) UNIQUE, -- Global Trade Item Number (UPC, EAN)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT
);

-- 5. Vendor Products (Bridge table mapping Vendors to Products)
CREATE TABLE vendor_products (
    vendor_id INT NOT NULL,
    product_id INT NOT NULL,
    vendor_sku VARCHAR(100) NOT NULL,
    price DECIMAL(12, 2) NOT NULL CHECK (price >= 0.00),
    compare_at_price DECIMAL(12, 2) NULL CHECK (compare_at_price >= 0.00),
    inventory_qty INT NOT NULL DEFAULT 0 CHECK (inventory_qty >= 0),
    lead_time_days INT NOT NULL DEFAULT 1 CHECK (lead_time_days >= 0),
    attributes JSON NULL, -- MySQL JSON support for dynamic specifications
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (vendor_id, product_id),
    FOREIGN KEY (vendor_id) REFERENCES vendors(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE KEY uq_vendor_sku (vendor_id, vendor_sku)
);

-- ============================================================================
-- TRANSACTIONS TABLES
-- ============================================================================

-- 6. Orders (Parent Order placed by a Buyer User)
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    buyer_id INT NOT NULL,
    total_amount DECIMAL(12, 2) NOT NULL CHECK (total_amount >= 0.00),
    status ENUM('pending', 'processing', 'completed', 'cancelled') NOT NULL DEFAULT 'pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (buyer_id) REFERENCES users(id) ON DELETE RESTRICT
);

-- 7. Order Items (Lines of the order, split at the vendor level for shipping routing)
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    vendor_id INT NOT NULL,
    vendor_sku VARCHAR(100) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    total_price DECIMAL(12, 2) NOT NULL CHECK (total_price >= 0.00),
    status ENUM(
    'pending', 
    'processing', 
    'shipped', 
    'delivered', 
    'cancelled'
    ) NOT NULL DEFAULT 'pending',
    tracking_number VARCHAR(100) NULL,
    carrier VARCHAR(100) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT,
    FOREIGN KEY (vendor_id) REFERENCES vendors(id) ON DELETE RESTRICT,
    CONSTRAINT chk_total_price CHECK (total_price = (quantity * unit_price))
);

-- ============================================================================
-- 8. REQUIREMENTS
-- Buyers post product requirements and vendors can submit quotations.
-- ============================================================================

CREATE TABLE requirements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    buyer_id INT NOT NULL,

    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,

    quantity INT NOT NULL,
    budget DECIMAL(12,2),

    status ENUM(
        'open',
        'quoted',
        'closed',
        'cancelled'
    ) DEFAULT 'open',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (buyer_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- ============================================================================
-- 9. QUOTATIONS
-- Vendors submit quotations against buyer requirements.
-- ============================================================================

CREATE TABLE quotations (
    id INT AUTO_INCREMENT PRIMARY KEY,

    requirement_id INT NOT NULL,
    vendor_id INT NOT NULL,

    quoted_amount DECIMAL(12,2) NOT NULL,

    delivery_days INT DEFAULT 1,

    message TEXT,

    status ENUM(
        'pending',
        'accepted',
        'rejected'
    ) DEFAULT 'pending',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (requirement_id)
    REFERENCES requirements(id)
    ON DELETE CASCADE,

    FOREIGN KEY (vendor_id)
    REFERENCES vendors(id)
    ON DELETE CASCADE
);

-- ============================================================================
-- 10. REVIEWS
-- Buyers can review products and vendors.
-- ============================================================================

CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,

    buyer_id INT NOT NULL,
    product_id INT NOT NULL,
    vendor_id INT NOT NULL,

    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),

    comment TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (buyer_id)
    REFERENCES users(id)
    ON DELETE CASCADE,

    FOREIGN KEY (product_id)
    REFERENCES products(id)
    ON DELETE CASCADE,

    FOREIGN KEY (vendor_id)
    REFERENCES vendors(id)
    ON DELETE CASCADE
);

-- ============================================================================
-- 11. NOTIFICATIONS
-- System notifications for buyers and vendors.
-- ============================================================================

CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,

    is_read BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- ============================================================================
-- 12. RECOMMENDATIONS
-- Stores recommended products for buyers.
-- ============================================================================

CREATE TABLE recommendations (
    id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,
    product_id INT NOT NULL,

    recommendation_score DECIMAL(5,2) DEFAULT 0.00,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE,

    FOREIGN KEY (product_id)
    REFERENCES products(id)
    ON DELETE CASCADE
);

-- ============================================================================
-- 13. VENDOR PERFORMANCE VIEW
-- Shows vendor order performance and catalog size.
-- ============================================================================

CREATE VIEW vendor_performance AS
SELECT
    v.id,
    v.name,

    COUNT(DISTINCT oi.id) AS total_orders,

    AVG(vp.price) AS avg_product_price,

    COUNT(DISTINCT vp.product_id) AS total_products

FROM vendors v

LEFT JOIN vendor_products vp
ON v.id = vp.vendor_id

LEFT JOIN order_items oi
ON v.id = oi.vendor_id

GROUP BY v.id, v.name;

-- ============================================================================
-- INDEXES FOR MAXIMUM EFFICIENCY
-- ============================================================================

-- MySQL automatically indexes foreign keys, but we define explicit indexes for joins
CREATE INDEX idx_vendor_products_product ON vendor_products(product_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_orders_buyer ON orders(buyer_id);
CREATE INDEX idx_order_items_vendor ON order_items(vendor_id);
CREATE INDEX idx_requirements_buyer ON requirements(buyer_id);
CREATE INDEX idx_quotations_requirement ON quotations(requirement_id);
CREATE INDEX idx_quotations_vendor ON quotations(vendor_id);
CREATE INDEX idx_reviews_product ON reviews(product_id);
CREATE INDEX idx_notifications_user ON notifications(user_id);
CREATE INDEX idx_recommendations_user ON recommendations(user_id);
 


-- Note: MySQL 8.0 supports multi-valued indexes on JSON arrays if needed, but 
-- standard JSON extraction syntax is highly performant for direct key matches.
