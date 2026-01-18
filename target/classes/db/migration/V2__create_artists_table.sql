CREATE TABLE artists (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    artist_type VARCHAR(20) NOT NULL CHECK (artist_type IN ('SINGER', 'BAND')),
    country VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_artists_name ON artists(name);