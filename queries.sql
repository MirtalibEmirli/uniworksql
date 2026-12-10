-- Sorğular
-- schema.sql və data.sql işlədildikdən sonra bu faylı işlətmək lazımdır.


-- Q1: Bütün tələbələri ada görə sırala (A -> Z).
SELECT student_id,
       first_name,
       last_name,
       email
FROM students
ORDER BY first_name, last_name;


-- Q2: Krediti 4 və daha çox olan kurslar.
SELECT course_code,
       title,
       credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;


-- Q3: Adı "A" hərfi ilə başlayan tələbələr.
SELECT student_id,
       first_name,
       last_name
FROM students
WHERE first_name LIKE 'A%'
ORDER BY first_name;


-- Q4: Bütün qeydiyyatları tələbə adı, kurs adı, semestr və qiymətlə göstər.
SELECT s.first_name,
       s.last_name,
       c.title AS kurs,
       e.semester,
       e.grade
FROM enrollments e
JOIN students s ON s.student_id  = e.student_id
JOIN courses  c ON c.course_code = e.course_code
ORDER BY e.semester, s.last_name, c.title;


-- Q5: Hər kurs müəllimin və fakültənin adı ilə birlikdə.
-- LEFT JOIN götürmüşəm, çünki LIT220-nin müəllimi hələ təyin olunmayıb;
-- INNER JOIN olsaydı həmin kurs siyahıdan düşərdi.
SELECT c.course_code,
       c.title,
       c.credits,
       i.full_name AS muellim,
       d.dept_name AS fakulte
FROM courses c
JOIN departments d ON d.dept_id = c.dept_id
LEFT JOIN instructors i ON i.instructor_id = c.instructor_id
ORDER BY d.dept_name, c.course_code;


-- Q6: Hər kursdakı tələbə sayı, 0 tələbəsi olan kurslar da daxil olmaqla.
-- COUNT(e.student_id) yazmaq vacibdir — COUNT(*) olsaydı boş kurslar üçün
-- 1 qaytarardı.
SELECT c.course_code,
       c.title,
       COUNT(e.student_id) AS telebe_sayi
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
ORDER BY telebe_sayi DESC, c.course_code;


-- Q7: Yalnız ən azı 3 tələbəsi olan kursların orta qiyməti.
SELECT c.course_code,
       c.title,
       COUNT(e.student_id)   AS telebe_sayi,
       ROUND(AVG(e.grade), 2) AS orta_qiymet
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(e.student_id) >= 3
ORDER BY orta_qiymet DESC;


-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələr.
SELECT s.student_id,
       s.first_name,
       s.last_name,
       COUNT(*) AS kurs_sayi
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(*) > 3
ORDER BY kurs_sayi DESC;


-- Q9: Orta qiyməti bütün qiymətlərin ortasından yüksək olan tələbələr.
-- Alt sorğu ümumi ortanı hesablayır, xarici sorğu isə hər tələbənin
-- ortasını onunla müqayisə edir.
SELECT s.student_id,
       s.first_name,
       s.last_name,
       ROUND(AVG(e.grade), 2) AS orta_qiymet
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY orta_qiymet DESC;


-- Q10: Hər tələbənin Payız 2026-da götürdüyü ümumi kredit, çoxdan aza.
SELECT s.student_id,
       s.first_name,
       s.last_name,
       SUM(c.credits) AS umumi_kredit
FROM students s
JOIN enrollments e ON e.student_id  = s.student_id
JOIN courses     c ON c.course_code = e.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY umumi_kredit DESC;


-- Q11: Qiymət səhv daxil edilib.
-- Elvin Əliyevin (S104) CS101 qiyməti 48 yazılıb, əslində 58-dir.
UPDATE enrollments
SET grade = 58
WHERE student_id  = 'S104'
  AND course_code = 'CS101'
  AND semester    = 'Payız 2026';

-- yoxlama
SELECT student_id, course_code, semester, grade
FROM enrollments
WHERE student_id = 'S104' AND course_code = 'CS101';


-- Q12: Tələbə kursdan çıxır.
-- Vüqar Ağayev (S114) Payız 2026-da CS101-dən imtina edir.
DELETE FROM enrollments
WHERE student_id  = 'S114'
  AND course_code = 'CS101'
  AND semester    = 'Payız 2026';

-- yoxlama: silindikdən sonra S114-ün qeydiyyat sayı 0 olmalıdır
SELECT s.student_id,
       s.first_name,
       s.last_name,
       COUNT(e.course_code) AS qalan_qeydiyyat
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.student_id
WHERE s.student_id = 'S114'
GROUP BY s.student_id, s.first_name, s.last_name;
