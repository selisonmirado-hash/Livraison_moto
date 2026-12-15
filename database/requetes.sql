USE livraison;

-- Liste par jour des motos et du livreur correspondant
SELECT
    DATE(t.date_debut) AS jour,
    TIME(t.date_debut) AS heure,
    m.immatriculation AS moto,
    CONCAT(l.nom, ' ', l.prenom) AS livreur,
    SUM(z.distance_km * 2) AS kilometres_effectues,
    SUM(t.frais_livraison) AS montant_recette,
    SUM(t.montant_carburant) AS montant_carburant
FROM tournees t
JOIN motos m ON t.id_moto = m.id
JOIN livreurs l ON t.id_livreur = l.id
JOIN zone z ON t.id_zone = z.id
GROUP BY
    DATE(t.date_debut),
    m.id,
    m.immatriculation,
    l.id,
    l.nom,
    l.prenom
ORDER BY
    jour,
    moto,
    livreur;


-- Total du montant bénéfice par moto

SELECT
    m.id AS id_moto,
    m.immatriculation AS moto,
    SUM(t.frais_livraison) AS total_recette,
    SUM(t.montant_carburant) AS total_carburant,
    SUM(t.frais_livraison - t.montant_carburant) AS total_benefice
FROM tournees t
JOIN motos m ON t.id_moto = m.id
GROUP BY
    m.id,
    m.immatriculation
ORDER BY
    total_benefice DESC;



-- Total du montant bénéfice par jour
SELECT
    DATE(t.date_debut) AS jour,
    SUM(t.frais_livraison) AS total_recette,
    SUM(t.montant_carburant) AS total_carburant,
    SUM(t.frais_livraison - t.montant_carburant) AS total_benefice
FROM tournees t
GROUP BY
    DATE(t.date_debut)
ORDER BY
    jour;


-- Tournees les plus rentables par jour

CREATE OR REPLACE VIEW tournees_classees AS (
    SELECT
        t.id AS id_tournee,
        DATE(t.date_debut) AS jour,
        t.date_debut,
        m.immatriculation AS moto,
        CONCAT(l.nom, ' ', l.prenom) AS livreur,
        z.zone_livraison,
        t.frais_livraison AS recette,
        t.montant_carburant AS carburant,
        (t.frais_livraison - t.montant_carburant) AS benefice,
        RANK() OVER (
            PARTITION BY DATE(t.date_debut)
            ORDER BY (t.frais_livraison - t.montant_carburant) DESC
        ) AS rang
    FROM tournees t
    JOIN motos m ON t.id_moto = m.id
    JOIN livreurs l ON t.id_livreur = l.id
    JOIN zone z ON t.id_zone = z.id
);

SELECT
    jour,
    id_tournee,
    date_debut,
    moto,
    livreur,
    zone_livraison,
    recette,
    carburant,
    benefice
FROM tournees_classees
WHERE rang = 1
ORDER BY
    jour,
    id_tournee;