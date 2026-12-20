-- StyleHub database (MySQL 8+)
-- Run this file once from MySQL Workbench or: mysql -u root -p < sql/schema.sql

CREATE DATABASE IF NOT EXISTS stylehub
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE stylehub;

-- Drop in child-to-parent order so you can re-run this script while learning.
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS cart_items;
DROP TABLE IF EXISTS cart;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

-- Registered shoppers. password_hash is filled in the registration step (never store plain text).
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_users_email (email)
);

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    slug VARCHAR(80) NOT NULL,
    UNIQUE KEY uk_categories_name (name),
    UNIQUE KEY uk_categories_slug (slug)
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT NULL,
    price DECIMAL(10, 2) NOT NULL,
    image_url VARCHAR(255) NULL,
    stock INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES categories (id)
);

-- One cart row per user. Items live in cart_items.
CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_cart_user (user_id),
    CONSTRAINT fk_cart_user
        FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE cart_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    UNIQUE KEY uk_cart_product (cart_id, product_id),
    CONSTRAINT fk_cart_items_cart
        FOREIGN KEY (cart_id) REFERENCES cart (id) ON DELETE CASCADE,
    CONSTRAINT fk_cart_items_product
        FOREIGN KEY (product_id) REFERENCES products (id)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PLACED',
    shipping_address VARCHAR(500) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_user
        FOREIGN KEY (user_id) REFERENCES users (id)
);

-- price is a snapshot of the product price at purchase time.
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders (id),
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id) REFERENCES products (id)
);

CREATE TABLE payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    method VARCHAR(20) NOT NULL,
    status VARCHAR(20) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    paid_at TIMESTAMP NULL,
    UNIQUE KEY uk_payments_order (order_id),
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES orders (id)
);

-- Sample catalog only (no users, carts, or orders yet).
INSERT INTO categories (name, slug) VALUES
    ('Women', 'women'),
    ('Men', 'men'),
    ('Accessories', 'accessories');

INSERT INTO products (category_id, name, description, price, image_url, stock) VALUES
    (1, 'Linen Wrap Dress', 'A light wrap dress in oat linen for warm-weather days.', 89.00, 'assets/images/linen-wrap-dress.jpg', 18),
    (1, 'Silk Blouse', 'Ivory silk blouse with a concealed placket.', 64.50, 'assets/images/silk-blouse.jpg', 22),
    (1, 'Wide-Leg Trousers', 'High-rise trousers in charcoal wool blend.', 79.00, 'assets/images/wide-leg-trousers.jpg', 14),
    (2, 'Oxford Shirt', 'Classic white oxford with a regular fit.', 49.00, 'assets/images/oxford-shirt.jpg', 30),
    (2, 'Merino Crew Knit', 'Fine merino crewneck in forest green.', 95.00, 'assets/images/merino-crew.jpg', 12),
    (2, 'Tapered Chinos', 'Stone chinos with a tapered leg.', 58.00, 'assets/images/tapered-chinos.jpg', 20),
    (3, 'Leather Belt', 'Vegetable-tanned leather belt, brass buckle.', 35.00, 'assets/images/leather-belt.jpg', 40),
    (3, 'Canvas Tote', 'Heavy canvas tote with an interior pocket.', 28.00, 'assets/images/canvas-tote.jpg', 25);
