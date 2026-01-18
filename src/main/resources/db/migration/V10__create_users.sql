CREATE TABLE IF NOT EXISTS users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS user_roles (
    user_id BIGINT REFERENCES users(id),
    role VARCHAR(50) NOT NULL
);

-- Admin user (senha: admin codificada BCrypt)
INSERT INTO users (username, password, email) VALUES 
('admin', '$2a$10$8r4zXjKz4Kz4Kz4Kz4Kz4u8r4zXjKz4Kz4Kz4Kz4Kz4Kz4Kz4Kz4K', 'admin@musicapi.com')
ON CONFLICT DO NOTHING;

INSERT INTO user_roles (user_id, role) VALUES (1, 'ADMIN'), (1, 'USER')
ON CONFLICT DO NOTHING;