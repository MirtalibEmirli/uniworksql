-- Tələbələrin kurslara qeydiyyatı — cədvəllərin yaradılması
-- MySQL 8 / Mirtalib Əmirli
-- Ardıcıllıq: schema.sql -> data.sql -> queries.sql

-- Əvvəlcə köhnə cədvəlləri silirik ki, faylı təkrar işlətmək mümkün olsun.
-- Silmə ardıcıllığı yaratma ardıcıllığının tam tərsidir, yoxsa xarici
-- açarlar imkan vermir.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;


-- Fakültələr.
-- Bina burada saxlanılır, kurs cədvəlində yox — çünki bina fakültədən
-- asılıdır (3NF addımında bunu ayırdıq).
CREATE TABLE departments (
    dept_id   INT          NOT NULL AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    building  VARCHAR(50)  NOT NULL,
    PRIMARY KEY (dept_id),
    -- adın iki cür yazılmasının qarşısını alır
    UNIQUE KEY uq_dept_name (dept_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Müəllimlər. Hər müəllim bir fakültəyə aiddir.
CREATE TABLE instructors (
    instructor_id INT          NOT NULL AUTO_INCREMENT,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL,
    hire_date     DATE         NULL,
    dept_id       INT          NOT NULL,
    PRIMARY KEY (instructor_id),
    UNIQUE KEY uq_instructor_email (email),
    CONSTRAINT fk_instructor_dept FOREIGN KEY (dept_id)
        REFERENCES departments (dept_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Tələbələr.
-- student_id-ni INT yox VARCHAR götürdüm, çünki universitetin verdiyi
-- kod S101 formasındadır.
CREATE TABLE students (
    student_id      VARCHAR(10)  NOT NULL,
    first_name      VARCHAR(50)  NOT NULL,
    last_name       VARCHAR(50)  NOT NULL,
    email           VARCHAR(100) NOT NULL,
    birth_date      DATE         NULL,
    enrollment_year INT          NOT NULL,
    PRIMARY KEY (student_id),
    UNIQUE KEY uq_student_email (email),
    CONSTRAINT chk_student_year CHECK (enrollment_year BETWEEN 2000 AND 2100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Telefon nömrələri.
-- Köhnə cədvəldə bir xanada vergüllə yazılırdı, 1NF üçün ayrı cədvələ
-- çıxardım. İndi tələbənin neçə nömrəsi olmasının fərqi yoxdur.
CREATE TABLE student_phones (
    student_id VARCHAR(10) NOT NULL,
    phone      VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone),
    CONSTRAINT fk_phone_student FOREIGN KEY (student_id)
        REFERENCES students (student_id)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Kurslar.
-- instructor_id NULL ola bilər: kurs açılıb, amma müəllim hələ təyin
-- olunmayıb. Müəllim işdən çıxsa kurs silinmir, sadəcə sahəsi boşalır.
CREATE TABLE courses (
    course_code   VARCHAR(10)  NOT NULL,
    title         VARCHAR(120) NOT NULL,
    credits       INT          NOT NULL,
    dept_id       INT          NOT NULL,
    instructor_id INT          NULL,
    PRIMARY KEY (course_code),
    CONSTRAINT chk_course_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_course_dept FOREIGN KEY (dept_id)
        REFERENCES departments (dept_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_course_instructor FOREIGN KEY (instructor_id)
        REFERENCES instructors (instructor_id)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Qeydiyyatlar — tələbə ilə kurs arasındakı çox-çox əlaqəsi.
-- Açar üç sütundan ibarətdir, semestr də daxil olmaqla. Belə olanda
-- eyni semestrdə eyni kursa ikinci dəfə yazılmaq mümkün olmur, amma
-- gələn semestr həmin kursu təkrar götürmək olar.
-- grade NULL-dır, çünki semestr bitənə qədər qiymət yoxdur.
CREATE TABLE enrollments (
    student_id  VARCHAR(10)  NOT NULL,
    course_code VARCHAR(10)  NOT NULL,
    semester    VARCHAR(20)  NOT NULL,
    grade       DECIMAL(5,2) NULL,
    enrolled_on DATE         NULL,
    PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT chk_enrollment_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
        REFERENCES students (student_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_code)
        REFERENCES courses (course_code)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Semestrə görə çox sorğu yazacağam, ona görə bir indeks əlavə edirəm.
CREATE INDEX ix_enrollment_semester ON enrollments (semester);
