-- day 1
DROP DATABASE IF EXISTS skillnest_db;

CREATE DATABASE skillnest_db CHARACTER
SET
    utf8mb4 COLLATE utf8mb4_unicode_ci;

USE skillnest_db;

CREATE TABLE
    catégories (
        catégorie_id INT AUTO_INCREMENT PRIMARY KEY,
        nom VARCHAR(50) NOT NULL UNIQUE,
        description_catégorie VARCHAR(150),
        date_creation DATE NOT NULL DEFAULT (CURRENT_TIME)
    );

-- day 2
-- 1
CREATE TABLE
    courses (
        cours_id INT AUTO_INCREMENT PRIMARY KEY,
        titre VARCHAR(100) NOT NULL,
        cours_description TEXT NOT NULL,
        formateur VARCHAR(100) NOT NULL,
        niveau ENUM ('débutant', 'intermédiaire', 'avancé') NOT NULL,
        langue ENUM ('fr', 'ar', 'en') DEFAULT 'fr' NOT NULL,
        duree_heure DECIMAL(8,2) CHECK (duree_heure > 0) NOT NULL
    );

-- 2
ALTER TABLE courses ADD prix DECIMAL(8,2) NOT NULL DEFAULT 0 CHECK (prix >= 0);

ALTER TABLE courses ADD note_cours DECIMAL(2,1) CHECK (
    note_cours >= 0
    AND note_cours <= 5
);

ALTER TABLE courses ADD nombre_inscrit INT NOT NULL DEFAULT 0 CHECK (nombre_inscrit >= 0);

ALTER TABLE courses ADD etat ENUM ('publie', 'brouillon') NOT NULL DEFAULT 'brouillon';

ALTER TABLE courses ADD date_publication DATE NULL;

-- 3
ALTER TABLE courses ADD catégorie_id INT NOT NULL;

ALTER TABLE courses ADD CONSTRAINT fk_course_catégorie FOREIGN KEY (catégorie_id) REFERENCES catégories (catégorie_id) ON DELETE RESTRICT ON UPDATE CASCADE;

