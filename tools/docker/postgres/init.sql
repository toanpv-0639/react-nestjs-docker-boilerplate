-- Initialize database with basic settings
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Create initial tables (will be replaced by TypeORM migrations)
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert seed data
INSERT INTO users (email, password, name) VALUES
('admin@morpheus.com', crypt('admin123', gen_salt('bf')), 'Admin User'),
('user@morpheus.com', crypt('user123', gen_salt('bf')), 'Regular User')
ON CONFLICT (email) DO NOTHING;