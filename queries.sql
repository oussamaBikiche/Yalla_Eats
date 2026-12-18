--Niveau 1 — Lire

--Afficher tous les plats.
SELECT * FROM plats;


--Afficher le nom et le prix des plats.
SELECT nom,prix FROM plats;

--Afficher les restaurants et leur type de cuisine.
SELECT nom,typecuisine FROM restaurants;

--Afficher les catégories sans doublons.
SELECT DISTINCT categorie FROM plats ;


--Niveau 2 — Filtrer

--[ ] Afficher les desserts.
SELECT * FROM plats WHERE categorie='Dessert';

--[ ] Afficher les plats du restaurant n°2.
SELECT * FROM plats WHERE restaurant_id=2;
SELECT * FROM plats WHERE restaurant_id=1;

--[ ] Afficher les plats nécessitant plus de 45 minutes.
SELECT * FROM plats WHERE  temps_preparation>45;

--[ ] Afficher les plats entre 30 et 80 DH.
SELECT * FROM plats WHERE prix BETWEEN 30 AND 80;

--[ ] Rechercher les plats contenant « kfta » dans leur nom.
--Pattern matching
SELECT * FROM plats WHERE nom ILIKE  '%kfta%';

--[ ] Afficher les Tajines, Couscous et Pastillas en une requête.
SELECT * FROM plats WHERE nom ILIKE '%tajine%' OR nom ILIKE '%couscous%' OR nom ILIKE'%pastilla%';


--[ ] Afficher les restaurants fermés de type healthy

SELECT * FROM restaurants WHERE ouvert=false AND typecuisine='healthy';


--Niveau 3 — Trier et limiter
--[ ] Trier les plats du plus récent au plus ancien.

SELECT * FROM plats 
ORDER BY id DESC;

--[ ] Afficher le Top 5 des plats les plus commandés.
SELECT * FROM plats
ORDER BY nombre_commandes DESC LIMIT 5;

--[ ] Afficher les 3 plats les moins chers.
SELECT * FROM plats 
ORDER BY prix LIMIT 3;

--[ ] Trier par catégorie, puis par nom.

--Par categorie--
SELECT * FROM plats 
WHERE categorie='Tajine';

--Par nom--
SELECT * FROM plats 
WHERE nom='Tajine Agneau Pruneaux';

--[ ] Afficher les 10 derniers plats ajoutés.
SELECT * FROM plats 
ORDER BY id DESC LIMIT 10;


--Niveau 4 — Calculer
--[ ] Compter le nombre total de plats.
--Aggregate Functions--
SELECT COUNT(id)
FROM plats; 

--[ ] Calculer le prix moyen avec 2 décimales.
SELECT AVG(prix) :: NUMERIC(10,2) AS AVERAGE_PRICE
FROM plats;

--[ ] Afficher le prix minimum et maximum.
SELECT MIN(prix) AS minprix
FROM plats;

--[ ] Calculer le nombre total de commandes.
SELECT SUM(nombre_commandes) AS NOMBRE_TOTAL_COMMANDES
FROM plats;

--[ ] Calculer le temps total de préparation en heures.
SELECT SUM(temps_preparation)/60.0 AS TEMPS_EN_HEURES
FROM plats;

--[ ] Compter les plats du restaurant n°1.
SELECT   COUNT(nom) 
FROM plats
WHERE restaurant_id=1;


--Niveau 5 — Regrouper

--[ ] Compter les plats par catégorie.
SELECT Categorie, COUNT(id) AS total_plat FROM plats GROUP BY Categorie ;

--[ ] Calculer les commandes par catégorie, de la plus à la moins commandée.
SELECT Categorie , SUM(nombre_commandes) AS commandes FROM plats GROUP BY Categorie ORDER BY commandes DESC;

--[ ] Afficher les catégories contenant au moins 3 plats.
SELECT Categorie , COUNT(id) AS total_plat FROM plats  GROUP BY Categorie HAVING COUNT(id)>=2;

--[ ] Compter les plats par restaurant.
SELECT restaurant_id,COUNT(*) AS nombre_plats FROM plats GROUP BY restaurant_id ; 





















--[ ] Afficher les restaurants proposant au moins 5 plats.
--[ ] Afficher les restaurants proposant au moins 3 plats.

SELECT restaurant_id , COUNT(*) FROM plats GROUP BY restaurant_id HAVING COUNT(*)>=3;

