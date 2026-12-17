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
        'debutant',
        18.0,
        299.00,
        1
    );

-- -- --------------------------------------------------
-- -- publier un de mes brouillons avec la date du jour
-- -- --------------------------------------------------
UPDATE courses
SET
    etat = "publie",
    date_publication = DEFAULT
WHERE
    cours_id = 13;

-- -- -----------------------------------------------------------------------
-- -- Augmenter le nombre d'inscrits d'un cours par 1 qu'on quelque s'incrire
-- -- -----------------------------------------------------------------------
UPDATE courses
SET
    nombre_inscrit = nombre_inscrit + 1
WHERE
    cours_id = 13;

-- -- -------------------------------------------
-- -- Baisser les cours d'une catégories par 20%
-- -- -------------------------------------------
UPDATE courses
SET 
    prix = prix * 0.8
WHERE 
    catégorie_id = 6;

-- -- ---------------------------------------------------------------------------------
-- -- Supprimer un cours retiré du catalogue, afin de garder seulement les cours utiles
-- -- ---------------------------------------------------------------------------------

DELETE FROM courses WHERE cours_id = 14;