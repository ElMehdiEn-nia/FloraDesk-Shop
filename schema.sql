
DROP TABLE IF EXISTS plantesCommandes;
DROP TABLE IF EXISTS planteFournisseur;
DROP TABLE IF EXISTS commandes;
DROP TABLE IF EXISTS gestionnaire;
DROP TABLE IF EXISTS plante;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS fournisseur;
DROP TABLE IF EXISTS categorie;

CREATE TABLE categorie (
    id_categorie INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL
);

CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255),
    ville VARCHAR(255),
    telephone VARCHAR(20),
    email VARCHAR(255) UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL
);

CREATE TABLE fournisseur (
    id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255),
    ville VARCHAR(255),
    telephone VARCHAR(20)
);

CREATE TABLE plante (
    id_plante INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    prix INT,
    stock INT,
    seuil INT,
    id_categorie INT,
    FOREIGN KEY (id_categorie)
        REFERENCES categorie(id_categorie)
);

CREATE TABLE gestionnaire (
    id_gestionnaire INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    telephone VARCHAR(20),
    mot_de_passe VARCHAR(255) NOT NULL
);

CREATE TABLE commandes (
    id_commandes INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATE,
    statut ENUM('en attente', 'livrée', 'annulée'),
    prix INT,
    id_client INT,
    FOREIGN KEY (id_client)
        REFERENCES client(id_client)
);

CREATE TABLE plantesCommandes (
    id_plantesCommandes INT AUTO_INCREMENT PRIMARY KEY,
    id_plante INT,
    id_commandes INT,
    quantite INT,
    FOREIGN KEY (id_plante)
        REFERENCES plante(id_plante),
    FOREIGN KEY (id_commandes)
        REFERENCES commandes(id_commandes)
);

CREATE TABLE planteFournisseur (
    id_planteFournisseur INT AUTO_INCREMENT PRIMARY KEY,
    id_plante INT,
    id_fournisseur INT,
    prix_d_achats INT,
    FOREIGN KEY (id_plante)
        REFERENCES plante(id_plante),
    FOREIGN KEY (id_fournisseur)
        REFERENCES fournisseur(id_fournisseur)
);
