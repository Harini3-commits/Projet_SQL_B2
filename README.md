# Projet_SQL_B2

Projet SQL – Ciara Mobility

1. Description
Base de données pour Ciara Mobility, un service de location de véhicules électriques.
Le projet gère : 
véhicules, 
stations et bornes, 
clients, 
réservations, 
locations, 
paiements et maintenance.
​

2. Technologies
SGBD : 
PostgreSQL

Outil : 
-TablePlus (exécution des scripts et visualisation des données)
-Données véhicules importées depuis un fichier CSV.

3. Schéma de la base

Tables principales et relations :

-VEHICULE : 
informations sur les véhicules (marque, modèle, année, énergie, autonomie, immatriculation, statut, localisation).

-STATION, BORNE : 
stations de recharge et bornes associées.

CLIENT, TECHNICIEN : 
acteurs du système.

-RESERVATION, LOCATION, PAIEMENT : 
gestion des réservations, locations et paiements.

-MAINTENANCE : 
interventions sur les véhicules.
​
4. Fonctionnalités SQL réalisées

Requêtes de sélection avec JOIN et filtres (ex : véhicules disponibles réservés, clients ayant dépensé > 200 €, véhicules jamais réservés).

Agrégations : 

-COUNT, AVG, MAX, SUM(CASE WHEN ...).
-Sous‑requêtes avec IN, NOT IN et HAVING.

Objets avancés :

Vue vue_locations_detaillees : 
regroupe les informations de location, véhicule et client.

Fonction calculer_cout_location : 
calcule le coût d’une location selon durée et type de véhicule.

Trigger trig_maj_statut_vehicule : 
remet automatiquement un véhicule en statut Disponible quand une location est terminée.
​

5. Fichiers principaux

create_tables.sql : 
création des tables et contraintes.

vehicules.csv : 
données des véhicules.

import_vehicules.sql : 
script d’import du CSV dans la table vehicule.

insert_test_data.sql : 
données de test (clients, réservations, etc.).

queries_ciara.sql : 
requêtes, vue, fonction et trigger.
