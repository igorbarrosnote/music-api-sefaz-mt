CREATE TABLE IF NOT EXISTS regionais (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO regionais (name, description) VALUES 
('Centro-Oeste', 'Mato Grosso e entorno'),
('Sudeste', 'São Paulo, RJ, MG, ES')
ON CONFLICT DO NOTHING;