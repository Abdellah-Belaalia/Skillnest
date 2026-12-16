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