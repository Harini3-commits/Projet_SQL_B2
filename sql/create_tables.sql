-- Projet SQL B2 - cIAra Mobility
-- Script de création des tables PostgreSQL

-- Table VEHICULE (véhicules électriques)
CREATE TABLE vehicule (
  id_vehicule INT PRIMARY KEY,
  marque VARCHAR(50) NOT NULL,
  modele VARCHAR(50) NOT NULL,
  annee INT NOT NULL,
  energie VARCHAR(20) NOT NULL,
  autonomie_km INT,
  immatriculation VARCHAR(20) UNIQUE NOT NULL,
  etat VARCHAR(30) NOT NULL
    CHECK (etat IN ('Disponible', 'En maintenance', 'Hors service', 'En service')),
  localisation VARCHAR(100) NOT NULL
);

