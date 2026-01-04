CREATE TABLE vehicule (
  id_vehicule INT PRIMARY KEY,
  type VARCHAR(50) NOT NULL,
  marque VARCHAR(20) NOT NULL,
  modele VARCHAR(50) NOT NULL,
  annee INT NOT NULL,
  energie VARCHAR(20) NOT NULL,
  autonomie_km INT,
  immatriculation VARCHAR(20),
  statut VARCHAR(30) NOT NULL
    CHECK (statut IN ('Disponible', 'En location', 'En maintenance', 'Hors service')),
  localisation VARCHAR(100) NOT NULL
);

CREATE TABLE station (
  id_station SERIAL PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  adresse TEXT NOT NULL,
  latitude NUMERIC(9,6),
  longitude NUMERIC(9,6),
  capacite INT
);

CREATE TABLE borne (
  id_borne   SERIAL PRIMARY KEY,
  id_station INT NOT NULL,
  id_statut  VARCHAR(20) NOT NULL,
  CONSTRAINT fk_borne_station
    FOREIGN KEY (id_station) REFERENCES station(id_station)
);

CREATE TABLE client (
    id_client  SERIAL PRIMARY KEY,
    nom        VARCHAR(100) NOT NULL,
    prenom     VARCHAR(100) NOT NULL,
    email      VARCHAR(255) NOT NULL,
    telephone  VARCHAR(20),
    adresse    VARCHAR(255)
);

CREATE TABLE technicien (
  id_technicien INT PRIMARY KEY,
  nom           VARCHAR(100) NOT NULL,
  specialite    VARCHAR(100)
);

CREATE TABLE location (
  id_location INT PRIMARY KEY,
  id_vehicule INT NOT NULL,
  date_debut  TIMESTAMP NOT NULL,
  date_fin    TIMESTAMP,
  statut      VARCHAR(30) NOT NULL,
  CONSTRAINT fk_location_vehicule
    FOREIGN KEY (id_vehicule) REFERENCES vehicule(id_vehicule)
);

CREATE TABLE reservation (
  id_reservation INT PRIMARY KEY,
  id_client      INT NOT NULL,
  id_vehicule    INT NOT NULL,
  heure_reservation TIMESTAMP NOT NULL,
  CONSTRAINT fk_reservation_client
    FOREIGN KEY (id_client) REFERENCES client(id_client),
  CONSTRAINT fk_reservation_vehicule
    FOREIGN KEY (id_vehicule) REFERENCES vehicule(id_vehicule)
);

CREATE TABLE paiement (
  id_paiement   INT PRIMARY KEY,
  id_client     INT NOT NULL,
  id_vehicule   INT NOT NULL,
  date_debut    TIMESTAMP NOT NULL,
  cout_paiement NUMERIC(10,2) NOT NULL,
  CONSTRAINT fk_paiement_client
    FOREIGN KEY (id_client) REFERENCES client(id_client),
  CONSTRAINT fk_paiement_vehicule
    FOREIGN KEY (id_vehicule) REFERENCES vehicule(id_vehicule)
);

CREATE TABLE maintenance (
  id_maintenance   INT PRIMARY KEY,
  id_vehicule      INT NOT NULL,
  date_intervention TIMESTAMP NOT NULL,
  description      TEXT,
  CONSTRAINT fk_maintenance_vehicule
    FOREIGN KEY (id_vehicule) REFERENCES vehicule(id_vehicule)
);

