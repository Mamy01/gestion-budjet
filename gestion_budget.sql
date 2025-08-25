
-- Création de la base de données (à exécuter une seule fois)
CREATE DATABASE IF NOT EXISTS gestion_budget;
USE gestion_budget;

-- Table des utilisateurs
CREATE TABLE IF NOT EXISTS Utilisateurs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Table des revenus
CREATE TABLE IF NOT EXISTS Revenus (
    id INT PRIMARY KEY AUTO_INCREMENT,
    utilisateur_id INT,
    montant DECIMAL(10,2) NOT NULL,
    source VARCHAR(100),
    date_revenu DATE NOT NULL,
    FOREIGN KEY (utilisateur_id) REFERENCES Utilisateurs(id)
);

-- Table des dépenses
CREATE TABLE IF NOT EXISTS Depenses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    utilisateur_id INT,
    montant DECIMAL(10,2) NOT NULL,
    categorie VARCHAR(100),
    date_depense DATE NOT NULL,
    FOREIGN KEY (utilisateur_id) REFERENCES Utilisateurs(id)
);

-- Insertion d'utilisateurs
INSERT INTO Utilisateurs (nom, email) VALUES
('Alice Dupont', 'alice@example.com'),
('Mamy Diallo', 'mamy@example.com');

-- Insertion de revenus
INSERT INTO Revenus (utilisateur_id, montant, source, date_revenu) VALUES
(1, 200000, 'Salaire', '2025-08-01'),
(1, 50000, 'Freelance', '2025-08-10'),
(2, 150000, 'Salaire', '2025-08-05');

-- Insertion de dépenses
INSERT INTO Depenses (utilisateur_id, montant, categorie, date_depense) VALUES
(1, 50000, 'Loyer', '2025-08-03'),
(1, 20000, 'Nourriture', '2025-08-07'),
(2, 30000, 'Transport', '2025-08-06');

-- Requête exemple : solde par utilisateur
SELECT u.nom,
       (COALESCE(SUM(r.montant),0) - COALESCE(SUM(d.montant),0)) AS solde
FROM Utilisateurs u
LEFT JOIN Revenus r ON u.id = r.utilisateur_id
LEFT JOIN Depenses d ON u.id = d.utilisateur_id
GROUP BY u.nom;
