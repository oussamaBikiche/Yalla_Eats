--Étape 5 — Bonus : les jointures
--[ ] Afficher les plats avec le nom et le type de cuisine de leur restaurant.--
SELECT p.nom AS plat,r.nom AS restaurant ,r.typecuisine AS type_cuisine 
FROM  plats p
INNER JOIN restaurants r ON p.restaurant_id=r.id;


--LEFT JOIN
SELECT p.nom ,r.nom ,r.typecuisine 
FROM restaurants r 
LEFT JOIN plats p ON r.id=p.restaurant_id

;

--[ ] Calculer le prix moyen des plats par restaurant avec son nom.
SELECT r.nom AS restaurant, round(AVG(p.prix),2) AS moyen_prix  
FROM plats p
INNER JOIN restaurants r ON r.id=p.restaurant_id
GROUP BY r.nom ,r.id;

--[ ] Afficher les restaurants sans aucun plat.
SELECT d.nom ,d.typecuisine ,p.nom AS plat_Name
FROM restaurants d 
LEFT JOIN plats p ON p.restaurant_id=d.id
WHERE p.nom IS  NULL
 ; 

 --[ ] Compter les plats par type de cuisine.
 SELECT r.typecuisine AS type_cuisine , COUNT(p.id) AS nmbr_plats
 FROM plats p
 
 INNER JOIN restaurants r ON r.id=p.restaurant_id
 GROUP BY r.typecuisine 
 ;
