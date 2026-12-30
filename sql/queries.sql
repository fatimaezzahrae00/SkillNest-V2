USE skillnest;
SELECT * FROM  category;



SELECT titre, formateur,prix from courses;

SELECT * from courses
where niveau = 'Débutant' ;
-- langue='fr'

SELECT * FROM courses
where prix=0;


SELECT * from courses
where titre ='JavaScript' and prix BETWEEN 100 and 300 ;
-- AND langue IN ('ar', 'en');



SELECT * FROM courses ORDER BY date_pub DESC;
-- +----+-----------------+---------------------------+------------------------------------------+--------+---------------+--------+------+--------+-----------+-----------------+------------+-------------+
-- | id | formateur       | titre                     | description                              | langue | niveau        | heures | note | prix   | etat      | nombre_inscrits | date_pub   | category_id |
-- +----+-----------------+---------------------------+------------------------------------------+--------+---------------+--------+------+--------+-----------+-----------------+------------+-------------+
-- | 29 | Fatima Ezzahrae | HTML Fundamentals         | Learn HTML from zero                     | fr     | D�butant      |     15 |  0.0 |   0.00 | publie    |               0 | 2026-12-17 |           1 |
-- | 25 | Omar Amrani     | Mobile UX Design          | Design mobile user experiences           | fr     | Interm�diaire |     20 |  0.0 |   0.00 | publie    |               0 | 2026-12-17 |           4 |
-- |  5 | Sara Ali        | React JS                  | Build modern web applications with React | fr     | Interm�diaire |     28 |  0.0 | 128.00 | publie    |               0 | 2026-05-15 |           1 |
-- | 20 | Karim Bennis    | Content Marketing         | Create effective marketing content       | fr     | Interm�diaire |     16 |  0.0 | 200.00 | publie    |               0 | 2026-04-30 |           2 |
-- | 16 | Nadia Saidi     | iOS Development           | Create applications for iPhone           | fr     | Avanc�        |     38 |  0.0 | 350.00 | publie    |               0 | 2026-04-28 |           4 |
-- |  9 | Nadia Saidi     | AI with Python            | Build AI projects using Python           | fr     | Interm�diaire |     25 |  0.0 | 200.00 | publie    |               1 | 2026-04-20 |           3 |
-- | 24 | Ahmed Said      | Advanced AI Projects      | Build advanced AI applications           | fr     | Avanc�        |     45 |  0.0 | 400.00 | brouillon |               0 | 2026-04-15 |           3 |
-- |  4 | Youssef Benali  | PHP and MySQL             | Backend development with PHP and MySQL   | fr     | Interm�diaire |     30 |  0.0 | 102.40 | publie    |               0 | 2026-04-12 |           1 |
-- | 19 | Ahmed Said      | Social Media Strategy     | Manage social media campaigns            | fr     | Avanc�        |     20 |  0.0 | 180.00 | publie    |               0 | 2026-03-30 |           2 |
-- | 23 | Sara Ali        | 3D Architecture Design    | Create 3D architectural projects         | fr     | Avanc�        |     35 |  0.0 | 320.00 | brouillon |               0 | 2026-03-28 |           6 |
-- | 15 | Omar Amrani     | Android Development       | Develop Android applications             | fr     | Avanc�        |     40 |  0.0 | 280.00 | publie    |               0 | 2026-03-25 |           4 |
-- | 12 | Karim Bennis    | Scientific Research       | Methods of scientific research           | fr     | Avanc�        |     30 |  0.0 | 220.00 | publie    |               0 | 2026-03-22 |           5 |
-- |  8 | Omar Amrani     | Deep Learning             | Neural networks and deep learning        | fr     | Avanc�        |     35 |  0.0 | 350.00 | publie    |               0 | 2026-03-18 |           3 |
-- |  3 | Fatima Karim    | Python Fundamentals       | Introduction to Python programming       | fr     | D�butant      |     20 |  0.0 |   0.00 | publie    |               0 | 2026-03-10 |           1 |
-- | 18 | Fatima Karim    | SEO Masterclass           | Improve website search ranking           | fr     | Interm�diaire |     18 |  0.0 | 150.00 | publie    |               0 | 2026-02-28 |           2 |
-- | 22 | Youssef Benali  | AutoCAD Professional      | Learn professional AutoCAD               | fr     | Interm�diaire |     30 |  0.0 | 250.00 | publie    |               0 | 2026-02-26 |           6 |
-- | 11 | Nadia Saidi     | Statistics Basics         | Introduction to statistics               | fr     | D�butant      |     15 |  0.0 |   0.00 | publie    |               0 | 2026-02-25 |           5 |
-- |  7 | Fatima Karim    | Machine Learning          | Learn machine learning algorithms        | fr     | Avanc�        |     40 |  0.0 | 300.00 | publie    |               0 | 2026-02-20 |           3 |
-- | 14 | Sara Ali        | Flutter Complete Course   | Build apps using Flutter                 | fr     | Interm�diaire |     35 |  0.0 | 300.00 | publie    |               0 | 2026-02-18 |           4 |
-- |  1 | Sara Ali        | HTML & CSS Basics         | Learn HTML and CSS from zero             | fr     | D�butant      |     15 |  0.0 |   0.00 | publie    |               3 | 2026-02-15 |           1 |
-- | 21 | Nadia Saidi     | Architecture Fundamentals | Introduction to architecture             | fr     | D�butant      |     20 |  0.0 | 190.00 | publie    |               0 | 2026-01-25 |           6 |
-- | 17 | Karim Bennis    | Digital Marketing         | Introduction to digital marketing        | fr     | D�butant      |     12 |  0.0 |   0.00 | publie    |               0 | 2026-01-22 |           2 |
-- | 10 | Ahmed Said      | Data Analysis             | Analyze data using Python                | fr     | Interm�diaire |     22 |  0.0 | 144.00 | publie    |               0 | 2026-01-20 |           5 |
-- | 13 | Youssef Benali  | Mobile App Development    | Create mobile applications               | fr     | D�butant      |     25 |  0.0 | 250.00 | publie    |               0 | 2026-01-15 |           4 |
-- |  6 | Ahmed Said      | Introduction to AI        | Discover artificial intelligence         | fr     | D�butant      |     12 |  0.0 |   0.00 | publie    |               0 | 2026-01-12 |           3 |
-- +----+-----------------+---------------------------+------------------------------------------+--------+---------------+--------+------+--------+-----------+-----------------+------------+-------------+


SELECT * FROM courses ORDER BY note DESC LIMIT 5;

-- +----+----------------+---------------------+------------------------------------------+--------+---------------+--------+------+--------+--------+-----------------+------------+-------------+
-- | id | formateur      | titre               | description                              | langue | niveau        | heures | note | prix   | etat   | nombre_inscrits | date_pub   | category_id |
-- +----+----------------+---------------------+------------------------------------------+--------+---------------+--------+------+--------+--------+-----------------+------------+-------------+
-- |  1 | Sara Ali       | HTML & CSS Basics   | Learn HTML and CSS from zero             | fr     | D�butant      |     15 |  0.0 |   0.00 | publie |               3 | 2026-02-15 |           1 |
-- |  3 | Fatima Karim   | Python Fundamentals | Introduction to Python programming       | fr     | D�butant      |     20 |  0.0 |   0.00 | publie |               0 | 2026-03-10 |           1 |
-- |  4 | Youssef Benali | PHP and MySQL       | Backend development with PHP and MySQL   | fr     | Interm�diaire |     30 |  0.0 | 102.40 | publie |               0 | 2026-04-12 |           1 |
-- |  5 | Sara Ali       | React JS            | Build modern web applications with React | fr     | Interm�diaire |     28 |  0.0 | 128.00 | publie |               0 | 2026-05-15 |           1 |
-- |  6 | Ahmed Said     | Introduction to AI  | Discover artificial intelligence         | fr     | D�butant      |     12 |  0.0 |   0.00 | publie |               0 | 2026-01-12 |           3 |
-- +----+----------------+---------------------+----------------------------

SELECT DISTINCT formateur FROM courses ;
-- +-----------------+
-- | formateur       |
-- +-----------------+
-- | Sara Ali        |
-- | Fatima Karim    |
-- | Youssef Benali  |
-- | Ahmed Said      |
-- | Omar Amrani     |
-- | Nadia Saidi     |
-- | Karim Bennis    |
-- | Fatima Ezzahrae |
-- +-----------------+
SELECT * FROM courses WHERE note is null;


-- +----+-----------+-------------------+------------------------------+--------+----------+--------+------+------+--------+-----------------+------------+-------------+
-- | id | formateur | titre             | description                  | langue | niveau   | heures | note | prix | etat   | nombre_inscrits | date_pub   | category_id |
-- +----+-----------+-------------------+------------------------------+--------+----------+--------+------+------+--------+-----------------+------------+-------------+
-- |  1 | Sara Ali  | HTML & CSS Basics | Learn HTML and CSS from zero | fr     | D�butant |     15 | NULL | 0.00 | publie |             120 | 2026-02-15 |           1 |
-- +----+-----------+-------------------+------------------------------+--------+----------+--------+------+------+--------+-----------------+------------+-------------+
  



select count() from courses where etat = 'publie';
-- +----------+
-- | COUNT(*) |
-- +----------+
-- |       22 |
-- +----------+

select avg(prix) from courses;

-- +------------+
-- | avg(prix)  |
-- +------------+
-- | 188.800000 |
-- +------------+

select round (avg(prix), 2) from courses  where prix > 0;

-- +---------------------+
-- | round (avg(prix),2) |
-- +---------------------+
-- |              248.42 |
-- +---------------------+

select min('prix'), max('prix') from courses;
-- +-------------+-------------+
-- | MIN(`prix`) | MAX(`prix`) |
-- +-------------+-------------+
-- |        0.00 |      400.00 |
-- +-------------+-------------+


SELECT formateur, COUNT(*) AS nb_cours
FROM courses
WHERE etat = 'publie'
GROUP BY formateur
HAVING COUNT(*) >= 3;

-- +----------------+----------+
-- | formateur      | nb_cours |
-- +----------------+----------+
-- | Sara Ali       |        3 |
-- | Omar Amrani    |        3 |
-- | Fatima Karim   |        3 |
-- | Youssef Benali |        3 |
-- | Ahmed Said     |        3 |
-- | Nadia Saidi    |        4 |
-- | Karim Bennis   |        3 |
-- +----------------+----------+
    -- skillnest-v2


SELECT cat.nom as category , c.titre FROM courses c INNER JOIN category cat ON c.category_id=cat.id;

-- +-----------------+---------------------------+
-- | category        | titre                     |
-- +-----------------+---------------------------+
-- | AI              | Introduction to AI        |
-- | AI              | Machine Learning          |
-- | AI              | Deep Learning             |
-- | AI              | AI with Python            |
-- | AI              | Advanced AI Projects      |
-- | Architecture    | Architecture Fundamentals |
-- | Architecture    | AutoCAD Professional      |
-- | Architecture    | 3D Architecture Design    |
-- | developpement   | HTML & CSS Basics         |
-- | developpement   | JavaScript Advanced       |
-- | developpement   | Python Fundamentals       |
-- | developpement   | PHP and MySQL             |
-- | developpement   | React JS                  |
-- | Marekting       | Digital Marketing         |
-- | Marekting       | SEO Masterclass           |
-- | Marekting       | Social Media Strategy     |
-- | Marekting       | Content Marketing         |
-- | MobileAnalytics | Mobile App Development    |
-- | MobileAnalytics | Flutter Complete Course   |
-- | MobileAnalytics | Android Development       |
-- | MobileAnalytics | iOS Development           |
-- | MobileAnalytics | Mobile UX Design          |
-- | Science         | Data Analysis             |
-- | Science         | Statistics Basics         |
-- | Science         | Scientific Research       |
-- +-----------------+---------------------------+

SELECT cat.nom as category , c.titre FROM courses c INNER JOIN category cat ON c.category_id=cat.id WHERE c.etat='publie' ;

-- +-----------------+---------------------------+
-- | category        | titre                     |
-- +-----------------+---------------------------+
-- | developpement   | HTML & CSS Basics         |
-- | developpement   | JavaScript Advanced       |
-- | developpement   | Python Fundamentals       |
-- | developpement   | PHP and MySQL             |
-- | developpement   | React JS                  |
-- | AI              | Introduction to AI        |
-- | AI              | Machine Learning          |
-- | AI              | Deep Learning             |
-- | AI              | AI with Python            |
-- | Science         | Data Analysis             |
-- | Science         | Statistics Basics         |
-- | Science         | Scientific Research       |
-- | MobileAnalytics | Mobile App Development    |
-- | MobileAnalytics | Flutter Complete Course   |
-- | MobileAnalytics | Android Development       |
-- | MobileAnalytics | iOS Development           |
-- | Marekting       | Digital Marketing         |
-- | Marekting       | SEO Masterclass           |
-- | Marekting       | Social Media Strategy     |
-- | Marekting       | Content Marketing         |
-- | Architecture    | Architecture Fundamentals |
-- | Architecture    | AutoCAD Professional      |
-- +-----------------+---------------------------+

 SELECT cat.nom as category , c.titre FROM courses c INNER JOIN category cat ON c.category_id=cat.id WHERE c.etat='publie' ORDER BY c.titre;

--  +-----------------+---------------------------+
-- | category        | titre                     |
-- +-----------------+---------------------------+
-- | AI              | AI with Python            |
-- | MobileAnalytics | Android Development       |
-- | Architecture    | Architecture Fundamentals |
-- | Architecture    | AutoCAD Professional      |
-- | Marekting       | Content Marketing         |
-- | Science         | Data Analysis             |
-- | AI              | Deep Learning             |
-- | Marekting       | Digital Marketing         |
-- | MobileAnalytics | Flutter Complete Course   |
-- | developpement   | HTML & CSS Basics         |
-- | AI              | Introduction to AI        |
-- | MobileAnalytics | iOS Development           |
-- | developpement   | JavaScript Advanced       |
-- | AI              | Machine Learning          |
-- | MobileAnalytics | Mobile App Development    |
-- | developpement   | PHP and MySQL             |
-- | developpement   | Python Fundamentals       |
-- | developpement   | React JS                  |
-- | Science         | Scientific Research       |
-- | Marekting       | SEO Masterclass           |
-- | Marekting       | Social Media Strategy     |
-- | Science         | Statistics Basics         |
-- +-----------------+---------------------------+

SELECT
    u.nom,
    c.titre,
    e.progress
FROM users u
INNER JOIN enrollments e
    ON u.userID = e.userID
INNER JOIN courses c
    ON e.coursID = c.id
WHERE u.userID = 2;

-- ---------+---------------------+----------+
-- | nom      | titre               | progress |
-- +----------+---------------------+----------+
-- | Sara Ali | HTML & CSS Basics   |        0 |
-- | Sara Ali | JavaScript Advanced |       25 |
-- | Sara Ali | Python Fundamentals |       50 |
-- +----------+---------------------+----------+

SELECT
    c.titre,
    COUNT(e.enrollmentID) AS nb_inscrits
FROM courses c
LEFT JOIN enrollments e
    ON c.id = e.coursID
GROUP BY c.id, c.titre;

-- +---------------------------+-------------+
-- | titre                     | nb_inscrits |
-- +---------------------------+-------------+
-- | HTML & CSS Basics         |           4 |
-- | JavaScript Advanced       |           4 |
-- | Python Fundamentals       |           3 |
-- | PHP and MySQL             |           3 |
-- | React JS                  |           3 |
-- | Introduction to AI        |           3 |
-- | Machine Learning          |           0 |
-- | Deep Learning             |           0 |
-- | AI with Python            |           0 |
-- | Data Analysis             |           0 |
-- | Statistics Basics         |           0 |
-- | Scientific Research       |           0 |
-- | Mobile App Development    |           0 |
-- | Flutter Complete Course   |           0 |
-- | Android Development       |           0 |
-- | iOS Development           |           0 |
-- | Digital Marketing         |           0 |
-- | SEO Masterclass           |           0 |
-- | Social Media Strategy     |           0 |
-- | Content Marketing         |           0 |
-- | Architecture Fundamentals |           0 |
-- | AutoCAD Professional      |           0 |
-- | 3D Architecture Design    |           0 |
-- | Advanced AI Projects      |           0 |
-- | Mobile UX Design          |           0 |
-- +---------------------------+-------------+


SELECT
    c.titre,
    COALESCE(SUM(l.duration), 0) AS duree_totale
FROM courses c
LEFT JOIN lessons l
    ON c.id = l.coursID
GROUP BY c.id, c.titre;
-- +---------------------------+--------------+
-- | titre                     | duree_totale |
-- +---------------------------+--------------+
-- | HTML & CSS Basics         |           75 |
-- | JavaScript Advanced       |           90 |
-- | Python Fundamentals       |           75 |
-- | PHP and MySQL             |           85 |
-- | React JS                  |           75 |
-- | Introduction to AI        |           75 |
-- | Machine Learning          |            0 |
-- | Deep Learning             |            0 |
-- | AI with Python            |            0 |
-- | Data Analysis             |            0 |
-- | Statistics Basics         |            0 |
-- | Scientific Research       |            0 |
-- | Mobile App Development    |            0 |
-- | Flutter Complete Course   |            0 |
-- | Android Development       |            0 |
-- | iOS Development           |            0 |
-- | Digital Marketing         |            0 |
-- | SEO Masterclass           |            0 |
-- | Social Media Strategy     |            0 |
-- | Content Marketing         |            0 |
-- | Architecture Fundamentals |            0 |
-- | AutoCAD Professional      |            0 |
-- | 3D Architecture Design    |            0 |
-- | Advanced AI Projects      |            0 |
-- | Mobile UX Design          |            0 |
-- +---------------------------+--------------+


SELECT
    u.nom,
    COUNT(DISTINCT e.coursID) AS nb_cours
FROM users u
INNER JOIN enrollments e
    ON u.userID = e.userID
GROUP BY u.userID, u.nom
HAVING COUNT(DISTINCT e.coursID) >= 2;

-- +----------------+----------+
-- | nom            | nb_cours |
-- +----------------+----------+
-- | Sara Ali       |        3 |
-- | Omar Amrani    |        3 |
-- | Fatima Karim   |        3 |
-- | Youssef Benali |        3 |
-- | Nadia Saidi    |        2 |
-- | Ahmed Said     |        2 |
-- | Karim Bennis   |        2 |
-- | Lina Amrani    |        2 |
-- +----------------+----------+


SELECT c.id, c.titre, c.nombre_inscrits AS ancien_nombre, COUNT(e.enrollmentID) AS nombre_reel FROM courses c 
LEFT JOIN enrollments e 
ON c.id = e.coursID
GROUP BY
c.id,
c.titre,
c.nombre_inscrits;

--     +----+---------------------------+---------------+-------------+
-- | id | titre                     | ancien_nombre | nombre_reel |
-- +----+---------------------------+---------------+-------------+
-- |  1 | HTML & CSS Basics         |           120 |           4 |
-- |  2 | JavaScript Advanced       |            85 |           4 |
-- |  3 | Python Fundamentals       |           200 |           3 |
-- |  4 | PHP and MySQL             |            65 |           3 |
-- |  5 | React JS                  |            90 |           3 |
-- |  6 | Introduction to AI        |           150 |           3 |
-- |  7 | Machine Learning          |            70 |           0 |
-- |  8 | Deep Learning             |            55 |           0 |
-- |  9 | AI with Python            |            80 |           0 |
-- | 10 | Data Analysis             |           100 |           0 |
-- | 11 | Statistics Basics         |           130 |           0 |
-- | 12 | Scientific Research       |            40 |           0 |
-- | 13 | Mobile App Development    |            75 |           0 |
-- | 14 | Flutter Complete Course   |            60 |           0 |
-- | 15 | Android Development       |            50 |           0 |
-- | 16 | iOS Development           |            45 |           0 |
-- | 17 | Digital Marketing         |           180 |           0 |
-- | 18 | SEO Masterclass           |            95 |           0 |
-- | 19 | Social Media Strategy     |            70 |           0 |
-- | 20 | Content Marketing         |            65 |           0 |
-- | 21 | Architecture Fundamentals |            55 |           0 |
-- | 22 | AutoCAD Professional      |            48 |           0 |
-- | 23 | 3D Architecture Design    |             0 |           0 |
-- | 24 | Advanced AI Projects      |             0 |           0 |
-- | 25 | Mobile UX Design          |             0 |           0 |
-- +----+---------------------------+---------------+-------------+