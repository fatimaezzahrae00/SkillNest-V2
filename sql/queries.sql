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