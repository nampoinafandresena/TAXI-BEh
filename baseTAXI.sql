-- Création de la base
DROP DATABASE taxibe;
CREATE DATABASE taxibe;

USE taxibe;

-------------------------------------
-- TABLES
-------------------------------------

-- Table chauffeur
CREATE TABLE Chauffeur (
    id_chauffeur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20)
);

-- Table Vehicule
CREATE TABLE Vehicule (
    id_vehicule INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL,
    marque VARCHAR(50),
    modele VARCHAR(50)
);

-- Table trajet
CREATE TABLE Trajet (
    id_trajet INT AUTO_INCREMENT PRIMARY KEY,
    id_vehicule INT NOT NULL,
    id_chauffeur INT NOT NULL,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,
    distance_km DECIMAL(6,2),
    montant_recette DECIMAL(10,2),
    montant_carburant DECIMAL(10,2),
    point_depart VARCHAR(100),
    point_arrivee VARCHAR(100),
    FOREIGN KEY (id_vehicule) REFERENCES Vehicule(id_vehicule),
    FOREIGN KEY (id_chauffeur) REFERENCES Chauffeur(id_chauffeur)
);

-------------------------------------
-- INSERTIONS DE DONNÉES
-------------------------------------

-- Chauffeurs
INSERT INTO Chauffeur (nom, prenom, telephone) VALUES
('Rakoto', 'Andry', '0341234567'),
('Rasoa', 'Lanto', '0347654321');

-- Véhicules
INSERT INTO Vehicule (immatriculation, marque, modele) VALUES
('1234 AB', 'Toyota', 'Hiace'),
('5678 CD', 'Nissan', 'NV350');

-- Trajets
INSERT INTO Trajet (id_vehicule, id_chauffeur, date_debut, date_fin, distance_km, montant_recette, montant_carburant, point_depart, point_arrivee) VALUES
(1, 1, '2025-12-12 08:00:00', '2025-12-12 09:30:00', 15, 50000, 10000, 'Andoharanofotsy', 'Ambohibao'),
(1, 1, '2025-12-12 10:00:00', '2025-12-12 11:00:00', 12, 40000, 9000, 'Ambohibao', 'Andoharanofotsy'),
(2, 2, '2025-12-12 08:30:00', '2025-12-12 09:45:00', 20, 60000, 15000, 'Andoharanofotsy', 'Ivandry'),
(2, 2, '2025-12-12 10:15:00', '2025-12-12 11:30:00', 20, 60000, 15000, 'Ivandry', 'Andoharanofotsy');

        -- Liste par jour des véhicules et son chauffeur correspondant


SELECT 
    DATE(date_debut) AS jour,
    v.immatriculation,
    CONCAT(c.nom, ' ', c.prenom) AS chauffeur
FROM Trajet t
JOIN Vehicule v ON t.id_vehicule = v.id_vehicule
JOIN Chauffeur c ON t.id_chauffeur = c.id_chauffeur
GROUP BY jour, v.id_vehicule, c.id_chauffeur;

        -- Total montant bénéfice par véhicule
SELECT 
    v.immatriculation,
    SUM(t.montant_recette - t.montant_carburant) AS total_benefice
FROM Trajet t
JOIN Vehicule v ON t.id_vehicule = v.id_vehicule
GROUP BY v.id_vehicule;


        -- Total montant bénéfice par jour
SELECT 
    DATE(date_debut) AS jour,
    SUM(montant_recette - montant_carburant) AS total_benefice
FROM Trajet
GROUP BY jour;

        -- Afficher les trajets les plus rentables par jour.
SELECT 
    DATE(date_debut) AS jour,
    t.id_trajet,
    v.immatriculation,
    CONCAT(c.nom, ' ', c.prenom) AS chauffeur,
    (t.montant_recette - t.montant_carburant) AS benefice
FROM Trajet t
JOIN Vehicule v ON t.id_vehicule = v.id_vehicule
JOIN Chauffeur c ON t.id_chauffeur = c.id_chauffeur
WHERE (t.montant_recette - t.montant_carburant) = (
    SELECT MAX(t2.montant_recette - t2.montant_carburant)
    FROM Trajet t2
    WHERE DATE(t2.date_debut) = DATE(t.date_debut)
);
