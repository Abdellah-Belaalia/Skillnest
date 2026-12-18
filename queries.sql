USE skillnest_db;

-- day 4
-- -- 
-- -- Afficher tout le catalogue
-- -- 

SELECT * FROM courses;

-- -- 
-- -- Afficher le titre, le formateur et le prix
-- -- 

SELECT titre, formateur, prix FROM courses;

-- -- 
-- -- Afficher les cours publiés
-- -- 

SELECT * FROM courses WHERE etat = 'publie';

-- -- 
-- -- Afficher les cours gratuits
-- -- 

SELECT * FROM courses WHERE prix = 0.00;

-- -- 
-- -- Afficher les cours débutant
-- -- 

SELECT * FROM courses WHERE niveau = "débutant";

-- -- 
-- -- Afficher les cours on français
-- -- 

SELECT * FROM courses WHERE langue = 'fr';

-- -- 
-- -- Afficher les cours publiés, gratuits, débutant et en français
-- -- 

SELECT * FROM courses WHERE etat = 'publie' AND prix = 0.00 AND niveau = "débutant" AND langue = 'fr';

-- -- -------------------------------------------------------------------------------------------------------------
-- -- Voir les cours entre 100 et 300 DH, ceux dont le titre contient « JavaScript » et ceux en arabe ou en anglais
-- -- -------------------------------------------------------------------------------------------------------------

SELECT * FROM courses WHERE prix BETWEEN 100 AND 300 AND titre LIKE 'Java%' AND langue IN ('ar', 'en');

-- -- 
-- -- Voir les cours du plus récent au plus ancien et le Top 5 des mieux notés, afin de découvrir les meilleurs (ORDER BY, LIMIT).
-- -- 

SELECT * FROM courses WHERE note_cours IS NOT NULL ORDER BY date_publication DESC, note_cours DESC LIMIT 5;

-- 
--  Afficher la liste des formateurs sans doublon et les cours sans note, afin de suivre le catalogue (DISTINCT, IS NULL)
-- 

SELECT DISTINCT formateur, titre, catégorie_id FROM courses WHERE note_cours IS NULL;

