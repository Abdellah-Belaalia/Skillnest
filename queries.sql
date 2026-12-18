USE skillnest_db;

-- -- 
-- -- day 4
-- -- 

-- -- ---------------------------
-- -- Afficher tout le catalogue
-- -- ---------------------------

SELECT * FROM courses;

-- -- ------------------------------------------
-- -- Afficher le titre, le formateur et le prix
-- -- ------------------------------------------

SELECT titre, formateur, prix FROM courses;

-- -- --------------------------
-- -- Afficher les cours publiés
-- -- --------------------------

SELECT * FROM courses WHERE etat = 'publie';

-- -- ---------------------------
-- -- Afficher les cours gratuits
-- -- ---------------------------

SELECT * FROM courses WHERE prix = 0.00;

-- -- ---------------------------
-- -- Afficher les cours débutant
-- -- ---------------------------

SELECT * FROM courses WHERE niveau = "débutant";

-- -- ------------------------------
-- -- Afficher les cours on français
-- -- ------------------------------

SELECT * FROM courses WHERE langue = 'fr';

-- -- -------------------------------------------------------------
-- -- Afficher les cours publiés, gratuits, débutant et en français
-- -- -------------------------------------------------------------

SELECT * FROM courses WHERE etat = 'publie' AND prix = 0.00 AND niveau = "débutant" AND langue = 'fr';


-- -- 
-- -- 3
-- -- 


-- -- 
-- -- les cours entre 100 et 300 DH,
-- -- 

SELECT * FROM courses WHERE prix BETWEEN 100 AND 300;

-- -- 
-- -- le titre contient « JavaScript »
-- -- 

SELECT * FROM courses WHERE titre LIKE 'Java%';

-- -- 
-- -- les cours en arabe ou en anglais
-- -- 

SELECT * FROM courses WHERE langue IN ('ar', 'en');

-- -- -------------------------------------------------------------------------------------------------------------
-- -- Voir les cours entre 100 et 300 DH, ceux dont le titre contient « JavaScript » et ceux en arabe ou en anglais
-- -- -------------------------------------------------------------------------------------------------------------

SELECT * FROM courses WHERE prix BETWEEN 100 AND 300 AND titre LIKE 'Java%' AND langue IN ('ar', 'en');


-- -- 
-- -- 4 
-- -- 

-- -- 
-- -- les cours du plus récent au plus ancien
-- -- 

SELECT * FROM courses WHERE date_publication IS NOT NULL ORDER BY date_publication DESC;

-- -- 
-- -- le Top 5 des mieux notée
-- -- 

SELECT * FROM courses WHERE note_cours IS NOT NULL ORDER BY note_cours DESC LIMIT 5;

-- -- ----------------------------------------------------------------------------------------------------------------------------
-- -- Voir les cours du plus récent au plus ancien et le Top 5 des mieux notés, afin de découvrir les meilleurs (ORDER BY, LIMIT).
-- -- ----------------------------------------------------------------------------------------------------------------------------

SELECT * FROM courses WHERE note_cours IS NOT NULL ORDER BY date_publication DESC, note_cours DESC LIMIT 5;

-- -- 
-- -- 5
-- -- 

-- -- 
-- -- la liste des formateurs sans doublon
-- -- 

SELECT DISTINCT formateur FROM courses;

-- -- 
-- -- les cours sans note
-- -- 

SELECT * FROM courses WHERE note_cours IS NULL;

-- -- ----------------------------------------------------------------------------------------------------------------------
-- --  Afficher la liste des formateurs sans doublon et les cours sans note, afin de suivre le catalogue (DISTINCT, IS NULL)
-- -- ----------------------------------------------------------------------------------------------------------------------

SELECT DISTINCT formateur, titre, catégorie_id FROM courses WHERE note_cours IS NULL;

-- -- 
-- -- Jour 5
-- -- 

-- -- 
-- -- 1
-- -- 

-- -- ---------------------------
-- -- le nombre de cours publiés
-- -- ---------------------------

SELECT COUNT(CASE WHEN etat = 'publie' THEN 1 END) AS cours_publie,

-- -- --------------------------------------------------------
-- -- le prix moyen des cours payants (arrondi à 2 décimales)
-- -- --------------------------------------------------------

ROUND(AVG(CASE WHEN prix > 0 THEN prix END), 2) AS prix_moyen,

-- -- -----------------------------------
-- -- le prix le plus haut et le plus bas
-- --------------------------------------

MAX(prix) AS prix_MAX, MIN(CASE WHEN prix > 0 THEN prix END) AS prix_MIN,

-- -- --------------------------------------------------------------------------
-- -- le total des inscrits et le chiffre d'affaires théorique (prix × inscrits)
-- -- --------------------------------------------------------------------------

SUM(nombre_inscrit) AS total_inscrit, SUM(nombre_inscrit * prix) AS chiffre_affaire FROM courses;

-- -- 
-- -- 2
-- -- 

-- -- ------------------------------
-- -- le nombre de cours par niveau
-- -- ------------------------------

SELECT niveau, COUNT(*) AS nombre_cours FROM courses GROUP BY niveau;

-- -- -- --------------------------------------------------
-- -- -- les inscrits par formateur du plus au moins suivi
-- -- -- --------------------------------------------------

SELECT formateur, SUM(nombre_inscrit) AS total_inscrit FROM courses GROUP BY formateur ORDER BY total_inscrit DESC;

-- -- -- ---------------------------------------------
-- -- -- les formateurs ayant publié au moins 3 cours,
-- -- -- ---------------------------------------------

SELECT formateur, COUNT(*) AS total_cours FROM courses WHERE etat = 'publie' GROUP BY formateur HAVING COUNT(*) >= 3;
