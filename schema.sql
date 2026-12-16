CREATE DATABASE yalla_eats;

CREATE TABLE restaurants(
id SERIAL PRIMARY KEY   , 
nom VARCHAR(15) NOT NULL, 
pseudo_gerant VARCHAR(40) NOT NULL, 
typecuisine VARCHAR(100) NOT NULL, 
ouvert BOOLEAN NOT NULL DEFAULT TRUE ,
date_inscription DATE NOT NULL DEFAULT CURRENT_DATE

);

ALTER TABLE restaurants ALTER COLUMN nom TYPE VARCHAR(150);




CREATE TABLE plats (
id  SERIAL PRIMARY KEY ,
nom VARCHAR(150) NOT NULL ,
categorie VARCHAR(100) NOT NULL , 
prix NUMERIC(8,2)  NOT NULL CHECK (prix>0) , 
temps_preparation INT NOT NULL CHECK(temps_preparation>0) ,
calories INT NOT NULL ,
nombre_commandes INT NOT NULL DEFAULT 0 CHECK(nombre_commandes>=0),
date_ajout DATE NOT NULL DEFAULT CURRENT_DATE,
restaurant_id INT NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE

);

