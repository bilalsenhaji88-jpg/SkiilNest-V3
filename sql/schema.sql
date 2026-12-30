DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest;
USE skillnest;


CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description_ TEXT,
    date_creation DATE NOT NULL DEFAULT (CURRENT_DATE)
);


CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(150) NOT NULL,
    description_courte TEXT NOT NULL,
    formateur VARCHAR(100) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duree_heures DECIMAL(5,2) NOT NULL CHECK (duree_heures > 0),
    prix DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (prix >= 0),
    note DECIMAL(2,1) DEFAULT NULL CHECK (note >= 0 AND note <= 5),
    nbr_inscrits INT NOT NULL DEFAULT 0 CHECK (nbr_inscrits >= 0),
    etat ENUM('publie', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_publication DATE DEFAULT NULL,
    categorie_id INT NOT NULL,
    CONSTRAINT fk_course_category
        FOREIGN KEY (categorie_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


CREATE TABLE users (
    id_users INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('apprenant', 'admin') NOT NULL DEFAULT 'apprenant',
    date_creation   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    
);



CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_user INT NOT NULL,
    id_courses INT NOT NULL,
    enroll_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    progression INT NOT NULL DEFAULT 0 CHECK ( progression BETWEEN 0 AND 100),
    UNIQUE (id_user, id_courses),

    FOREIGN KEY (id_user) REFERENCES users(id_users) ON DELETE CASCADE,
    FOREIGN KEY (id_courses) REFERENCES courses(id_courses) ON DELETE RESTRICT
)






