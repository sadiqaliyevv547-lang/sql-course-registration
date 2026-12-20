# Tələbələrin kurslara qeydiyyatı — Fərdi SQL layihəsi

**Ad, soyad:** Əliyev Sadiq
**Tələbə ID:** M2026200781
**Kurs:** Verilənlər bazası, Payız 2026
**İstifadə etdiyim DBMS:** PostgreSQL

## Layihə haqqında

Bu layihədə Qeydiyyat ofisinin böyük cədvəlini analiz edib normallaşdırdım və 3NF-ə uyğun 6 cədvəldən ibarət verilənlər bazası qurdum: `departments`, `instructors`, `students`, `student_phones`, `courses`, `enrollments`.

Tələbə ilə kurs arasındakı çox-çox əlaqəni `enrollments` cədvəli ilə həll etdim. Onun birincili açarı `(student_id, course_code, semester)` olduğu üçün eyni tələbə eyni semestrdə eyni kursa iki dəfə yazıla bilmir, amma başqa semestrdə kursu təkrar götürə bilər.

## Fayllar

- `normalization.pdf` — anomaliyalar və 1NF, 2NF, 3NF addımları
- `er_diagram.png` — son dizaynın ER diaqramı
- `schema.sql` — cədvəllərin yaradılması
- `data.sql` — nümunə məlumatlar (4 fakültə, 7 müəllim, 16 tələbə, 10 kurs, 50 qeydiyyat)
- `queries.sql` — Q1–Q12 sorğuları

## Necə işlətmək

Fayllar bu ardıcıllıqla işlədilməlidir: `schema.sql` → `data.sql` → `queries.sql`

```
createdb course_registration
psql -d course_registration -f schema.sql
psql -d course_registration -f data.sql
psql -d course_registration -f queries.sql
```

`schema.sql` `DROP TABLE IF EXISTS` ilə başlayır, ona görə onu təkrar işlətmək olar. Q11 (UPDATE) və Q12 (DELETE) məlumatı dəyişdirir; ilkin vəziyyətə qayıtmaq üçün `schema.sql` və `data.sql` yenidən işlədilir.
