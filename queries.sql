-- =====================================================================
-- queries.sql  |  PostgreSQL
-- Əvvəlcə schema.sql, sonra data.sql işlədilməlidir.
-- =====================================================================

-- Q1: Bütün tələbələri ada görə sırala (A -> Z).
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstər.
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adı 'A' hərfi ilə başlayan tələbələri tap (başqa hərf üçün 'A%' dəyişdirin).
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%'
ORDER BY full_name;

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə göstər.
SELECT s.full_name AS tələbə, c.title AS kurs, e.semester, e.grade
FROM enrollments e
JOIN students s ON s.student_id  = e.student_id
JOIN courses  c ON c.course_code = e.course_code
ORDER BY e.semester, s.full_name, c.title;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstər.
SELECT c.course_code, c.title, i.full_name AS müəllim, d.dept_name AS fakültə
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id       = c.dept_id
ORDER BY d.dept_name, c.course_code;

-- Q6: Hər kursdakı tələbələrin sayını göstər (0 tələbəsi olan kurslar daxil).
SELECT c.course_code, c.title, COUNT(e.student_id) AS tələbə_sayı
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
ORDER BY tələbə_sayı DESC, c.course_code;

-- Q7: Hər kursun orta qiymətini göstər (yalnız ən azı 3 tələbəsi olan kurslar).
SELECT c.course_code, c.title,
       COUNT(e.student_id)         AS tələbə_sayı,
       ROUND(AVG(e.grade), 2)      AS orta_qiymət
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(e.student_id) >= 3
ORDER BY orta_qiymət DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tap.
SELECT s.student_id, s.full_name, COUNT(*) AS kurs_sayı
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3
ORDER BY kurs_sayı DESC, s.full_name;

-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tap (alt sorğu).
SELECT s.student_id, s.full_name, ROUND(AVG(e.grade), 2) AS orta_qiymət
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY orta_qiymət DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstər.
SELECT s.student_id, s.full_name, SUM(c.credits) AS ümumi_kredit
FROM enrollments e
JOIN students s ON s.student_id  = e.student_id
JOIN courses  c ON c.course_code = e.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
ORDER BY ümumi_kredit DESC, s.full_name;

-- Q11: UPDATE: Tural Kərimovun (S102) CS101 kursundakı Payız 2026 qiyməti səhv daxil edilib (65 -> 68).
UPDATE enrollments
SET grade = 68
WHERE student_id = 'S102' AND course_code = 'CS101' AND semester = 'Payız 2026';

-- Yoxlama:
SELECT student_id, course_code, semester, grade
FROM enrollments
WHERE student_id = 'S102' AND course_code = 'CS101';

-- Q12: DELETE: Rəşad Mustafayev (S110) Payız 2026-da CS150 kursundan çıxır.
DELETE FROM enrollments
WHERE student_id = 'S110' AND course_code = 'CS150' AND semester = 'Payız 2026';

-- Yoxlama (S110-un qalan qeydiyyatları):
SELECT student_id, course_code, semester, grade
FROM enrollments
WHERE student_id = 'S110';
