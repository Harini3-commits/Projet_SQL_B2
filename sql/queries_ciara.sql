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

-- 4.1 Nombre d'interventions de maintenance par véhicule
SELECT v.id_vehicule,
       v.marque,
       v.modele,
       COUNT(m.id_maintenance) AS nb_interventions
FROM vehicule v
LEFT JOIN maintenance m ON v.id_vehicule = m.id_vehicule
GROUP BY v.id_vehicule, v.marque, v.modele
ORDER BY nb_interventions DESC;

-- 4.2 Dernière intervention de maintenance par véhicule
SELECT v.id_vehicule,
       v.marque,
       v.modele,
       MAX(m.date_intervention) AS derniere_maintenance
FROM vehicule v
LEFT JOIN maintenance m ON v.id_vehicule = m.id_vehicule
GROUP BY v.id_vehicule, v.marque, v.modele
ORDER BY derniere_maintenance DESC;

-- 5.1 Liste des techniciens avec leurs spécialités
SELECT id_technicien,
       nom,
       specialite
FROM technicien
ORDER BY nom;

-- 5.2 Interventions de maintenance
SELECT COUNT(m.id_maintenance) AS nb_interventions,
       m.description,
       COUNT(DISTINCT m.id_vehicule) AS nb_vehicules
FROM maintenance m
GROUP BY m.description
ORDER BY nb_interventions DESC;

-- 6.1 Nombre de bornes par station et bornes en maintenance
SELECT s.id_station,
       s.nom,
       COUNT(b.id_borne) AS nb_bornes_total,
       SUM(CASE WHEN b.id_statut = 'En maintenance' THEN 1 ELSE 0 END) AS nb_bornes_maintenance
FROM station s
LEFT JOIN borne b ON s.id_station = b.id_station
GROUP BY s.id_station, s.nom
ORDER BY nb_bornes_total DESC;

-- 7.1 Vue des locations avec véhicule et client (corrigée)
CREATE OR REPLACE VIEW vue_locations_detaillees AS
SELECT l.id_location,
       l.date_debut,
       l.date_fin,
       l.statut,
       v.id_vehicule,
       v.marque,
       v.modele,
       v.type,
       c.id_client,
       c.nom AS nom_client,
       c.prenom AS prenom_client
FROM location l
JOIN vehicule v   ON l.id_vehicule = v.id_vehicule
JOIN reservation r ON r.id_vehicule = v.id_vehicule
JOIN client   c   ON c.id_client = r.id_client;

-- 7.2 Utilisation de la vue : liste des locations terminées
SELECT *
FROM vue_locations_detaillees
WHERE statut = 'Terminée';

-- 8.1 Fonction de calcul du coût selon durée et type
CREATE OR REPLACE FUNCTION calculer_cout_location(p_id_location INT)
RETURNS NUMERIC(10,2) AS $$
DECLARE
    v_type        VARCHAR(50);
    v_date_debut  TIMESTAMP;
    v_date_fin    TIMESTAMP;
    v_duree_heures NUMERIC;
    v_tarif_horaire NUMERIC;
BEGIN
    SELECT v.type, l.date_debut, l.date_fin
    INTO   v_type, v_date_debut, v_date_fin
    FROM location l
    JOIN vehicule v ON l.id_vehicule = v.id_vehicule
    WHERE l.id_location = p_id_location;
    IF v_date_fin IS NULL THEN
        RETURN 0;
    END IF;
    v_duree_heures := EXTRACT(EPOCH FROM (v_date_fin - v_date_debut)) / 3600;
    IF v_type = 'Voiture' THEN
        v_tarif_horaire := 10;
    ELSIF v_type = 'Trottinette' THEN
        v_tarif_horaire := 5;
    ELSE
        v_tarif_horaire := 8;
    END IF;

    RETURN ROUND(v_duree_heures * v_tarif_horaire, 2);
END;
$$ LANGUAGE plpgsql;
--Test avec SELECT
SELECT calculer_cout_location(1) AS cout_location_1;
SELECT calculer_cout_location(2) AS cout_location_2;
SELECT calculer_cout_location(3) AS cout_location_3;


-- 8.2 Fonction de trigger pour mettre à jour le statut du véhicule
CREATE OR REPLACE FUNCTION maj_statut_vehicule_apres_location()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.statut = 'Terminée' THEN
        UPDATE vehicule
        SET statut = 'Disponible'
        WHERE id_vehicule = NEW.id_vehicule;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

--création du trigger dans location
CREATE TRIGGER trig_maj_statut_vehicule
AFTER UPDATE ON location
FOR EACH ROW
EXECUTE FUNCTION maj_statut_vehicule_apres_location();
--Tester le trigger
SELECT id_vehicule, statut
FROM vehicule
WHERE id_vehicule = 5;
--Mets à jour la location correspondante en Terminée
UPDATE location
SET statut = 'Terminée'
WHERE id_location = 2;
--Vérification du trigger si il fonctionne bien 
SELECT id_vehicule, statut
FROM vehicule
WHERE id_vehicule = 5;
