CREATE DATABASE IF NOT EXISTS livraison;
USE livraison;

CREATE TABLE livreurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL
);

CREATE TABLE motos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE zones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    depot_depart VARCHAR(100) NOT NULL,
    zone_livraison VARCHAR(100) NOT NULL,
    distance_km DECIMAL(6,2) NOT NULL,
    UNIQUE (depot_depart, zone_livraison)
);

CREATE TABLE tournees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_livreur INT NOT NULL,
    id_moto INT NOT NULL,
    id_zone INT NOT NULL,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,
    frais_livraison DECIMAL(12,2) NOT NULL,
    montant_carburant DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (id_livreur) REFERENCES livreurs(id),
    FOREIGN KEY (id_moto) REFERENCES motos(id),
    FOREIGN KEY (id_zone) REFERENCES zones(id),
    CHECK (date_fin > date_debut)
);

CREATE TABLE pannes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME,
    FOREIGN KEY (id_moto) REFERENCES motos(id)
);

CREATE TABLE config_salaire (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pourcentage_sup DECIMAL(5,2) NOT NULL,
    pourcentage_inf DECIMAL(5,2) NOT NULL,
    date_modification DATE NOT NULL UNIQUE
);

CREATE TABLE versement_min (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    montant_versement_min DECIMAL(12,2) NOT NULL,
    date_modification DATE NOT NULL,
    UNIQUE (id_moto, date_modification),
    FOREIGN KEY (id_moto) REFERENCES motos(id)
);
