-- Tifosi : creation de la base et de l'utilisateur

DROP DATABASE IF EXISTS tifosi;
CREATE DATABASE tifosi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'tifosi_formation';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

USE tifosi;

-- Les tables principales

CREATE TABLE marque (
  id_marque INT NOT NULL AUTO_INCREMENT,
  nom VARCHAR(50) NOT NULL,
  PRIMARY KEY (id_marque),
  UNIQUE (nom)
) ENGINE = InnoDB;

CREATE TABLE ingredient (
  id_ingredient INT NOT NULL AUTO_INCREMENT,
  nom VARCHAR(50) NOT NULL,
  PRIMARY KEY (id_ingredient),
  UNIQUE (nom)
) ENGINE = InnoDB;

CREATE TABLE focaccia (
  id_focaccia INT NOT NULL AUTO_INCREMENT,
  nom VARCHAR(50) NOT NULL,
  prix DECIMAL(5,2) NOT NULL,
  PRIMARY KEY (id_focaccia),
  UNIQUE (nom),
  CHECK (prix > 0)
) ENGINE = InnoDB;

-- une boisson a une seule marque (1,1) donc id_marque est obligatoire
CREATE TABLE boisson (
  id_boisson INT NOT NULL AUTO_INCREMENT,
  nom VARCHAR(50) NOT NULL,
  id_marque INT NOT NULL,
  PRIMARY KEY (id_boisson),
  UNIQUE (nom),
  FOREIGN KEY (id_marque) REFERENCES marque (id_marque)
) ENGINE = InnoDB;

-- comprend : les ingredients de chaque focaccia avec la quantite (en grammes)
CREATE TABLE comprend (
  id_focaccia INT NOT NULL,
  id_ingredient INT NOT NULL,
  quantite INT NOT NULL,
  PRIMARY KEY (id_focaccia, id_ingredient),
  CHECK (quantite > 0),
  FOREIGN KEY (id_focaccia) REFERENCES focaccia (id_focaccia),
  FOREIGN KEY (id_ingredient) REFERENCES ingredient (id_ingredient)
) ENGINE = InnoDB;

-- un menu est constitue d'une seule focaccia (1,1) donc id_focaccia est obligatoire
CREATE TABLE menu (
  id_menu INT NOT NULL AUTO_INCREMENT,
  nom VARCHAR(50) NOT NULL,
  prix DECIMAL(5,2) NOT NULL,
  id_focaccia INT NOT NULL,
  PRIMARY KEY (id_menu),
  UNIQUE (nom),
  CHECK (prix > 0),
  FOREIGN KEY (id_focaccia) REFERENCES focaccia (id_focaccia)
) ENGINE = InnoDB;

CREATE TABLE client (
  id_client INT NOT NULL AUTO_INCREMENT,
  nom VARCHAR(50) NOT NULL,
  email VARCHAR(150) NOT NULL,
  code_postal INT NULL,
  PRIMARY KEY (id_client),
  UNIQUE (email)
) ENGINE = InnoDB;

-- contient : les boissons de chaque menu
CREATE TABLE contient (
  id_menu INT NOT NULL,
  id_boisson INT NOT NULL,
  PRIMARY KEY (id_menu, id_boisson),
  FOREIGN KEY (id_menu) REFERENCES menu (id_menu),
  FOREIGN KEY (id_boisson) REFERENCES boisson (id_boisson)
) ENGINE = InnoDB;

-- achete : les menus achetes par les clients, avec la date
-- date_achat est dans la cle primaire pour qu'un client puisse racheter le meme menu un autre jour
CREATE TABLE achete (
  id_client INT NOT NULL,
  id_menu INT NOT NULL,
  date_achat DATE NOT NULL,
  PRIMARY KEY (id_client, id_menu, date_achat),
  FOREIGN KEY (id_client) REFERENCES client (id_client),
  FOREIGN KEY (id_menu) REFERENCES menu (id_menu)
) ENGINE = InnoDB;