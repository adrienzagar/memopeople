-- Script d'initialisation minimal pour MemoPeople
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Table de health check
CREATE TABLE IF NOT EXISTS health_check (
    id SERIAL PRIMARY KEY,
    status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO health_check (status) VALUES ('database_initialized');

-- Index pour les performances
CREATE INDEX IF NOT EXISTS idx_health_check_created_at ON health_check(created_at);
