-- day 3
-- ----------------------------------------------
-- Insérer 6 catégories
-- ----------------------------------------------
USE skillnest_db;

INSERT INTO catégories (
    nom, description_catégorie
    )
VALUES
    (
        'Web Development',
        'Front-end, back-end and full-stack web technologies.'
    ),
    (
        'Data',
        'SQL, analytics, Python and machine learning.'
    ),
    (
        'Design',
        'UI, UX, prototyping and visual design.'
    ),
    (
        'Marketing',
        'Digital marketing, SEO, social media and advertising.'
    ),
    (
        'Languages',
        'Professional and everyday language learning.'
    ),
    (
        'Cybersecurity',
        'Security basics, networks and ethical hacking.'
    );

    -- INSERT INTO courses (titre, cours_description, formateur, niveau, langue)