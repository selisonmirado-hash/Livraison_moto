USE livraison;

INSERT INTO livreur (nom, prenom) VALUES
('Rakoto', 'Jean'),
('Randria', 'Mamy'),
('Rabe', 'Hery'),
('Andriamampianina', 'Fanja');


INSERT INTO moto (immatriculation) VALUES
('1234 TBA'),
('5678 TBD'),
('9012 TBE'),
('3456 TBF');


INSERT INTO zone (depot_depart, zone_livraison, distance_km) VALUES
('Soarano', 'Analakely', 1.80),
('Soarano', 'Ivandry', 6.50),
('Soarano', 'Behoririka', 1.20),
('Ambohimanambola', 'Tanjombato', 8.40),
('Ambohimanambola', 'Ivandry', 11.20);

INSERT INTO config_salaire (pourcentage_sup, pourcentage_inf, date_modification) VALUES
(20.00, 15.00, '2026-10-01'),
(22.00, 16.00, '2026-11-01');


INSERT INTO versement_min (id_moto, montant_versement_min, date_modification) VALUES
(1, 25000.00, '2026-10-01'),
(2, 25000.00, '2026-10-01'),
(3, 30000.00, '2026-10-01'),
(4, 25000.00, '2026-10-01'),
(1, 28000.00, '2026-11-01');


INSERT INTO panne (id_moto, date_debut, date_fin) VALUES
(2, '2026-10-29 14:30:00', '2026-11-03 10:00:00'), 
(1, '2026-10-12 09:00:00', '2026-10-12 17:30:00'),
(4, '2026-11-15 08:15:00', NULL);                 


INSERT INTO tournee (id_livreur, id_moto, id_zone, date_debut, date_fin, frais_livraison, montant_carburant) VALUES
-- Jour 1 : 2026-10-05 (plusieurs tournées)
(1, 1, 1, '2026-10-05 08:00:00', '2026-10-05 09:15:00', 18000.00, 4000.00),
(1, 1, 3, '2026-10-05 09:30:00', '2026-10-05 10:45:00', 15000.00, 3000.00),
(2, 2, 2, '2026-10-05 08:30:00', '2026-10-05 10:30:00', 32000.00, 8500.00),
(3, 3, 4, '2026-10-05 10:00:00', '2026-10-05 12:00:00', 38000.00, 10000.00),

-- Jour 2 : 2026-10-18 (livreur 1 passe sur la moto 3 ; plusieurs tournées)
(1, 3, 2, '2026-10-18 08:15:00', '2026-10-18 10:00:00', 30000.00, 8000.00),
(4, 4, 1, '2026-10-18 09:00:00', '2026-10-18 10:15:00', 16000.00, 3500.00),
(4, 4, 5, '2026-10-18 14:00:00', '2026-10-18 16:15:00', 45000.00, 12000.00),

-- Mois 2 : 2026-11-06 (plusieurs tournées)
(1, 1, 2, '2026-11-06 08:00:00', '2026-11-06 09:45:00', 34000.00, 8500.00),
(2, 3, 1, '2026-11-06 08:30:00', '2026-11-06 09:40:00', 17000.00, 3800.00),
(2, 3, 4, '2026-11-06 10:15:00', '2026-11-06 12:10:00', 40000.00, 10500.00),
(3, 4, 3, '2026-11-06 13:30:00', '2026-11-06 14:45:00', 14000.00, 2800.00),

-- Mois 2 : 2026-11-20 (plusieurs tournées)
(3, 1, 5, '2026-11-20 09:00:00', '2026-11-20 11:20:00', 46000.00, 12500.00),
(4, 3, 2, '2026-11-20 09:30:00', '2026-11-20 11:15:00', 31000.00, 8200.00),
(4, 3, 1, '2026-11-20 14:00:00', '2026-11-20 15:10:00', 16500.00, 3600.00);