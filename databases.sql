-- Active: 1797941781154@@127.0.0.1@3307

DROP DATABASE IF EXISTS money_tracker;

CREATE DATABASE money_tracker;

SHOW DATABASES;

USE money_tracker;
CREATE Table users(
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    
);

CREATE Table categories(  -- cration le tableau category       
    id INT PRIMARY KEY AUTO_INCREMENT, -- les nouveaux category avait un unique id--
    name VARCHAR(100) NOT NULL, -- prisise le nom de category à infferieurs de 100 lettre-- 
    description TEXT,   -- le description doit etre opptionelle --
    users_id INT NOT NULL,
    UNIQUE(name, users_id),
    FOREIGN KEY(users_id) 
    REFERENCES users(id)
    ON DELETE CASCADE

);


CREATE Table transactions(
    id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(10,2) NOT NULL CHECK(amount > 0), -- le nombre de amount doit etre strectement positife--
    description TEXT NOT NULL ,    
    type VARCHAR(10) NOT NULL CHECK (type IN ('income','expense')), -- le résultat doit oblégatoir soi 'income' ou 'expense'--
    transaction_date  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, -- préssise la date a chaque transaction avec ca date -- 
    category_id INT NOT NULL REFERENCES categories(id), -- dans category_id le id primery devirn un id foreign --
    users_id INT NOT NULL,
    FOREIGN KEY(users_id)
    REFERENCES users(id)
    ON DELETE CASCADE

);








DESC transactions;

INSERT INTO users (full_name, email, password_hash)
VALUES
('Ahmed Amrani', 'ahmed@example.com', 'test_hash_1'),
('Sara Alaoui', 'sara@example.com', 'test_hash_2'),
('Youssef Bennani', 'youssef@example.com', 'test_hash_3'),
('Salma Idrissi', 'salma@example.com', 'test_hash_4'),
('Omar Mansouri', 'omar@example.com', 'test_hash_5');
SELECT * from users;
SELECT id, full_name, email FROM users;
INSERT INTO categories(name, description, users_id ) VALUES
('Alimentation', 'Achats alimentaires et repas.', 1),
('Transport', 'Déplacements, carburant et transport public.',5),
('Logement', 'Loyer, eau et électricité.',4),
('Santé', 'Médicaments et consultations médicales.',2),
('Salaire', 'Revenus mensuels du travail.',5),
('Loisirs', 'Activités, sorties et divertissements.',3);

SELECT * FROM categories;

INSERT INTO transactions
(amount, description, type, transaction_date, category_id, users_id)
VALUES
(1200.00, 'Salaire octobre', 'income', '2026-12-12', 5, 6),
(2200.00, 'Paiement du loyer', 'expense', '2026-12-08', 1, 6),
(3420.00, 'Courses au supermarché', 'expense', '2026-10-22', 4, 6),
(7200.00, 'Abonnement transport', 'expense', '2026-10-12', 3, 6),
(9500.00, 'Facture électricité', 'expense', '2026-09-20', 1, 6),
(10000.00, 'Achat de médicaments', 'expense', '2026-09-04', 2, 6),
(5400.00, 'Sortie au cinéma', 'expense', '2026-08-25', 5, 6),
(4800.00, 'Déjeuner au restaurant', 'expense', '2026-08-15', 3, 6),
(9400.00, 'Carburant voiture', 'expense', '2026-08-13', 4, 6),
(13200.00, 'Prime de performance', 'income', '2026-08-01', 2, 6),
(8700.00, 'Salaire novembre', 'income', '2026-07-22', 1, 6),
(6400.00, 'Paiement du loyer', 'expense', '2026-07-19', 5, 6),
(9400.00, 'Courses alimentaires', 'expense', '2026-07-08', 3, 6),
(7100.00, 'Consultation médicale', 'expense', '2026-06-28', 1, 6),
(12400.00, 'Abonnement transport', 'expense', '2026-06-13', 2, 6),
(9500.00, 'Facture électricité', 'expense', '2026-06-06', 4, 6),
(30000.00, 'Achat de jeux vidéo', 'expense', '2026-05-18', 2, 6),
(8400.00, 'Petit déjeuner', 'expense', '2026-05-12', 5, 6),
(9700.00, 'Trajets en taxi', 'expense', '2026-05-01', 4, 6),
(62300.00, 'Prime exceptionnelle', 'income', '2026-04-20', 3, 6),
(7100.00, 'Salaire décembre', 'income', '2026-04-08', 1, 1),
(5800.00, 'Paiement du loyer', 'expense', '2026-03-22', 2, 1),
(1600.00, 'Courses au supermarché', 'expense', '2026-03-12', 4, 2),
(7500.00, 'Abonnement transport', 'expense', '2026-03-07', 5, 2),
(6700.00, 'Achat de vitamines', 'expense', '2026-02-03', 1, 3),
(1200.00, 'Abonnement salle de sport', 'expense', '2026-01-28', 2, 3),
(9600.00, 'Dîner au restaurant', 'expense', '2026-01-18', 3, 4),
(800.00, 'Prime de fin de projet', 'income', '2026-01-15', 2, 4),
(8500.00, 'Prime de fin d''année', 'income', '2026-01-10', 4, 5),
(1500.00, 'Trajets en taxi', 'expense', '2026-01-08', 1, 5);

SELECT COUNT(*) FROM transactions;

SELECT * FROM transactions WHERE id = 30;
UPDATE transactions
SET type ='income'
 WHERE id = 30;
 SELECT * FROM transactions WHERE id = 30;

SELECT * FROM transactions WHERE id = 30;
DELETE FROM transactions WHERE id = 30;
SELECT * FROM transactions
WHERE amount > 500;
SELECT * FROM transactions
WHERE transaction_date BETWEEN '2026-05-05' AND '2026-09-09';-- une période
SELECT * FROM transactions
WHERE description LIKE '%achat%';
SELECT * FROM transactions
WHERE type = 'income' AND amount < 3000;

SELECT * FROM transactions -- l'amount de la plus grand à la plus min
ORDER BY amount DESC;

SELECT * FROM transactions -- les plus grand 3 amount
ORDER BY amount DESC LIMIT 3;

SELECT * FROM transactions -- les 5 dernières transaction ajouter au tableau
ORDER BY id DESC LIMIT 5;
SELECT * FROM transactions -- les expense, du  plus cher au moins cher 
WHERE type = 'expense'
ORDER BY amount DESC;

SELECT SUM (amount) INTO @totale_income FROM transactions
WHERE type = 'income';

SELECT SUM (amount) INTO @totale_expense FROM transactions
WHERE type = 'expense';
SELECT @totale_income - @totale_expense;
SELECT COUNT(*) INTO @total_tr FROM transactions;

SELECT AVG( amount)
FROM transactions
WHERE type = 'expense';

SELECT * FROM transactions WHERE amount = (SELECT MAX(amount) FROM transactions WHERE type = 'expense');
SELECT MIN (amount) FROM transactions
WHERE type = 'expense';
SELECT SUM (amount)
FROM transactions
WHERE type = 'expense' AND 
 transaction_date BETWEEN '2026-08-01' AND '2026-08-25';
SELECT SUM (amount)
FROM transactions
WHERE type = 'income' AND 
MONTH(transaction_date) = 8;

SELECT id, full_name, email,
       LEFT(password_hash, 7) AS hash_prefix
FROM users
ORDER BY id DESC;

