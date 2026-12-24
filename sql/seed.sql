
use skillnest;

INSERT INTO category (nom) VALUES
('developpement'),
('Marekting'),
('AI'),
('MobileAnalytics'),
('Science'),
('Architecture');




INSERT INTO courses
(titre, description, formateur, langue, niveau, heures, note, prix, etat, nombre_inscrits, date_pub, category_id)
VALUES

('HTML & CSS Basics', 'Learn HTML and CSS from zero', 'Sara Ali', 'fr', 'Débutant', 15, NULL, 0.0, 'publie', 120, '2026-02-15', 1),

('JavaScript Advanced', 'Master JavaScript programming', 'Omar Amrani', 'en', 'avancé', 25, 4.8, 150.0, 'publie', 85, '2026-02-15', 1),

('Python Fundamentals', 'Introduction to Python programming', 'Fatima Karim', 'ar', 'Débutant', 20, 4.2, 0.0, 'publie', 200, '2026-03-10', 1),

('PHP and MySQL', 'Backend development with PHP and MySQL', 'Youssef Benali', 'fr', 'Intermédiaire', 30, 4.6, 200.0, 'publie', 65, '2026-04-12', 1),

('React JS', 'Build modern web applications with React', 'Sara Ali', 'en', 'Intermédiaire', 28, 4.7, 250.0, 'publie', 90, '2026-05-15', 1),

('Introduction to AI', 'Discover artificial intelligence', 'Ahmed Said', 'fr', 'Débutant', 12, 4.3, 0.0, 'publie', 150, '2026-01-12', 3),

('Machine Learning', 'Learn machine learning algorithms', 'Fatima Karim', 'en', 'avancé', 40, 4.9, 300.0, 'publie', 70, '2026-02-20', 3),

('Deep Learning', 'Neural networks and deep learning', 'Omar Amrani', 'en', 'avancé', 35, 4.8, 350.0, 'publie', 55, '2026-03-18', 3),

('AI with Python', 'Build AI projects using Python', 'Nadia Saidi', 'fr', 'Intermédiaire', 25, 4.5, 200.0, 'publie', 80, '2026-04-20', 3),

('Data Analysis', 'Analyze data using Python', 'Ahmed Said', 'en', 'Intermédiaire', 22, 4.6, 180.0, 'publie', 100, '2026-01-20', 5),

('Statistics Basics', 'Introduction to statistics', 'Nadia Saidi', 'fr', 'Débutant', 15, 4.1, 0.0, 'publie', 130, '2026-02-25', 5),

('Scientific Research', 'Methods of scientific research', 'Karim Bennis', 'ar', 'avancé', 30, 4.4, 220.0, 'publie', 40, '2026-03-22', 5),

('Mobile App Development', 'Create mobile applications', 'Youssef Benali', 'fr', 'Débutant', 25, 4.3, 250.0, 'publie', 75, '2026-01-15', 4),

('Flutter Complete Course', 'Build apps using Flutter', 'Sara Ali', 'en', 'Intermédiaire', 35, 4.7, 300.0, 'publie', 60, '2026-02-18', 4),

('Android Development', 'Develop Android applications', 'Omar Amrani', 'fr', 'avancé', 40, 4.5, 280.0, 'publie', 50, '2026-03-25', 4),

('iOS Development', 'Create applications for iPhone', 'Nadia Saidi', 'en', 'avancé', 38, 4.8, 350.0, 'publie', 45, '2026-04-28', 4),

('Digital Marketing', 'Introduction to digital marketing', 'Karim Bennis', 'fr', 'Débutant', 12, 4.2, 0.0, 'publie', 180, '2026-01-22', 2),

('SEO Masterclass', 'Improve website search ranking', 'Fatima Karim', 'en', 'Intermédiaire', 18, 4.6, 150.0, 'publie', 95, '2026-02-28', 2),

('Social Media Strategy', 'Manage social media campaigns', 'Ahmed Said', 'ar', 'avancé', 20, 4.4, 180.0, 'publie', 70, '2026-03-30', 2),

('Content Marketing', 'Create effective marketing content', 'Karim Bennis', 'fr', 'Intermédiaire', 16, 4.5, 200.0, 'publie', 65, '2026-04-30', 2),

('Architecture Fundamentals', 'Introduction to architecture', 'Nadia Saidi', 'fr', 'Débutant', 20, 4.3, 190.0, 'publie', 55, '2026-01-25', 6),

('AutoCAD Professional', 'Learn professional AutoCAD', 'Youssef Benali', 'en', 'Intermédiaire', 30, 4.7, 250.0, 'publie', 48, '2026-02-26', 6),

('3D Architecture Design', 'Create 3D architectural projects', 'Sara Ali', 'fr', 'avancé', 35, 4.5, 320.0, 'brouillon', 0, NULL, 6),

('Advanced AI Projects', 'Build advanced AI applications', 'Ahmed Said', 'en', 'avancé', 45, 4.8, 400.0, 'brouillon', 0, NULL, 3),

('Mobile UX Design', 'Design mobile user experiences', 'Omar Amrani', 'ar', 'Intermédiaire', 20, 4.2, 0.0, 'brouillon', 0, NULL, 4);
 



 INSERT INTO lessons (coursID, titre, position, duration) VALUES
--  (Course 1)
(1, 'Introduction to HTML', 1, 20),
(1, 'CSS Fundamentals', 2, 25),
(1, 'Building Your First Website', 3, 30),

-- (Course 2)
(2, 'Advanced JavaScript Concepts', 1, 30),
(2, 'DOM Manipulation', 2, 25),
(2, 'Async JavaScript', 3, 35),

--  (Course 3)
(3, 'Python Introduction', 1, 20),
(3, 'Variables and Data Types', 2, 25),
(3, 'Functions and Loops', 3, 30),

--  (Course 4)
(4, 'Introduction to PHP', 1, 20),
(4, 'Connecting PHP to MySQL', 2, 30),
(4, 'CRUD with PHP and MySQL', 3, 35),

--  (Course 5)
(5, 'Introduction to React', 1, 20),
(5, 'Components and Props', 2, 25),
(5, 'React Hooks', 3, 30),

--  (Course 6)
(6, 'What is Artificial Intelligence?', 1, 20),
(6, 'Introduction to Machine Learning', 2, 30),
(6, 'AI Applications', 3, 25);


INSERT INTO users (nom, email, password, role) VALUES
('Admin SkillNest', 'admin@skillnest.com', 'TEMP_HASH_ADMIN', 'admin'),
('Sara Ali', 'sara@gmail.com', 'TEMP_HASH_SARA', 'apprenant'),
('Omar Amrani', 'omar@gmail.com', 'TEMP_HASH_OMAR', 'apprenant'),
('Fatima Karim', 'fatima@gmail.com', 'TEMP_HASH_FATIMA', 'apprenant'),
('Youssef Benali', 'youssef@gmail.com', 'TEMP_HASH_YOUSSEF', 'apprenant'),
('Nadia Saidi', 'nadia@gmail.com', 'TEMP_HASH_NADIA', 'apprenant'),
('Ahmed Said', 'ahmed@gmail.com', 'TEMP_HASH_AHMED', 'apprenant'),
('Karim Bennis', 'karim@gmail.com', 'TEMP_HASH_KARIM', 'apprenant'),
('Lina Amrani', 'lina@gmail.com', 'TEMP_HASH_LINA', 'apprenant');

INSERT INTO enrollments (userID, coursID, progress) VALUES
(2, 1, 0),
(2, 2, 25),
(2, 3, 50),

(3, 1, 100),
(3, 2, 75),
(3, 4, 30),

(4, 1, 50),
(4, 3, 100),
(4, 5, 20),

(5, 2, 40),
(5, 4, 80),
(5, 6, 0),

(6, 1, 90),
(6, 5, 60),

(7, 3, 35),
(7, 6, 100),

(8, 2, 10),
(8, 4, 50),

(9, 5, 75),
(9, 6, 25);