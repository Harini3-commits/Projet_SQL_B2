-- 1.1 Liste des véhicules disponibles réservés avec leur client
SELECT v.id_vehicule,
       v.marque,
       v.modele,
       v.type,
       v.statut,
       c.id_client,
       c.nom AS nom_client,
       c.prenom AS prenom_client
FROM vehicule v
JOIN reservation r ON r.id_vehicule = v.id_vehicule
JOIN client c      ON c.id_client = r.id_client
WHERE v.statut = 'Disponible';

-- 2.1 Nombre total de véhicules
SELECT COUNT(*) AS nb_vehicules
FROM vehicule;

-- 2.2 Durée moyenne des locations terminées (en heures)
SELECT ROUND(
         AVG(EXTRACT(EPOCH FROM (date_fin - date_debut)) / 3600),
         2
       ) AS duree_moyenne_heures
FROM location
WHERE date_fin IS NOT NULL;

-- 3.1 Clients ayant dépensé plus de 200€ au total
SELECT c.id_client,
       c.nom,
       c.prenom
FROM client c
WHERE c.id_client IN (
    SELECT p.id_client
    FROM paiement p
    GROUP BY p.id_client
    HAVING SUM(p.cout_paiement) > 200
);

-- 3.2 Véhicules qui n'ont jamais été réservés
SELECT v.id_vehicule,
       v.marque,
       v.modele,
       v.type
FROM vehicule v
WHERE v.id_vehicule NOT IN (
    SELECT r.id_vehicule
    FROM reservation r
);
