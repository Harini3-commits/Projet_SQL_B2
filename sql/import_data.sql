COPY vehicule (id_vehicule, marque, modele, annee, energie,
               autonomie_km, immatriculation, etat, localisation)
FROM 'C:\\Users\\harin\\Desktop\\Projet_SQL_B2\\sql\\vehicules_cIara_2025.csv'
DELIMITER ','
CSV HEADER;
