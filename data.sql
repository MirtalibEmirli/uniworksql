-- Nümunə məlumatlar
-- Bu faylı schema.sql-dan SONRA işlətmək lazımdır, əks halda cədvəllər yoxdur.
-- Adlar uydurmadır, amma real görünsün deyə seçmişəm.

-- Fakültələr -----------------------------------------------------------
INSERT INTO departments (dept_id, dept_name, building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat',       'C korpusu'),
(3, 'İqtisadiyyat',     'B korpusu'),
(4, 'Filologiya',       'D korpusu'),
(5, 'Fizika',           'E korpusu');


-- Müəllimlər -----------------------------------------------------------
-- Hər müəllim bir fakültəyə bağlıdır.
INSERT INTO instructors (instructor_id, full_name, email, hire_date, dept_id) VALUES
(1, 'Rəşad Həsənov',    'r.hasanov@uni.edu',  '2015-09-01', 1),
(2, 'Nigar İsmayılova', 'n.ismayilova@uni.edu','2018-02-15', 1),
(3, 'Leyla Əliyeva',    'l.aliyeva@uni.edu',  '2012-09-01', 2),
(4, 'Fuad Quliyev',     'f.quliyev@uni.edu',  '2019-09-02', 3),
(5, 'Samir Bayramov',   's.bayramov@uni.edu', '2021-01-11', 2),
(6, 'Günel Məmmədli',   'g.mammadli@uni.edu', '2017-09-04', 4),
(7, 'Elvin Rəhimov',    'e.rahimov@uni.edu',  '2020-09-01', 5);


-- Tələbələr ------------------------------------------------------------
-- S117 və S118 bu il qəbul olunublar, hələ heç bir kursa yazılmayıblar.
INSERT INTO students (student_id, first_name, last_name, email, birth_date, enrollment_year) VALUES
('S101', 'Aysel',   'Məmmədova',  'aysel@uni.edu',   '2006-03-14', 2024),
('S102', 'Tural',   'Kərimov',    'tural@uni.edu',   '2005-11-02', 2024),
('S103', 'Leyla',   'Hüseynova',  'leyla@uni.edu',   '2005-06-21', 2023),
('S104', 'Elvin',   'Əliyev',     'elvin@uni.edu',   '2006-01-30', 2024),
('S105', 'Nigar',   'Quliyeva',   'nigar@uni.edu',   '2007-04-09', 2025),
('S106', 'Orxan',   'Babayev',    'orxan@uni.edu',   '2004-12-17', 2023),
('S107', 'Günel',   'Səfərova',   'gunel@uni.edu',   '2006-08-25', 2024),
('S108', 'Kamran',  'Nəsirov',    'kamran@uni.edu',  '2007-02-11', 2025),
('S109', 'Zeynəb',  'Hacıyeva',   'zeyneb@uni.edu',  '2006-05-03', 2024),
('S110', 'Rauf',    'Məmmədli',   'rauf@uni.edu',    '2005-09-19', 2023),
('S111', 'Sevinc',  'Abbasova',   'sevinc@uni.edu',  '2007-07-07', 2025),
('S112', 'Murad',   'İsgəndərov', 'murad@uni.edu',   '2006-10-28', 2024),
('S113', 'Lalə',    'Rzayeva',    'lale@uni.edu',    '2007-01-15', 2025),
('S114', 'Vüqar',   'Ağayev',     'vuqar@uni.edu',   '2005-03-22', 2023),
('S115', 'Aytən',   'Vəliyeva',   'ayten@uni.edu',   '2006-06-30', 2024),
('S116', 'Nicat',   'Əhmədov',    'nicat@uni.edu',   '2007-09-12', 2025),
('S117', 'Ülviyyə', 'Qasımova',   'ulviyye@uni.edu', '2008-02-05', 2026),
('S118', 'Fərid',   'Sultanov',   'farid@uni.edu',   '2008-04-18', 2026);


-- Telefon nömrələri ----------------------------------------------------
-- Bəzi tələbənin iki nömrəsi var, bəzisinin ümumiyyətlə yoxdur.
INSERT INTO student_phones (student_id, phone) VALUES
('S101', '050-111-2233'),
('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'),
('S103', '077-666-7788'),
('S104', '050-987-6543'),
('S105', '055-120-3040'),
('S106', '070-555-1212'),
('S107', '051-777-8899'),
('S107', '099-101-2020'),
('S110', '050-343-5566'),
('S112', '077-818-1818'),
('S115', '055-262-7373'),
('S117', '070-404-9090');


-- Kurslar --------------------------------------------------------------
-- CS420 və LIT220-yə hələ heç kim yazılmayıb.
-- LIT220-nin müəllimi də təyin olunmayıb, ona görə instructor_id NULL-dır.
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
('CS101',   'Proqramlaşdırmaya giriş',  4, 1, 1),
('CS205',   'Verilənlər bazası',        3, 1, 2),
('CS310',   'Alqoritmlər',              4, 1, 1),
('CS420',   'Süni intellektə giriş',    3, 1, 2),
('MATH110', 'Riyazi analiz I',          5, 2, 5),
('MATH201', 'Xətti cəbr',               3, 2, 3),
('MATH305', 'Ehtimal nəzəriyyəsi',      3, 2, 3),
('ECON110', 'Mikroiqtisadiyyat',        3, 3, 4),
('ECON210', 'Makroiqtisadiyyat',        3, 3, 4),
('PHIL105', 'Akademik yazı',            2, 4, 6),
('LIT220',  'Azərbaycan ədəbiyyatı',    2, 4, NULL),
('PHYS150', 'Ümumi fizika',             4, 5, 7);


-- Qeydiyyatlar ---------------------------------------------------------
-- Üç semestr var: Payız 2025, Yaz 2026 və indiki Payız 2026.

-- Payız 2025
INSERT INTO enrollments (student_id, course_code, semester, grade, enrolled_on) VALUES
('S103', 'CS101',   'Payız 2025', 69, '2025-09-03'),
('S105', 'MATH110', 'Payız 2025', 45, '2025-09-04'),
('S106', 'MATH201', 'Payız 2025', 72, '2025-09-03');

-- Yaz 2026
INSERT INTO enrollments (student_id, course_code, semester, grade, enrolled_on) VALUES
('S101', 'CS205',   'Yaz 2026', 79, '2026-02-09'),
('S102', 'PHIL105', 'Yaz 2026', 90, '2026-02-10'),
('S103', 'ECON110', 'Yaz 2026', 82, '2026-02-09'),
('S104', 'ECON210', 'Yaz 2026', 67, '2026-02-11'),
('S105', 'CS101',   'Yaz 2026', 76, '2026-02-10'),
('S107', 'MATH201', 'Yaz 2026', 94, '2026-02-09'),
('S110', 'PHIL105', 'Yaz 2026', 71, '2026-02-12'),
('S112', 'CS310',   'Yaz 2026', 88, '2026-02-10');

-- Payız 2026
-- S105 MATH110-u Payız 2025-də kəsilmişdi, bu semestr təkrar götürür.
-- Mürəkkəb açar buna icazə verir, çünki semestr fərqlidir.
INSERT INTO enrollments (student_id, course_code, semester, grade, enrolled_on) VALUES
('S101', 'CS101',   'Payız 2026', 91,   '2026-09-07'),
('S101', 'MATH201', 'Payız 2026', 78,   '2026-09-07'),
('S101', 'PHIL105', 'Payız 2026', 88,   '2026-09-08'),
('S101', 'PHYS150', 'Payız 2026', 69,   '2026-09-08'),
('S101', 'CS310',   'Payız 2026', 74,   '2026-09-09'),
('S102', 'CS101',   'Payız 2026', 65,   '2026-09-07'),
('S102', 'CS205',   'Payız 2026', 88,   '2026-09-07'),
('S102', 'MATH110', 'Payız 2026', 55,   '2026-09-08'),
('S102', 'ECON110', 'Payız 2026', 72,   '2026-09-09'),
('S103', 'MATH201', 'Payız 2026', 95,   '2026-09-07'),
('S103', 'MATH305', 'Payız 2026', 81,   '2026-09-08'),
('S103', 'PHIL105', 'Payız 2026', 90,   '2026-09-08'),
('S104', 'CS101',   'Payız 2026', 48,   '2026-09-07'),
('S104', 'CS310',   'Payız 2026', 62,   '2026-09-07'),
('S104', 'MATH110', 'Payız 2026', 71,   '2026-09-09'),
('S104', 'PHYS150', 'Payız 2026', 59,   '2026-09-09'),
('S105', 'CS205',   'Payız 2026', 77,   '2026-09-08'),
('S105', 'MATH110', 'Payız 2026', 83,   '2026-09-08'),
('S106', 'ECON110', 'Payız 2026', 66,   '2026-09-07'),
('S106', 'ECON210', 'Payız 2026', 74,   '2026-09-07'),
('S106', 'PHIL105', 'Payız 2026', 79,   '2026-09-10'),
('S107', 'CS101',   'Payız 2026', 93,   '2026-09-07'),
('S107', 'CS205',   'Payız 2026', 85,   '2026-09-07'),
('S107', 'CS310',   'Payız 2026', 89,   '2026-09-07'),
('S107', 'MATH305', 'Payız 2026', 92,   '2026-09-08'),
('S107', 'ECON210', 'Payız 2026', 80,   '2026-09-09'),
('S108', 'MATH201', 'Payız 2026', 58,   '2026-09-08'),
('S108', 'PHYS150', 'Payız 2026', 64,   '2026-09-08'),
('S109', 'CS101',   'Payız 2026', 70,   '2026-09-09'),
('S109', 'PHIL105', 'Payız 2026', 86,   '2026-09-09'),
('S110', 'ECON110', 'Payız 2026', 90,   '2026-09-07'),
('S110', 'ECON210', 'Payız 2026', 88,   '2026-09-07'),
('S110', 'MATH305', 'Payız 2026', 76,   '2026-09-10'),
('S111', 'CS205',   'Payız 2026', 61,   '2026-09-08'),
('S111', 'CS310',   'Payız 2026', 55,   '2026-09-08'),
('S112', 'MATH110', 'Payız 2026', 96,   '2026-09-07'),
('S112', 'MATH201', 'Payız 2026', 91,   '2026-09-07'),
('S112', 'PHYS150', 'Payız 2026', 84,   '2026-09-09'),
('S113', 'PHIL105', 'Payız 2026', 73,   '2026-09-10'),
('S113', 'ECON110', 'Payız 2026', 68,   '2026-09-10'),
('S114', 'CS101',   'Payız 2026', 82,   '2026-09-11'),
('S115', 'MATH201', 'Payız 2026', 67,   '2026-09-08'),
-- Bu iki qeydiyyatın qiyməti hələ yoxdur (imtahan keçirilməyib)
('S115', 'MATH305', 'Payız 2026', NULL, '2026-09-08'),
('S116', 'CS101',   'Payız 2026', NULL, '2026-09-11'),
('S116', 'PHYS150', 'Payız 2026', 77,   '2026-09-11');
