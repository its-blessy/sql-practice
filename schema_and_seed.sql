-- ============================================================================
-- File: schema_and_seed.sql
-- Description: Creates tables and inserts sample records for a project database
-- Dialect: Standard SQL (Compatible with MySQL, PostgreSQL, SQLite)
-- ============================================================================

-- 1. Create the Users table
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Create the Projects table with a Foreign Key
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    project_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 3. Insert sample data (Seed)
INSERT INTO users (user_id, username, email) VALUES
(1, 'dev_one', 'dev1@example.com'),
(2, 'coder_two', 'coder2@example.com');

INSERT INTO projects (project_id, user_id, project_name, status) VALUES
(101, 1, 'Inventory Tracker', 'Active'),
(102, 2, 'Weather Dashboard', 'Completed');

-- 4. Example verification query
SELECT 
    u.username, 
    p.project_name, 
    p.status
FROM users u
JOIN projects p ON u.user_id = p.user_id;
