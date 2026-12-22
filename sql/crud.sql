
USE skillnest;


INSERT INTO courses (
    titre,
    description,
    formateur,
    prix,
    date_pub,
    category_id,
    niveau,
    heures,
    etat
)
VALUES (
    'HTML Fundamentals',
    'Learn HTML from zero',
    'Fatima Ezzahrae',
    0.00,
    NULL,
    1,
    'Débutant',
    15,
    'brouillon'
);

SELECT *
FROM courses
WHERE titre = 'HTML Fundamentals';

UPDATE courses
SET etat = 'publie',
    date_pub = CURRENT_DATE
WHERE titre = 'HTML Fundamentals';

SELECT *
FROM courses
WHERE id = 1;

UPDATE courses
SET nombre_inscrits = nombre_inscrits + 1
WHERE id = 1;


SELECT *
FROM courses
WHERE category_id = 1;

UPDATE courses
SET prix = prix * 0.80
WHERE category_id = 1;

SELECT *
FROM courses
WHERE titre = 'HTML Fundamentals';

DELETE FROM courses
WHERE titre = 'HTML Fundamentals';
