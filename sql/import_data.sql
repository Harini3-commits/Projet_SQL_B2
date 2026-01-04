COPY vehicule (id_vehicule, type, marque, modele, annee, energie,
               autonomie_km, immatriculation, statut, localisation)
FROM 'C:/Users/anais/Desktop/Projet_SQL_B2/sql/vehicules_cIara_2025.csv'
DELIMITER ','
CSV HEADER;
