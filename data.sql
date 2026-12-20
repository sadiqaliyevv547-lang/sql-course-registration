-- =====================================================================
-- data.sql  |  Nümunə məlumatlar (uydurma)  |  PostgreSQL
-- Əvvəlcə schema.sql işlədilməlidir.
-- =====================================================================

-- Fakültələr (4)
INSERT INTO departments (dept_id, dept_name, building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat',       'C korpusu'),
(3, 'İqtisadiyyat',     'B korpusu'),
(4, 'Fizika',           'D korpusu');

-- Müəllimlər (7)
INSERT INTO instructors (instructor_id, full_name, dept_id) VALUES
(1, 'R. Həsənov',   1),
(2, 'N. İsmayılov', 1),
(3, 'L. Əliyeva',   2),
(4, 'K. Babayev',   2),
(5, 'F. Quliyev',   3),
(6, 'S. Rzayeva',   3),
(7, 'T. Nəsirov',   4);

-- Tələbələr (16) — S116 heç bir kursa yazılmayıb
INSERT INTO students (student_id, full_name, email) VALUES
('S101', 'Aysel Məmmədova', 'aysel@uni.edu'),
('S102', 'Tural Kərimov',   'tural@uni.edu'),
('S103', 'Leyla Hüseynova', 'leyla@uni.edu'),
('S104', 'Elvin Əliyev',    'elvin@uni.edu'),
('S105', 'Nigar Quliyeva',  'nigar@uni.edu'),
('S106', 'Murad Hacıyev',   'murad@uni.edu'),
('S107', 'Səbinə Rəhimova', 'sebine@uni.edu'),
('S108', 'Kamran Əsgərov',  'kamran@uni.edu'),
('S109', 'Günel Abbasova',  'gunel@uni.edu'),
('S110', 'Rəşad Mustafayev','resad@uni.edu'),
('S111', 'Fidan Səfərova',  'fidan@uni.edu'),
('S112', 'Orxan Cəfərov',   'orxan@uni.edu'),
('S113', 'Aytən Vəliyeva',  'ayten@uni.edu'),
('S114', 'Emil Qasımov',    'emil@uni.edu'),
('S115', 'Zaur İbrahimov',  'zaur@uni.edu'),
('S116', 'Nərmin Əhmədova', 'nermin@uni.edu');

-- Telefonlar
INSERT INTO student_phones (student_id, phone) VALUES
('S101', '050-111-2233'), ('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'), ('S103', '077-666-7788'),
('S104', '050-123-4567'),
('S105', '055-234-5678'), ('S105', '070-345-6789'),
('S106', '051-456-7890'),
('S107', '077-567-8901'),
('S108', '050-678-9012'), ('S108', '055-789-0123'),
('S109', '070-890-1234'),
('S110', '051-901-2345'),
('S111', '077-012-3456'),
('S112', '050-135-7913'),
('S113', '055-246-8024'),
('S114', '070-357-9135'),
('S115', '051-468-0246'),
('S116', '077-579-1357');

-- Kurslar (10) — PHYS210 kursunun heç bir tələbəsi yoxdur
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
('CS101',   'Proqramlaşdırmaya giriş', 4, 1, 1),
('CS150',   'Veb proqramlaşdırma',     3, 1, 2),
('CS205',   'Verilənlər bazası',       3, 1, 2),
('CS310',   'Alqoritmlər',             4, 1, 1),
('MATH101', 'Riyazi analiz',           4, 2, 4),
('MATH201', 'Xətti cəbr',              3, 2, 3),
('ECON110', 'Mikroiqtisadiyyat',       3, 3, 5),
('ECON220', 'Makroiqtisadiyyat',       3, 3, 6),
('PHYS101', 'Ümumi fizika',            4, 4, 7),
('PHYS210', 'Mexanika',                5, 4, 7);

-- Qeydiyyatlar: Yaz 2026 (9 sətir)
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
('S101', 'MATH101', 'Yaz 2026', 88),
('S102', 'MATH101', 'Yaz 2026', 61),
('S103', 'ECON110', 'Yaz 2026', 82),
('S105', 'CS150',   'Yaz 2026', 90),
('S106', 'CS101',   'Yaz 2026', 48),
('S107', 'ECON110', 'Yaz 2026', 92),
('S109', 'PHYS101', 'Yaz 2026', 70),
('S110', 'MATH201', 'Yaz 2026', 59),
('S114', 'CS101',   'Yaz 2026', 82);

-- Qeydiyyatlar: Payız 2026 (41 sətir)
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
('S101', 'CS101',   'Payız 2026', 91),
('S101', 'MATH201', 'Payız 2026', 78),
('S101', 'CS205',   'Payız 2026', 85),
('S101', 'CS150',   'Payız 2026', 94),
('S102', 'CS101',   'Payız 2026', 65),
('S102', 'CS205',   'Payız 2026', 88),
('S103', 'MATH201', 'Payız 2026', 95),
('S103', 'MATH101', 'Payız 2026', 90),
('S103', 'ECON220', 'Payız 2026', 77),
('S104', 'CS101',   'Payız 2026', 72),
('S104', 'CS205',   'Payız 2026', 80),
('S104', 'CS310',   'Payız 2026', 68),
('S104', 'MATH101', 'Payız 2026', 75),
('S105', 'ECON110', 'Payız 2026', 89),
('S105', 'ECON220', 'Payız 2026', 93),
('S105', 'MATH101', 'Payız 2026', 81),
('S106', 'CS101',   'Payız 2026', 58),
('S106', 'CS150',   'Payız 2026', 70),
('S106', 'PHYS101', 'Payız 2026', 62),
('S107', 'MATH201', 'Payız 2026', 84),
('S107', 'PHYS101', 'Payız 2026', 91),
('S107', 'MATH101', 'Payız 2026', 87),
('S108', 'CS101',   'Payız 2026', 96),
('S108', 'MATH201', 'Payız 2026', 90),
('S108', 'PHYS101', 'Payız 2026', 88),
('S108', 'CS310',   'Payız 2026', 92),
('S108', 'CS205',   'Payız 2026', 97),
('S109', 'ECON110', 'Payız 2026', 74),
('S109', 'ECON220', 'Payız 2026', 69),
('S110', 'CS205',   'Payız 2026', 55),
('S110', 'CS150',   'Payız 2026', 63),
('S111', 'PHYS101', 'Payız 2026', 79),
('S111', 'MATH101', 'Payız 2026', 66),
('S112', 'ECON110', 'Payız 2026', 85),
('S112', 'CS101',   'Payız 2026', 77),
('S113', 'CS310',   'Payız 2026', 83),
('S113', 'CS205',   'Payız 2026', 90),
('S113', 'CS150',   'Payız 2026', 86),
('S114', 'MATH201', 'Payız 2026', 71),
('S115', 'ECON220', 'Payız 2026', 80),
('S115', 'ECON110', 'Payız 2026', 76);
