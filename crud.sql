USE skillnest_db;

-- -- ----------------------------------------------
-- -- Ajouter un cours dans une catégorie existante
-- -- ----------------------------------------------
INSERT INTO
    courses (
        titre,
        cours_description,
        formateur,
        niveau,
        duree_heure,
        prix,
        catégorie_id
    )
VALUES
    (
        'PHP et MySQL pour débutants',
        'Apprendre PHP et MySQL pour créer des applications web dynamiques.',
        'Salma Benali',
        'débutant',
        18.0,
        299.00,
        2
    );


INSERT INTO
    courses (
        titre,
        cours_description,
        formateur,
        langue,
        duree_heure,
        prix,
        catégorie_id
    )
VALUES
    (
        'JavaScript',
        'EventLoop, POO et API fetch',
        'Reda Alaoui',
        'ar',
        35.00,
        150,
        3
    );

-- -- --------------------------------------------------
-- -- publier un de mes brouillons avec la date du jour
-- -- --------------------------------------------------
SELECT
    *
FROM
    courses
WHERE
    cours_id = 13;

UPDATE courses
SET
    etat = "publie",
    date_publication = (CURRENT_DATE)
WHERE
    cours_id = 13;

-- -- -----------------------------------------------------------------------
-- -- Augmenter le nombre d'inscrits d'un cours par 1 qu'on quelque s'incrire
-- -- -----------------------------------------------------------------------
SELECT
    *
FROM
    courses
WHERE
    cours_id = 13;

UPDATE courses
SET
    nombre_inscrit = nombre_inscrit + 1
WHERE
    cours_id = 13;

-- -- -------------------------------------------
-- -- Baisser les cours d'une catégories par 20%
-- -- -------------------------------------------
SELECT
    *
FROM
    courses
WHERE
    catégorie_id = 6;

UPDATE courses
SET
    prix = prix * 0.8
WHERE
    catégorie_id = 6;

-- -- -- ---------------------------------------------------------------------------------
-- -- -- Supprimer un cours retiré du catalogue, afin de garder seulement les cours utiles
-- -- -- ---------------------------------------------------------------------------------
-- SELECT * FROM courses WHERE cours_id = 14;
-- DELETE FROM courses
-- WHERE
--     cours_id = 14;
-- -- -- -----------------------------------------------------
-- -- -- Tenter de supprimer une catégorie qui a des cours
-- -- -- -----------------------------------------------------
-- SELECT * FROM courses WHERE catégorie_id = 1;
-- DELETE FROM catégories
-- WHERE
--     catégorie_id = 1;
-- -- -------------------------------------------------------------------------------------------------------------------
-- -- -- Error message :
-- -- -- ERROR 1451 (23000) at line 65: Cannot delete or update a parent row:
-- -- -- a foreign key constraint fails (`skillnest_db`.`courses`, CONSTRAINT `fk_course_catégorie` FOREIGN KEY (`catégorie_id`) REFERENCES `catégories` (`catégorie_id`) ON DELETE RESTRICT ON UPDATE CASCADE)
-- -- ---------------------------------------------------------------------------------------------------------------------
-- -- -- -----------------------------------------------------
-- -- -- Tenter d'insérer un cours de 0 heure
-- -- -- -----------------------------------------------------
-- INSERT INTO
--     courses (titre, cours_description, formateur, duree_heure)
-- VALUES
--     (
--         'Introduction gratuite à HTML',
--         'Une présentation rapide des bases du HTML pour découvrir le développement web.',
--         'Salma Benali',
--         0.00
--     );

-- -- --------------------------------------------------------------------------------
-- -- -- Error message :
-- -- -- ERROR 3819 (HY000) at line 81: Check constraint 'courses_chk_1' is violated.
-- -- --------------------------------------------------------------------------------
-- -- -- -----------------------------------------------------
-- -- -- Tenter d'insérer une catégorie au nom déjà pris
-- -- -- -----------------------------------------------------
-- INSERT INTO
--     catégories (nom, description_catégorie)
-- VALUES
--     (
--         'Web Development',
--         'New description for web development courses.'
--     );
-- -- --------------------------------------------------------------------------------------------
-- -- -- Error message :
-- -- -- ERROR 1062 (23000) at line 99: Duplicate entry 'Web Development' for key 'catégories.nom'
-- -- --------------------------------------------------------------------------------------------