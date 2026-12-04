-- =====================================================================
--  One-time database setup for the Library Management System
--  Run this as the MySQL root user:
--
--    mysql -u root -p < db_setup.sql
--
--  XAMPP users:  C:\xampp\mysql\bin\mysql.exe -u root < db_setup.sql
--  (or paste this file into phpMyAdmin → SQL tab and press Go)
-- =====================================================================

CREATE DATABASE IF NOT EXISTS library_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Create the application user for every host variant MySQL may report.
CREATE USER IF NOT EXISTS 'library_user'@'localhost' IDENTIFIED BY 'library_pass';
CREATE USER IF NOT EXISTS 'library_user'@'127.0.0.1' IDENTIFIED BY 'library_pass';
CREATE USER IF NOT EXISTS 'library_user'@'%'         IDENTIFIED BY 'library_pass';

GRANT ALL PRIVILEGES ON library_db.* TO 'library_user'@'localhost';
GRANT ALL PRIVILEGES ON library_db.* TO 'library_user'@'127.0.0.1';
GRANT ALL PRIVILEGES ON library_db.* TO 'library_user'@'%';

FLUSH PRIVILEGES;

-- Verify with:
--   SELECT user, host FROM mysql.user WHERE user = 'library_user';
