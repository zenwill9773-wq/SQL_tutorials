-- ==========================================
-- 1. CREATE A NEW DATABASE AND USER
-- ==========================================
-- First, let's create a database to manage access for
CREATE DATABASE IF NOT EXISTS secure_db;

-- Create a new user account named 'app_user' connecting from 'localhost'
CREATE USER IF NOT EXISTS 'app_user'@'localhost' IDENTIFIED BY 'SecurePass123!';


-- ==========================================
-- 2. GRANT STATEMENT (Giving Permissions)
-- ==========================================
-- Grant specific read and write permissions (SELECT, INSERT, UPDATE) 
-- on all tables inside the 'secure_db' database to 'app_user'.

GRANT SELECT, INSERT, UPDATE 
ON secure_db.* 
TO 'app_user'@'localhost';

-- Apply the privilege changes immediately (good practice after grant/revoke)
FLUSH PRIVILEGES;


-- ==========================================
-- 3. CHECK PRIVILEGES (`SHOW GRANTS`)
-- ==========================================
-- Verify what privileges have been assigned to the user.

SHOW GRANTS FOR 'app_user'@'localhost';


-- ==========================================
-- 4. GRANT ALL PRIVILEGES (Administrative Access)
-- ==========================================
-- You can also grant full administrative control over a specific database.

GRANT ALL PRIVILEGES 
ON secure_db.* 
TO 'app_user'@'localhost';

FLUSH PRIVILEGES;

-- Verify updated grants
SHOW GRANTS FOR 'app_user'@'localhost';


-- ==========================================
-- 5. REVOKE STATEMENT (Removing Permissions)
-- ==========================================
-- Remove specific permissions (e.g., remove UPDATE and INSERT, leaving only SELECT).

REVOKE INSERT, UPDATE 
ON secure_db.* 
FROM 'app_user'@'localhost';

FLUSH PRIVILEGES;

-- Verify the reduced permissions
SHOW GRANTS FOR 'app_user'@'localhost';


-- ==========================================
-- 6. REVOKE ALL & CLEANUP
-- ==========================================
-- Remove all privileges before dropping the user account.

REVOKE ALL PRIVILEGES, GRANT OPTION 
FROM 'app_user'@'localhost';

-- Permanently delete the user account from the server
DROP USER IF EXISTS 'app_user'@'localhost';