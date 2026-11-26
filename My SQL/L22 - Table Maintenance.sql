-- ==========================================
-- SETUP: Database and Sample Table
-- ==========================================
CREATE DATABASE IF NOT EXISTS maintenance_demo_db;
USE maintenance_demo_db;

DROP TABLE IF EXISTS logs;

CREATE TABLE logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    log_message VARCHAR(255),
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample records
INSERT INTO logs (log_message) VALUES 
('System startup successful'),
('User login: Alice'),
('Data sync completed');


-- A. CHECK TABLE
-- Check if the table is corrupted or has structural issues
CHECK TABLE logs;

-- Extended check for deeper validation
CHECK TABLE logs EXTENDED;

-- B. ANALYZE TABLE
-- Recalculate key distributions and statistics
ANALYZE TABLE logs;

-- C. OPTIMIZE TABLE
-- Optimize the table and reclaim fragmented space
OPTIMIZE TABLE logs;