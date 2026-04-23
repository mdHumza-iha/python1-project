-- 1. Create the Database
CREATE DATABASE IF NOT EXISTS village_db;
USE village_db;

-- 2. Create Users Table (For Login and Signup)
-- We use VARCHAR(255) for password to allow space for hashed passwords (security best practice)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Create Doubts Table (Doubt Submission Application)
-- Stores all the details you requested for the villagers
CREATE TABLE IF NOT EXISTS doubts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    father_name VARCHAR(100) NOT NULL,
    complaint TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending', -- Useful for you as Head to track progress
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Create a specialized Database User for Flask (Optional but recommended for Security)
-- This is better than using 'root' for your Python application
-- UNCOMMENT the lines below if you want to create a dedicated app user:
-- CREATE USER 'village_admin'@'localhost' IDENTIFIED BY 'YourSecurePassword123';
-- GRANT ALL PRIVILEGES ON village_db.* TO 'village_admin'@'localhost';
-- FLUSH PRIVILEGES;