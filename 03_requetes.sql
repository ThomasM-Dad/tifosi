-- Tifosi : requetes de test

USE tifosi;

-- Requete 1 : afficher la liste des noms des focaccias par ordre alphabetique croissant
SELECT nom
FROM focaccia
ORDER BY nom ASC;

-- Resultat attendu :
-- Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia, Paysanne, Raclaccia, Tradizione

-- Resultat obtenu :
-- Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia, Paysanne, Raclaccia, Tradizione

-- Commentaire :
-- Le résultat obtenu est identique.


-- Requete 2 : afficher le nombre total d'ingredients
SELECT COUNT(*) AS nombre_ingredients
FROM ingredient;

-- Resultat attendu :
-- 25

-- Resultat obtenu :
-- 25

-- Commentaire :
-- Le résultat obtenu est identique.


-- Requete 3 : afficher le prix moyen des focaccias
SELECT ROUND(AVG(prix), 2) AS prix_moyen
FROM focaccia;

-- Resultat attendu :
-- 10.38

-- Resultat obtenu :
-- 10.38

-- Commentaire :
-- Le résultat obtenu est identique.

-- Requete 4 : afficher la liste des boissons avec leur marque, triee par nom de boisson
SELECT boisson.nom AS boisson, marque.nom AS marque
FROM boisson
JOIN marque ON marque.id_marque = boisson.id_marque
ORDER BY boisson.nom;

-- Resultat attendu :
-- Capri-sun (Coca-cola)
-- Coca-cola original (Coca-cola)
-- Coca-cola zéro (Coca-cola)
-- Eau de source (Cristalline)
-- Fanta citron (Coca-cola)
-- Fanta orange (Coca-cola)
-- Lipton Peach (Pepsico)
-- Lipton zéro citron (Pepsico)
-- Monster energy ultra blue (Monster)
-- Monster energy ultra gold (Monster)
-- Pepsi (Pepsico)
-- Pepsi Max Zéro (Pepsico)

-- Resultat obtenu :
-- Capri-sun (Coca-cola)
-- Coca-cola original (Coca-cola)
-- Coca-cola zéro (Coca-cola)
-- Eau de source (Cristalline)
-- Fanta citron (Coca-cola)
-- Fanta orange (Coca-cola)
-- Lipton Peach (Pepsico)
-- Lipton zéro citron (Pepsico)
-- Monster energy ultra blue (Monster)
-- Monster energy ultra gold (Monster)
-- Pepsi (Pepsico)
-- Pepsi Max Zéro (Pepsico)

-- Commentaire :
-- Le résultat obtenu est identique.


-- Requete 5 : afficher la liste des ingredients pour une Raclaccia
SELECT ingredient.nom AS ingredient
FROM focaccia
JOIN comprend ON comprend.id_focaccia = focaccia.id_focaccia
JOIN ingredient ON ingredient.id_ingredient = comprend.id_ingredient
WHERE focaccia.nom = 'Raclaccia'
ORDER BY ingredient.nom;

-- Resultat attendu :
-- Ail, Base Tomate, Champignon, Cresson, Parmesan, Poivre, Raclette

-- Resultat obtenu :
-- Ail, Base Tomate, Champignon, Cresson, Parmesan, Poivre, Raclette

-- Commentaire :
-- Le résultat obtenu est identique.


-- Requete 6 : afficher le nom et le nombre d'ingredients pour chaque focaccia
SELECT focaccia.nom AS focaccia, COUNT(comprend.id_ingredient) AS nombre_ingredients
FROM focaccia
JOIN comprend ON comprend.id_focaccia = focaccia.id_focaccia
GROUP BY focaccia.id_focaccia, focaccia.nom
ORDER BY focaccia.nom;

-- Resultat attendu :
-- Américaine 8
-- Emmentalaccia 7
-- Gorgonzollaccia 8
-- Hawaienne 9
-- Mozaccia 10
-- Paysanne 12
-- Raclaccia 7
-- Tradizione 9

-- Resultat obtenu :
-- Américaine 8
-- Emmentalaccia 7
-- Gorgonzollaccia 8
-- Hawaienne 9
-- Mozaccia 10
-- Paysanne 12
-- Raclaccia 7
-- Tradizione 9

-- Commentaire :
-- Le résultat obtenu est identique.

-- Requete 7 : afficher le nom de la focaccia qui a le plus d'ingredients
SELECT focaccia.nom AS focaccia, COUNT(comprend.id_ingredient) AS nombre_ingredients
FROM focaccia
JOIN comprend ON comprend.id_focaccia = focaccia.id_focaccia
GROUP BY focaccia.id_focaccia, focaccia.nom
ORDER BY nombre_ingredients DESC
LIMIT 1;

-- Resultat attendu :
-- Paysanne 12

-- Resultat obtenu :
-- Paysanne 12

-- Commentaire :
-- Le résultat obtenu est identique.


-- Requete 8 : afficher la liste des focaccias qui contiennent de l'ail
SELECT focaccia.nom AS focaccia
FROM focaccia
JOIN comprend ON comprend.id_focaccia = focaccia.id_focaccia
JOIN ingredient ON ingredient.id_ingredient = comprend.id_ingredient
WHERE ingredient.nom = 'Ail'
ORDER BY focaccia.nom;

-- Resultat attendu :
-- Gorgonzollaccia, Mozaccia, Paysanne, Raclaccia

-- Resultat obtenu :
-- Gorgonzollaccia, Mozaccia, Paysanne, Raclaccia

-- Commentaire :
-- Le résultat obtenu est identique.


-- Requete 9 : afficher la liste des ingredients inutilises
SELECT nom AS ingredient
FROM ingredient
WHERE id_ingredient NOT IN (SELECT id_ingredient FROM comprend)
ORDER BY nom;

-- Resultat attendu :
-- Salami, Tomate cerise

-- Resultat obtenu :
-- Salami, Tomate cerise

-- Commentaire :
-- Le résultat obtenu est identique.


-- Requete 10 : afficher la liste des focaccias qui n'ont pas de champignons
SELECT nom AS focaccia
FROM focaccia
WHERE id_focaccia NOT IN (
  SELECT comprend.id_focaccia
  FROM comprend
  JOIN ingredient ON ingredient.id_ingredient = comprend.id_ingredient
  WHERE ingredient.nom = 'Champignon'
)
ORDER BY nom;

-- Resultat attendu :
-- Américaine, Hawaienne

-- Resultat obtenu :
-- Américaine, Hawaienne

-- Commentaire :
-- Le résultat obtenu est identique.