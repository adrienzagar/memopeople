-- Script d'initialisation minimal
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Table de test pour vérifier la connexion
CREATE TABLE IF NOT EXISTS health_check (
    id SERIAL PRIMARY KEY,
    status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO health_check (status) VALUES ('database_ready');
