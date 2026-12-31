INSERT INTO categorie (nom) VALUES
( 'Plantes aromatiques'),
( 'Plantes ornementales'),
('Arbres fruitiers'),
( 'Plantes succulentes'),
( 'Plantes medicinales');


INSERT INTO fournisseur (nom, ville, telephone) VALUES
('Green Maroc', 'Safi', '0612345678'),
('Nature Plus', 'Casablanca', '0623456789'),
('Jardin Atlas', 'Marrakech', '0634567890'),
('Flora Distribution', 'Rabat', '0645678901');



INSERT INTO client (nom, ville, telephone, email, mot_de_passe) VALUES
('Ahmed', 'Safi', '0611111111', 'ahmed@gmail.com', '20082008'),
('Sara', 'Casablanca', '0622222222', 'sara@gmail.com', 'sarasara'),
('Youssef', 'Rabat', '0633333333', 'youssef@gmail.com', 'youssef00'),
('Salma', 'Marrakech', '0644444444', 'salma@gmail.com', 'sousou'),
('Omar', 'Agadir', '0655555555', 'omar@gmail.com', 'salgoat'),
('Imane', 'Fes', '0666666666', 'imane@gmail.com', 'kaki'),
('Hamza', 'Tanger', '0677777777', 'hamza@gmail.com', '2009h'),
('Nour', 'Safi', '0688888888', 'nour@gmail.com', 'kha3');





INSERT INTO plante (nom, prix, stock, seuil, id_categorie) VALUES
('Menthe', 15, 50, 10, 1),
('Basilic', 20, 30, 8, 1),
('Romarin', 25, 40, 10, 1),
('Lavande', 35, 25, 5, 1),
('Jasmin', 45, 20, 5, 2),
('Rose', 30, 60, 15, 2),
('Orchidee', 120, 12, 3, 2),
('Ficus', 80, 18, 5, 2),
('Citronnier', 150, 15, 4, 3),
('Oranger', 180, 10, 3, 3),
('Olivier', 200, 20, 5, 3),
('Cactus', 40, 35, 8, 4),
('Aloe Vera', 55, 28, 7, 4),
('Echeveria', 60, 22, 5, 4),
('Verveine', 25, 32, 8, 4);




INSERT INTO gestionnaire(nom, email, telephone, mot_de_passe) VALUES
('Youssef Amrani', 'youssef@gmail.com', '0623456789', 'pass456'),
('Sara Benali', 'sara@gmail.com', '0634567890', 'pass789'),
('Omar Idrissi', 'omar@gmail.com', '0645678901', 'pass000'),
('Salma Tazi', 'salma@gmail.com', '0656789012', 'pass111');



INSERT INTO commandes
(date_commande, statut, prix, id_client) VALUES
('2026-12-01', 'livrée', 150,  1),
('2026-12-02', 'en attente', 200, 2),
('2026-12-03', 'livrée', 300, 3),
('2026-12-04', 'annulée', 90, 4),
('2026-12-05', 'livrée', 250, 5),
('2026-12-06', 'en attente', 180, 6),
('2026-12-07', 'livrée', 120, 7),
('2026-12-08', 'en attente', 400, 8),
('2026-12-09', 'livrée', 350, 1),
('2026-12-10', 'livrée', 500, 2);


INSERT INTO plantesCommandes (id_plante, id_commandes, quantite) VALUES
(1, 1, 3),
(2, 1, 4),
(3, 2, 5),
(5, 3, 2),
(6, 3, 5),
(7, 4, 4),
(8, 5, 3),
(9, 5, 7),
(10, 6, 2),
(11, 7, 4),
(12, 8, 3),
(13, 8, 8),
(14, 9, 2),
(15, 10, 1);



INSERT INTO planteFournisseur (id_plante, id_fournisseur, prix_d_achats) VALUES
(1, 1, 460),
(2, 1, 500),
(3, 2, 520),
(4, 2, 410),
(5, 3, 600),
(6, 3, 490),
(7, 4, 750),
(8, 4, 540),
(9, 1, 630),
(10, 2, 820),
(11, 3, 800),
(12, 4, 670),
(13, 1, 645),
(14, 2, 395),
(15, 3, 520);
