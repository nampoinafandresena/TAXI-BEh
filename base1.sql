-- source /opt/lampp/htdocs/JS/TAXI-BE/base1.sql

DROP DATABASE taxibe;
CREATE DATABASE taxibe;
USE taxibe;

CREATE TABLE vehicule (
    id_vehicule INT PRIMARY KEY AUTO_INCREMENT,
    immatriculation VARCHAR(10)
);

CREATE TABLE chauffeur (
    id_chauffeur INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50)
);

CREATE TABLE trajet (
    id_trajet INT PRIMARY KEY AUTO_INCREMENT,
    id_vehicule INT,
    id_chauffeur INT,
    distance FLOAT,
    debut_trajet DATETIME,
    fin_trajet DATETIME,
    recette FLOAT,
    carburant FLOAT,
    FOREIGN KEY (id_chauffeur) REFERENCES chauffeur(id_chauffeur),
    FOREIGN KEY (id_vehicule) REFERENCES vehicule(id_vehicule)
);
DROP TABLE panne;
CREATE TABLE panne (
    id_panne INT AUTO_INCREMENT PRIMARY KEY,
    date_debut_panne DATETIME,
    date_fin_panne DATETIME,
    id_vehicule INT,
    FOREIGN KEY (id_vehicule) REFERENCES vehicule(id_vehicule)
);

INSERT INTO vehicule (immatriculation) VALUES
('AB-123-CD'),
('EF-456-GH'),
('IJ-789-KL');
INSERT INTO chauffeur (nom) VALUES
('Rakoto Jean'),
('Rabe Zandry'),
('Randria Herisoa');
INSERT INTO trajet (
    id_vehicule,
    id_chauffeur,
    distance,
    debut_trajet,
    fin_trajet,
    recette,
    carburant
) VALUES
-- Décembre 2025
(1, 1, 12.5, '2025-12-01 08:00:00', '2025-12-01 08:30:00', 15000, 3000),
(1, 1, 8.0,  '2025-12-02 09:15:00', '2025-12-02 09:35:00', 10000, 2000),

(2, 2, 10.0, '2025-12-01 10:00:00', '2025-12-01 10:25:00', 12000, 2500),
(2, 1, 20.0, '2025-12-03 14:00:00', '2025-12-03 14:45:00', 20000, 4000),
(2, 2, 15.0, '2025-12-03 16:00:00', '2025-12-03 16:40:00', 18000, 3500),

(3, 3, 7.0,  '2025-12-01 07:30:00', '2025-12-01 07:50:00', 9000, 1500),
(3, 3, 11.0, '2025-12-03 14:00:00', '2025-12-03 18:30:00', 13000, 2800),

-- Janvier 2026
(1, 1, 18.0, '2026-01-05 09:00:00', '2026-01-05 09:40:00', 19000, 3800),
(2, 2, 22.0, '2026-01-06 15:00:00', '2026-01-06 15:50:00', 22000, 4200),
(3, 3, 9.0,  '2026-01-07 08:00:00', '2026-01-07 08:20:00', 11000, 1800);

INSERT INTO panne (
    date_debut_panne,
    date_fin_panne,
    id_vehicule
) VALUES
('2025-12-03 08:00:00', '2025-12-03 18:00:00', 1),
('2025-12-02 08:00:00', '2025-12-02 18:00:00', 2),
('2025-12-10 08:00:00', '2025-12-10 18:00:00', 2),
('2025-12-11 08:00:00', '2025-12-11 18:00:00', 2),
('2025-12-12 08:00:00', '2025-12-12 18:00:00', 2),
('2025-12-17 08:00:00', '2025-12-17 18:00:00', 2);
-- ('2026-01-06 00:00:00', '2026-01-06 23:59:59', 3);


SELECT * FROM vehicule;
SELECT * FROM chauffeur;
SELECT * FROM trajet;
SELECT * FROM panne;

-- 1. Liste par jour des véhicules et son chauffeur correspondant
SELECT
    DATE(t.debut_trajet) AS jour,
    CONCAT (v.id_vehicule, ' ', v.immatriculation) AS vehicule,
    CONCAT(c.id_chauffeur, ' ', c.nom) AS chauffeur
FROM trajet t
JOIN vehicule v ON v.id_vehicule=t.id_vehicule
JOIN chauffeur c ON c.id_chauffeur=t.id_chauffeur
GROUP BY jour, v.id_vehicule, c.id_chauffeur;

-- 2. Total montant bénéfice par véhicule
SELECT 
    id_vehicule,
    SUM(recette - carburant) AS benefice
FROM trajet
GROUP BY id_vehicule;

-- 3. Total montant bénéfice par jour
SELECT 
    DATE(t.debut_trajet) AS jour,
    SUM(recette - carburant) AS benefice
FROM trajet t
GROUP BY jour;

-- 4. Afficher les trajets les plus rentables par jour.
SELECT 
    DATE(debut_trajet) AS jour,
    t.id_trajet,
    (t.recette - t.carburant) AS benefice
FROM trajet t
WHERE (t.recette - t.carburant) = (
    SELECT 
        MAX(t2.recette - t2.carburant) 
    FROM trajet t2
    WHERE DATE(t2.debut_trajet) = DATE(t.debut_trajet)
);

-- 1. Afficher les véhicules disponibles dans une date donnée
SELECT
    DATE(debut_trajet) AS jour,
    id_vehicule as vehicules_disponible
FROM trajet
WHERE DATE(debut_trajet) = '2025-12-07'
GROUP BY jour, id_vehicule;

-- Afficher le taux de pourcentage de panne par mois de chaque véhicule
        -- 25j/mois -> 100%
        -- sum date travail = ?
        -- X = (100 * (sum date travail)) / 25

SELECT 
    DATE_FORMAT(date_debut_panne, '%Y-%m') AS mois,
    id_vehicule,
    (COUNT(date_debut_panne) * 100) / 25 AS POURCENTAGE_panne_par_mois
FROM panne
GROUP BY id_vehicule;

ALTER TABLE vehicule DROP COLUMN versement_min;
ALTER TABLE vehicule ADD versement_min FLOAT DEFAULT 8000.00;

-- 1. Afficher le salaire journalier de chaque chauffeur








-- REQUETES HAFA

-- le nombre de trajets par chauffeur par jour
SELECT
    DATE(t.debut_trajet) AS jour,
    c.id_chauffeur,
    c.nom,
    COUNT(*) AS nb_trajets
FROM chauffeur c
JOIN trajet t ON t.id_chauffeur = c.id_chauffeur
GROUP BY c.id_chauffeur, c.nom, DATE(t.debut_trajet)
ORDER BY jour, c.id_chauffeur;

SELECT
    d.jour,
    c.id_chauffeur,
    c.nom,
    COUNT(t.id_trajet) AS nb_trajets
FROM chauffeur c
CROSS JOIN (
    SELECT '2025-12-01' AS jour
    UNION ALL SELECT '2025-12-02'
    UNION ALL SELECT '2025-12-03'
) d
LEFT JOIN trajet t
    ON t.id_chauffeur = c.id_chauffeur
    AND DATE(t.debut_trajet) = d.jour
GROUP BY
    d.jour,
    c.id_chauffeur,
    c.nom
ORDER BY
    d.jour,
    c.id_chauffeur;

-- VUE GENERALE
CREATE OR REPLACE VIEW v_historique AS

SELECT
    t.debut_trajet AS date_debut,
    t.fin_trajet AS date_fin,
    'TRAJET' AS type_evenement,
    t.id_vehicule,
    t.id_chauffeur
FROM trajet t
UNION ALL
SELECT
    p.date_debut_panne AS date_debut,
    p.date_fin_panne AS date_fin,
    'PANNE' AS type_evenement,
    p.id_vehicule,
    NULL AS id_chauffeur
FROM panne p;
SELECT * FROM v_historique;

SELECT 
    DATE_FORMAT(date_debut, '%Y-%m') AS mois, 
    type_evenement, 
    id_vehicule 
FROM v_historique
GROUP BY 
    DATE_FORMAT(date_debut, '%Y-%m'), 
    type_evenement, 
    id_vehicule;
