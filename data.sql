-- utiliser la base de donnée
USE mediatheque;

-- ajouter les categories
INSERT INTO categories (id_categorie, nom) VALUES (1, 'science'),(2, 'histoire'),(3, 'informatique');

-- ajouter les ouvrages
INSERT INTO ouvrages (id_ouvrage, titre, auteur, date_publication) VALUES (1, 'L Alchimiste', 'Paulo Coelho', '1988-01-01'),
(2, 'Le Petit Prince', 'Antoine de Saint-Exupery', '1943-04-06'),
(3, '1984', 'George Orwell', '1949-06-08'),
(4, 'Les Miserables', 'Victor Hugo', '1862-01-01'),
(5, 'L Etranger', 'Albert Camus', '1942-01-01'),
(6, 'Clean Code', 'Robert C Martin', '2008-08-01'),
(7, 'The Pragmatic Programmer', 'Andrew Hunt', '1999-10-20'),
(8, 'Introduction SQL', 'Thomas Connolly', '2014-01-01'),
(9, 'Sapiens', 'Yuval Noah Harari', '2011-01-01'),
(10, 'Histoire du Maroc', 'Abdallah Laroui', '1977-01-01'),
(11, 'Le Cid', 'Pierre Corneille', '1637-01-01'),
(12, 'Candide', 'Voltaire', '1759-01-01'),
(13, 'Germinal', 'Emile Zola', '1885-01-01'),
(14, 'Dom Juan', 'Moliere', '1665-01-01'),
(15, 'Harry Potter', 'J K Rowling', '1997-06-26'),
(16, 'The Hobbit', 'J R R Tolkien', '1937-09-21'),
(17, 'Algorithms', 'Robert Sedgewick', '2011-03-24'),
(18, 'Database System Concepts', 'Abraham Silberschatz', '2019-01-01'),
(19, 'Une histoire du temps', 'Stephen Hawking', '1988-01-01'),
(20, 'Le Rouge et le Noir', 'Stendhal', '1830-11-13');

-- ajouter les adherents
INSERT INTO adherents (id_adherent, nom, prenom, email) VALUES
(1, 'Aouaj', 'Yassine', 'yassine@test.com'),
(2, 'Alaoui', 'Mohamed', 'mohamed@test.com'),
(3, 'Amrani', 'Sara', 'sara@test.com'),
(4, 'Bennani', 'Omar', 'omar@test.com'),
(5, 'Idrissi', 'Salma', 'salma@test.com'),
(6, 'Fassi', 'Karim', 'karim@test.com'),
(7, 'Tazi', 'Nour', 'nour@test.com'),
(8, 'Chraibi', 'Adam', 'adam@test.com'),
(9, 'Mansouri', 'Imane', 'imane@test.com'),
(10, 'Rami', 'Hamza', 'hamza@test.com');

-- associer les ouvrages aux categories
INSERT INTO ouvrage_categories (id_ouvrage, id_categorie) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 2),
(7, 2),
(8, 2),
(9, 3),
(10, 3),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1);

-- ajouter les prets
INSERT INTO prets (id_pret,date_emprunt,date_retour_prevue,date_retour_effective,id_adherent,id_ouvrage) VALUES
(1, '2026-11-01', '2026-11-15', '2026-11-14', 1, 1),
(2, '2026-11-02', '2026-11-16', '2026-11-16', 2, 2),
(3, '2026-11-03', '2026-11-17', '2026-11-20', 3, 3),
(4, '2026-11-04', '2026-11-18', NULL, 4, 4),
(5, '2026-11-05', '2026-11-19', '2026-11-18', 5, 5),
(6, '2026-11-06', '2026-11-20', '2026-11-25', 6, 6),
(7, '2026-11-07', '2026-11-21', NULL, 7, 7),
(8, '2026-11-08', '2026-11-22', '2026-11-21', 8, 8),
(9, '2026-11-09', '2026-11-23', '2026-11-26', 9, 9),
(10, '2026-11-10', '2026-11-24', NULL, 10, 10),
(11, '2026-11-11', '2026-11-25', '2026-11-25', 1, 11),
(12, '2026-11-12', '2026-11-26', '2026-11-29', 2, 12),
(13, '2026-11-13', '2026-11-27', NULL, 3, 13),
(14, '2026-11-14', '2026-11-28', '2026-11-27', 4, 14),
(15, '2026-11-15', '2026-11-29', '2026-12-02', 5, 15);

-- verifier les retards de retour
SELECT * FROM prets WHERE date_retour_effective > date_retour_prevue;

-- afficher les livres retournes
SELECT * FROM prets WHERE date_retour_effective IS NOT NULL;

-- verifier les donnees orphelines dans les prets (adherents)
SELECT prets.id_adherent, adherents.id_adherent FROM prets LEFT JOIN adherents ON prets.id_adherent = adherents.id_adherent WHERE adherents.id_adherent IS NULL;

--verifier les donnees orphelines dans les prets (ouvrages)
SELECT prets.id_ouvrage, ouvrages.id_ouvrage FROM prets LEFT JOIN ouvrages ON prets.id_ouvrage = ouvrages.id_ouvrage WHERE ouvrages.id_ouvrage IS NULL;

-- verifier les donnees orphelines dans ouvrage_categories (categories)
SELECT ouvrage_categories.id_categorie, categories.id_categorie FROM ouvrage_categories LEFT JOIN categories ON ouvrage_categories.id_categorie = categories.id_categorie WHERE categories.id_categorie IS NULL;

-- verifier les donnees orphelines dans ouvrage_categories (ouvrages)
SELECT ouvrage_categories.id_ouvrage, ouvrages.id_ouvrage FROM ouvrage_categories LEFT JOIN ouvrages ON ouvrage_categories.id_ouvrage = ouvrages.id_ouvrage WHERE ouvrages.id_ouvrage IS NULL;
