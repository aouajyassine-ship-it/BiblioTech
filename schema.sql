CREATE DATABASE mediatheque;
USE mediatheque;

CREATE TABLE adherents(
    id_adherent int primary key,
    nom varchar(100) not null,
    prenom varchar(100) not null,
    email varchar(150) unique
);
CREATE TABLE ouvrages(
    id_ouvrage int primary key,
    titre varchar(100) not null,
    auteur varchar(100) not null,
    date_publication date not null 
);
CREATE TABLE categories(
    id_categorie int primary key,
    nom varchar(100) not null
);
CREATE TABLE prets(
    id_pret int primary key,
    date_emprunt date not null,
    date_retour_prevue date not null,
    date_retour_effective DATE,
    id_adherent int not null,
    id_ouvrage int not null,
    Foreign key(id_adherent) references adherents(id_adherent) ON DELETE RESTRICT,
    Foreign key(id_ouvrage) references ouvrages(id_ouvrage)
    ON DELETE RESTRICT
);
CREATE TABLE ouvrage_categories(
    id_ouvrage int not null,
    id_categorie int not null,
    PRIMARY KEY (id_ouvrage, id_categorie),
    Foreign key(id_ouvrage) references ouvrages(id_ouvrage) ON DELETE CASCADE, 
    Foreign key(id_categorie) references categories(id_categorie) ON DELETE CASCADE
);

insert into categories(id_categorie,nom) values (1,'science'),(2,'histoire'),(3,'informatique')

-- select*from categories 

insert into ouvrages(id_ouvrage,titre,auteur,date_publication) values (1,'L Alchimiste','Paulo Coelho','1988-01-01'),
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

-- select * from ouvrages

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

-- select*from adherents 