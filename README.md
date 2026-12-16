# Tələbələrin kurslara qeydiyyatı

Verilənlər bazası fənni üzrə SQL layihəmiz. Qeydiyyat ofisinin hər şeyi
bir Excel cədvəlində saxlayan sistemini normallaşdırıb normal relyasiyalı
bazaya çevirmişik.

**Mirtalib Əmirli** — Tələbə ID: `0013/AT00372805`  
**Melahet Orucova** — Tələbə ID: `0013/AT00372852`  
**Nəzrin Kərimova** — Tələbə ID: `0013/AT00372935`  
**DBMS:** MySQL 8

## Fayllar

- `normalization.pdf` — anomaliyalar və 1NF / 2NF / 3NF addımları
- `er_diagram.png` — son dizaynın ER diaqramı
- `schema.sql` — cədvəllərin yaradılması
- `data.sql` — nümunə məlumatlar
- `queries.sql` — Q1–Q12 sorğuları

## İşlətmək

Ardıcıllıq vacibdir: **schema.sql → data.sql → queries.sql**

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS course_registration;"
mysql -u root -p course_registration < schema.sql
mysql -u root -p course_registration < data.sql
mysql -u root -p course_registration < queries.sql
```

`schema.sql` özü `DROP TABLE IF EXISTS` ilə başlayır, ona görə təkrar
işlətmək olar — hər dəfə baza sıfırdan qurulur.

## Cədvəllər

Son dizayn 3NF-dədir, 6 cədvəl:

`departments` → fakültələr (ad, bina)
`instructors` → müəllimlər, hər biri bir fakültəyə bağlıdır
`students` → tələbələr, e-poçt unikaldır
`student_phones` → telefon nömrələri (1NF-ə görə ayrı cədvəl)
`courses` → kurslar: kredit, fakültə, müəllim
`enrollments` → kim, hansı kursa, hansı semestrdə yazılıb + qiymət

`enrollments` cədvəlinin açarı `(student_id, course_code, semester)`-dir.
Yəni eyni semestrdə eyni kursa iki dəfə yazılmaq olmur, amma başqa
semestrdə həmin kursu yenidən götürmək olar.

## Gedişat

- [x] README
- [x] normalization.pdf
- [x] schema.sql
- [x] er_diagram.png
- [x] data.sql
- [x] queries.sql
