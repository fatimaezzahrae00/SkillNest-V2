DROP DATABASE IF EXISTS skillnest ;
CREATE DATABASE skillnest character set utf8mb4;
USE skillnest;


CREATE TABLE IF NOT EXISTS category (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT DEFAULT NULL,
    created_at DATE DEFAULT (CURRENT_DATE)
);
CREATE TABLE IF NOT EXISTS  courses (
    coursID INT PRIMARY KEY AUTO_INCREMENT,
    formateur VARCHAR(500) NOT NULL,
    titre VARCHAR(200) NOT NULL,
    description VARCHAR(255) DEFAULT NULL,
    langue VARCHAR(48) DEFAULT 'fr' CHECK(langue IN ('fr','ar','en')),
    niveau VARCHAR(48) DEFAULT 'Débutant' CHECK (niveau IN ('Débutant', 'Intermédiaire', 'avancé')),
    heures int DEFAULT 0 CHECK (heures>=0),
    note decimal(2,1) NULL CHECK (note BETWEEN 0.0 AND 5.0),
    prix decimal(6,2) DEFAULT 0 CHECK (prix>=0),
    etat ENUM('brouillon','publie') DEFAULT 'brouillon' NOT NULL,
    nombre_inscrits int DEFAULT 0 NOT NULL CHECK (nombre_inscrits>=0),
    date_pub DATE,
    category_id int not null,
    FOREIGN KEY (category_id) REFERENCES category(id)  
    ON DELETE  RESTRICT                      
    ON UPDATE CASCADE                            

);
CREATE table users (
    userID int PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR (100) not null,
    email VARCHAR (255) not null UNIQUE,
    password VARCHAR (255) not null,
    role VARCHAR(20) not null DEFAULT 'apprenant' CHECK (role IN ('apprenant', 'admin')),
    created_at datetime DEFAULT CURRENT_timestamp
    );
 CREATE table lessons (
    lessonID int PRIMARY KEY AUTO_INCREMENT,
    coursID int not null,
    titre VARCHAR(200) NOT NULL,
    position int not null,
    duration int not null CHECK (duration > 0),
     UNIQUE (coursID, position),
      FOREIGN KEY (coursID)
        REFERENCES courses(coursID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
 );
  CREATE table enrollments (
    enrollmentID int PRIMARY KEY AUTO_INCREMENT,
    userID int not null,
    coursID int not null,
    enrolled_at date DEFAULT (CURRENT_DATE),
    progress int not null DEFAULT 0   CHECK (progress BETWEEN 0 AND 100),
     UNIQUE (userID, coursID),
    FOREIGN KEY (userID)
        REFERENCES users(userID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    FOREIGN KEY (coursID)
        REFERENCES courses(coursID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
  );
