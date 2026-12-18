-- afficher tous les ouvrages
SELECT*FROM ouvrages;

-- afficher tous les adhérents
SELECT * FROM adherents;

-- liste des prêts détaillés
SELECT adherents.nom, adherents.prenom, ouvrages.titre FROM prets INNER JOIN adherents ON prets.id_adherent = adherents.id_adherent INNER JOIN ouvrages ON prets.id_ouvrage = ouvrages.id_ouvrage

--	afficher les prêts en cours
SELECT * FROM prets WHERE date_retour_effective IS null

-- afficher les prêts en retard
SELECT * FROM prets WHERE date_retour_effective > date_retour_prevue

-- Afficher les ouvrages jamais empruntés
SELECT ouvrages.id_ouvrage , ouvrages.titre FROM ouvrages LEFT JOIN prets ON ouvrages.id_ouvrage = prets.id_ouvrage WHERE prets.id_ouvrage IS null

-- Nombre de prêts par adhérent
SELECT adherents.nom, adherents.prenom, COUNT(*) AS nombre_prets FROM prets INNER JOIN adherents ON prets.id_adherent = adherents.id_adherent GROUP BY adherents.id_adherent, adherents.nom, adherents.prenom

-- Afficher les ouvrages avec leurs catégories
SELECT ouvrages.titre, categories.nom FROM ouvrages INNER JOIN ouvrage_categories ON ouvrages.id_ouvrage = ouvrage_categories.id_ouvrage INNER JOIN categories ON ouvrage_categories.id_categorie = categories.id_categorie

-- Utilise WHERE, ORDER BY et LIMIT pour les listes
SELECT * FROM ouvrages WHERE id_ouvrage > 5 ORDER BY titre ASC LIMIT 5

-- Nombre de prêts par adhérent avec filtre
SELECT id_adherent, COUNT(*) AS nombre_prets FROM prets GROUP BY id_adherent HAVING COUNT(*) > 1

-- Nombre de prêts par ouvrage avec filtre
SELECT ouvrages.titre, COUNT(prets.id_pret) AS nombre_prets FROM ouvrages INNER JOIN prets ON ouvrages.id_ouvrage = prets.id_ouvrage GROUP BY ouvrages.id_ouvrage, ouvrages.titre HAVING COUNT(prets.id_pret) > 1