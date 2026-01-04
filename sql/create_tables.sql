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

-- Table STATION
CREATE TABLE station (
  id_station SERIAL PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  adresse TEXT NOT NULL,
  latitude NUMERIC(9,6),
  longitude NUMERIC(9,6),
  capacite INT
);

-- Table BORNE
CREATE TABLE borne (
  id_borne SERIAL PRIMARY KEY,
  id_station INT NOT NULL,
  statut VARCHAR(20) NOT NULL,
  CONSTRAINT fk_borne_station
    FOREIGN KEY (id_station) REFERENCES station(id_station)
);

