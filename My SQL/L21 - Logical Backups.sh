# 1. Backup a single database
mysqldump -u root -p my_database > my_database_backup.sql

# 2. Backup multiple specific databases
mysqldump -u root -p --databases db_one db_two > multiple_dbs_backup.sql

# 3. Backup ALL databases on the MySQL server
mysqldump -u root -p --all-databases > all_databases_backup.sql

# 4. Backup only the table structure (Schema only, no data)
mysqldump -u root -p --no-data my_database > schema_only_backup.sql

# 5. Backup only the data (No schema creation statements)
mysqldump -u root -p --no-create-info my_database > data_only_backup.sql

# this is Bash command.
# ==========================================
# 2. Restoring Databases from Backup Files
# ==========================================

# Step A: Create the target database (if it doesn't already exist)
# CREATE DATABASE IF NOT EXISTS my_database;

# Step B: Restore from the terminal
# 1. Restore a database using standard input redirection
mysql -u root -p my_database < my_database_backup.sql

# 2. Restore an all-databases backup (no specific database name needed)
mysql -u root -p < all_databases_backup.sql

# Alternative: Restore from inside the MySQL shell using SOURCE
USE my_database;
SOURCE /path/to/my_database_backup.sql;