INSERT INTO client (nom, prenom, email, telephone, adresse) VALUES
('Dupont', 'Emma', 'emma.dupont@example.com', '0600000000', 'Paris'),
('Martin', 'Lucas', 'lucas.martin@example.com', '0611111111', 'Lyon'),
('Bernard', 'Sarah', 'sarah.bernard@example.com', '0622222222', 'Marseille'),
('Leroy', 'Thomas', 'thomas.leroy@example.com', '0633333333', 'Toulouse');

INSERT INTO reservation (id_reservation, id_client, id_vehicule, heure_reservation) VALUES
(1, 1, 1,  '2025-01-10 10:00:00'),
(2, 2, 5,  '2025-01-11 14:30:00'),
(3, 3, 10, '2025-01-12 09:15:00'),
(4, 4, 20, '2025-01-13 16:45:00');

INSERT INTO location (id_location, id_vehicule, date_debut, date_fin, statut) VALUES
(1, 1,  '2025-01-10 10:00:00', '2025-01-12 10:00:00', 'Terminée'),
(2, 5,  '2025-01-11 15:00:00', NULL,                    'En cours'),
(3, 10, '2025-01-12 09:30:00', '2025-01-13 09:00:00', 'Terminée');

INSERT INTO paiement (id_paiement, id_client, id_vehicule, date_debut, cout_paiement) VALUES
(1, 1, 1,  '2025-01-10 10:00:00', 150.00),
(2, 2, 5,  '2025-01-11 15:00:00', 220.50),
(3, 3, 10, '2025-01-12 09:30:00', 180.75);

INSERT INTO maintenance (id_maintenance, id_vehicule, date_intervention, description) VALUES
(1, 3, '2025-01-09 08:30:00', 'Révision complète et vérification du système de recharge'),
(2, 5, '2025-01-15 14:00:00', 'Changement des pneus et contrôle des freins');

INSERT INTO station (nom, adresse, latitude, longitude, capacite) VALUES
('Station Lyon Centre', '10 Rue de la République, Lyon', 45.7640, 4.8357, 10),
('Station Paris Sud', '25 Avenue d''Italie, Paris', 48.8260, 2.3550, 8);

INSERT INTO borne (id_station, id_statut) VALUES
(1, 'Disponible'),
(1, 'En maintenance'),
(2, 'Disponible');

INSERT INTO technicien (id_technicien, nom, specialite) VALUES 
(1, 'Jean Dupont', 'Électricité automobile'),
(2, 'Marie Martin', 'Mécanique générale'),
(3, 'Pierre Leclerc', 'Batterie et recharge'),
(4, 'Sophie Bernard', 'Électronique embarquée');