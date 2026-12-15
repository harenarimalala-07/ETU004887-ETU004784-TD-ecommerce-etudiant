-- sql/schema.sql
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS photo_produit;
DROP TABLE IF EXISTS produit;
DROP TABLE IF EXISTS categorie;

-- Étape 1 : catégories
CREATE TABLE categorie (
  id  INTEGER PRIMARY KEY AUTOINCREMENT,
  nom TEXT NOT NULL
);

-- Étape 2 : produits
CREATE TABLE produit (
  id           INTEGER PRIMARY KEY AUTOINCREMENT,
  nom          TEXT NOT NULL,
  prix         REAL NOT NULL,
  description  TEXT,
  note         INTEGER CHECK (note BETWEEN 1 AND 5),
  photo        TEXT,
  categorie_id INTEGER NOT NULL,
  FOREIGN KEY (categorie_id) REFERENCES categorie(id)
);

-- Étape 6 : photos multiples
CREATE TABLE photo_produit (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  produit_id INTEGER NOT NULL,
  fichier    TEXT NOT NULL,
  FOREIGN KEY (produit_id) REFERENCES produit(id) ON DELETE CASCADE
);

-- Données de départ
INSERT INTO categorie (nom) VALUES ('Men''s'), ('Women''s'), ('Kid''s');

INSERT INTO produit (nom, prix, description, note, photo, categorie_id) VALUES
  ('Classic Spring',   120.00, 'Chemise classique pour le printemps.', 5, 'men-01.jpg',   1),
  ('Air Force 1 X',     90.00, 'Baskets montantes confortables.',      4, 'men-02.jpg',   1),
  ('Love Nana ''20',    150.00, 'Veste légère pour toutes saisons.',    4, 'men-03.jpg',   1),
  ('Summer Dress',      80.00, 'Robe légère en coton.',                5, 'women-01.jpg', 2),
  ('Elegant Evening',  130.00, 'Robe de soirée élégante.',             4, 'women-01.jpg', 2),
  ('Casual Chic',       95.00, 'Ensemble décontracté et chic.',        3, 'women-01.jpg', 2),
  ('Kid Hoodie',        45.00, 'Sweat à capuche pour enfant.',         5, 'kid-01.jpg',   3),
  ('Kid Sneakers',      55.00, 'Baskets légères pour enfant.',         4, 'kid-02.jpg',   3),
  ('Kid Jacket',        70.00, 'Veste chaude pour enfant.',            4, 'kid-03.jpg',   3);

INSERT INTO photo_produit (produit_id, fichier)
SELECT id, photo FROM produit WHERE photo IS NOT NULL;
