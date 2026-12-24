
USE skillnest;

-- Duplicate enrollment
INSERT INTO enrollments (userID, coursID, progress)
VALUES (2, 1, 50);
-- ERROR 1062 (23000): Duplicate entry '2-1' for key 'enrollments.userID'

-- Invalid progress
INSERT INTO enrollments (userID, coursID, progress)
VALUES (2, 4, 120);
-- ERROR 3819 (HY000): Check constraint 'enrollments_chk_1' is violated.
zz