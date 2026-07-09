-- Supply Chain Management schema
-- Run this once: mysql -u root -p < schema.sql

CREATE DATABASE IF NOT EXISTS grocery;
USE grocery;

-- ===== USERS (one table per role, same shape as the original script) =====
CREATE TABLE IF NOT EXISTS factory_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS wholesaler_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS vendor_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS customer_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS billing_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- ===== FACTORY =====
CREATE TABLE IF NOT EXISTS factory_inventory (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    quantity INT NOT NULL DEFAULT 0,
    production_date DATE
);

CREATE TABLE IF NOT EXISTS price_list (
    item_name VARCHAR(150) PRIMARY KEY,
    price_per_unit DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS factory_to_wholesaler (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(150) NOT NULL,
    quantity INT NOT NULL,
    wholesaler_name VARCHAR(100) NOT NULL,
    transfer_date DATE
);

CREATE TABLE IF NOT EXISTS wholesaler_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    wholesaler_name VARCHAR(100) NOT NULL,
    factory_name VARCHAR(100) NOT NULL,
    item_name VARCHAR(150) NOT NULL,
    quantity INT NOT NULL,
    request_date DATE
);

-- ===== WHOLESALER =====
CREATE TABLE IF NOT EXISTS wholesaler_inventory (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(150) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    category VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS wholesaler_to_vendor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(150) NOT NULL,
    quantity INT NOT NULL,
    vendor_name VARCHAR(100) NOT NULL,
    transfer_date DATE
);

-- ===== VENDOR =====
-- NOTE: the original script's vendor_inventory was never actually scoped
-- to a vendor (every vendor shared one global row per item, even though
-- view_vendor_inventory queried WHERE vendor_name=...). This schema fixes
-- that so each vendor has their own inventory, as the UI implies.
CREATE TABLE IF NOT EXISTS vendor_inventory (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vendor_name VARCHAR(100) NOT NULL,
    item_name VARCHAR(150) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    category VARCHAR(100),
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uniq_vendor_item (vendor_name, item_name)
);

CREATE TABLE IF NOT EXISTS sales_records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vendor_name VARCHAR(100) NOT NULL,
    item_name VARCHAR(150) NOT NULL,
    quantity_sold INT NOT NULL,
    username VARCHAR(100) NOT NULL,
    sale_date DATE
);

-- ===== CUSTOMER =====
CREATE TABLE IF NOT EXISTS customer_cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    item_name VARCHAR(150) NOT NULL,
    quantity INT NOT NULL
);

-- ===== BILLING =====
CREATE TABLE IF NOT EXISTS billing_info (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    bill_date DATE
);
