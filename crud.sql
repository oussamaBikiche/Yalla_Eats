-- ajouter un plat à un restaurant.
INSERT INTO plats (nom,categorie,prix,temps_preparation,calories,nombre_commandes,date_ajout,restaurant_id)VALUES('Tajine zitoun','Tajine',34,44,560,55,'2026-03-14',2);
SELECT * FROM plats;


--augmenter le nombre de commandes d'un plat de 1.
UPDATE plats SET nombre_commandes=nombre_commandes+1 WHERE nom='Tajine zitoun';
SELECT * FROM plats;

--retirer un plat de la carte.
DELETE FROM plats 
WHERE nom='Tajine zitoun';
SELECT * FROM plats;