# SkillNest — Base de données E-learning (MySQL 8 & Docker)

Projet individuel de conception, implémentation et interrogation d'une base de données relationnelle pour **SkillNest**, une plateforme de cours en ligne.

---

## 1. Objectifs du projet

- Modéliser une base de données relationnelle (`1:N`) avec **DBML** (`dbdiagram.io`).
- Déployer un serveur **MySQL 8** dans un conteneur **Docker** et le piloter en ligne de commande.
- Implémenter le schéma avec des contraintes d'intégrité strictes (`PK`, `FK`, `UNIQUE`, `NOT NULL`, `DEFAULT`, `CHECK`).
- Alimenter la base, effectuer des opérations **CRUD** sécurisées et tester les contraintes d'intégrité.
- Rédiger des requêtes de **filtrage**, de **tri** et de **statistiques** (`GROUP BY`, `HAVING`, `CASE`).

---

## 2. Structure du dépôt

```text
Skillnest/
├── captures/                # Captures SHOW TABLES / DESCRIBE
├── ERD/                    
│   ├── erd.png              # Export du diagramme ERD (dbdiagram.io)
│   └── ERD_code.text        # Code source de diagram ERD
├── schema.sql               # Création de la base, des tables et des contraintes (DDL)
├── seed.sql                 # Jeu de données initial (catégories et cours)
├── crud.sql                 # Opérations CRUD sécurisées et tests d'erreurs commentés (DML)
├── queries.sql              # Requêtes de recherche, filtres et statistiques (DQL)
└── README.md                # Documentation du projet
```

---

## 3. Architecture & Modélisation (Jour 1)

La base **`skillnest_db`** repose sur deux tables reliées par une relation **One-to-Many (`1:N`)** : une catégorie peut contenir plusieurs cours, et chaque cours appartient à une seule catégorie existante.


### Tables

- **`catégories`**
  - `catégorie_id` (`INT`, `PK`, `AUTO_INCREMENT`)
  - `nom` (`VARCHAR(50)`, `NOT NULL`, `UNIQUE`)
  - `description_catégorie` (`VARCHAR(150)`, `NULL`)
  - `date_creation` (`DATE`, `NOT NULL`, `DEFAULT (CURRENT_DATE)`)

- **`courses`**
  - `cours_id` (`INT`, `PK`, `AUTO_INCREMENT`)
  - `titre` (`VARCHAR(100)`, `NOT NULL`)
  - `cours_description` (`TEXT`, `NOT NULL`)
  - `formateur` (`VARCHAR(100)`, `NOT NULL`)
  - `niveau` (`ENUM('débutant', 'intermédiaire', 'avancé')`, `NOT NULL`)
  - `langue` (`ENUM('fr', 'ar', 'en')`, `NOT NULL`, `DEFAULT 'fr'`)
  - `duree_heure` (`DECIMAL(8,2)`, `NOT NULL`, `CHECK > 0`)
  - `prix` (`DECIMAL(8,2)`, `NOT NULL`, `DEFAULT 0.00`, `CHECK >= 0`)
  - `note_cours` (`DECIMAL(10,2)`, `NULL`, `CHECK >= 0 AND <= 5`)
  - `nombre_inscrit` (`INT`, `NOT NULL`, `DEFAULT 0`, `CHECK >= 0`)
  - `etat` (`ENUM('publie', 'brouillon')`, `NOT NULL`, `DEFAULT 'brouillon'`)
  - `date_publication` (`DATE`, `NULL`)
  - `catégorie_id` (`INT`, `NOT NULL`, `FK` → `catégories.catégorie_id`)

### Contraintes d'intégrité

- **Clé étrangère (`fk_course_catégorie`)** : `ON DELETE RESTRICT`, `ON UPDATE CASCADE`.
- **Contraintes `CHECK`** (actives sous MySQL 8) :
  - `courses_chk_1` : `duree_heure > 0`
  - `courses_chk_2` : `prix >= 0`
  - `courses_chk_3` : `note_cours >= 0 AND note_cours <= 5`
  - `courses_chk_4` : `nombre_inscrit >= 0`

---

## 4. Installation & Exécution avec Docker (Jour 2)

### Prérequis
- [Docker](https://www.docker.com/) installé et démarré.

### 1. Lancer le conteneur MySQL 8

```bash
docker run -d \
  --name skillnest_db \
  -e MYSQL_ROOT_PASSWORD=root \
  -p 3306:3306 \
  mysql:8.0
```

### 2. Exécuter les scripts SQL dans l'ordre

Depuis le dossier du projet (**PowerShell** sur Windows) :

```powershell
Get-Content .\schema.sql  -Raw -Encoding UTF8 | docker exec -i skillnest_db mysql -u root -proot --default-character-set=utf8mb4
Get-Content .\seed.sql    -Raw -Encoding UTF8 | docker exec -i skillnest_db mysql -u root -proot --default-character-set=utf8mb4
Get-Content .\crud.sql    -Raw -Encoding UTF8 | docker exec -i skillnest_db mysql -u root -proot --default-character-set=utf8mb4
Get-Content .\queries.sql -Raw -Encoding UTF8 | docker exec -i skillnest_db mysql -u root -proot --default-character-set=utf8mb4
```

*(L'option `--default-character-set=utf8mb4` assure la bonne prise en charge des accents présents dans les noms et les `ENUM`.)*

### 3. Vérifier la structure de la base

```powershell
docker exec -it skillnest_db mysql -u root -proot --default-character-set=utf8mb4 -e "USE skillnest_db; SHOW TABLES; DESCRIBE catégories; DESCRIBE courses; SHOW CREATE TABLE courses;"
```

---

## 5. Jeu de données & Opérations CRUD (Jour 3)

### `seed.sql`
Contient le jeu de données initial (catégories et 25 cours couvrant les différents niveaux, langues, formateurs, cours gratuits et brouillons).

### `crud.sql`
- Ajout d'un nouveau cours dans une catégorie existante (`INSERT INTO`).
- Publication d'un brouillon avec la date du jour (`CURRENT_DATE`).
- Incrémentation du nombre d'inscrits (`nombre_inscrit = nombre_inscrit + 1`).
- Réduction de 20 % sur les prix d'une catégorie (`prix = prix * 0.8`).
- Suppression ciblée d'un cours (`DELETE`).
- Chaque `UPDATE` et `DELETE` est précédé d'un `SELECT` utilisant la même clause `WHERE`.

### Tests de contraintes documentés (commentés dans `crud.sql`)

| Test tenté | Contrainte déclenchée | Code d'erreur MySQL | Explication |
| :--- | :--- | :--- | :--- |
| Suppression d'une catégorie liée à des cours | `FOREIGN KEY` (`ON DELETE RESTRICT`) | `ERROR 1451` | Impossible de supprimer une ligne parent tant que des cours y font référence. |
| Insertion d'un cours avec `duree_heure = 0.00` | `CHECK` (`courses_chk_1`) | `ERROR 3819` | La durée doit être strictement supérieure à 0. |
| Insertion d'un nom de catégorie déjà existant | `UNIQUE` (`catégories.nom`) | `ERROR 1062` | Deux catégories ne peuvent pas porter le même nom. |

---

## 6. Requêtes de filtrage & Statistiques (Jours 4 & 5)

Le fichier **`queries.sql`** regroupe :

- **Affichage et filtres combinés** (`SELECT`, `WHERE`, `AND`) : catalogue complet, cours publiés, gratuits, niveau `débutant`, langue `fr`.
- **Recherche avancée** :
  - `BETWEEN` pour filtrer une plage de prix (`100` à `300` DH).
  - `LIKE 'Java'` pour rechercher un mot-clé dans le titre.
  - `IN ('ar', 'en')` pour cibler plusieurs langues.
- **Tri et limitation** :
  - `ORDER BY date_publication DESC` (du plus récent au plus ancien).
  - `WHERE note_cours IS NOT NULL ORDER BY note_cours DESC LIMIT 5` (Top 5 des mieux notés).
- **Déduplication et valeurs nulles** :
  - `DISTINCT formateur` pour la liste des formateurs sans doublon.
  - `IS NULL` pour identifier les cours sans note.
- **Agrégations et regroupements** :
  - Statistiques globales avec `COUNT`, `ROUND(AVG(...), 2)`, `MIN`, `MAX`, `SUM` et expressions conditionnelles `CASE WHEN`.
  - Nombre de cours par niveau (`GROUP BY niveau`).
  - Total des inscrits par formateur trié par ordre décroissant (`GROUP BY formateur ORDER BY ... DESC`).
  - Formateurs ayant publié au moins 3 cours (`WHERE etat = 'publie' GROUP BY formateur HAVING COUNT(*) >= 3`).

---

## 7. Auteur

Projet réalisé dans le cadre du sprint SQL / Bases de données relationnelles.