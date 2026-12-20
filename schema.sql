-- =====================================================================
-- schema.sql  |  Tələbələrin kurslara qeydiyyatı  |  DBMS: PostgreSQL
-- 3NF dizaynı: departments, instructors, students, student_phones,
--              courses, enrollments
-- =====================================================================

-- Faylı təkrar işlətmək üçün cədvəllər əvvəlcə (asılı olanlar birinci) silinir
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

-- 1) Fakültələr
CREATE TABLE departments (
    dept_id    INT          PRIMARY KEY,
    dept_name  VARCHAR(100) NOT NULL UNIQUE,
    building   VARCHAR(50)  NOT NULL
);

-- 2) Müəllimlər (hər müəllim bir fakültəyə aiddir)
CREATE TABLE instructors (
    instructor_id INT          PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    dept_id       INT          NOT NULL,
    CONSTRAINT fk_instructors_dept
        FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

-- 3) Tələbələr
CREATE TABLE students (
    student_id VARCHAR(10)  PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(120) NOT NULL UNIQUE,
    CONSTRAINT chk_students_email CHECK (email LIKE '%@%')
);

-- 4) Tələbə telefonları (1NF: çoxqiymətli "Phones" sütunu ayrıca cədvəl oldu)
CREATE TABLE student_phones (
    phone_id   SERIAL       PRIMARY KEY,
    student_id VARCHAR(10)  NOT NULL,
    phone      VARCHAR(20)  NOT NULL,
    CONSTRAINT fk_phones_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON DELETE CASCADE,
    CONSTRAINT uq_student_phone UNIQUE (student_id, phone)
);

-- 5) Kurslar (hər kurs bir fakültəyə aiddir və onu bir müəllim tədris edir)
CREATE TABLE courses (
    course_code   VARCHAR(10)  PRIMARY KEY,
    title         VARCHAR(100) NOT NULL,
    credits       INT          NOT NULL,
    dept_id       INT          NOT NULL,
    instructor_id INT          NOT NULL,
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_dept
        FOREIGN KEY (dept_id) REFERENCES departments (dept_id),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
);

-- 6) Qeydiyyatlar (tələbə <-> kurs, çox-çox əlaqəsi üçün birləşdirici cədvəl)
-- Mürəkkəb birincili açar eyni tələbənin eyni semestrdə eyni kursa
-- iki dəfə yazılmasının qarşısını alır; başqa semestrdə təkrar götürmək olar.
CREATE TABLE enrollments (
    student_id  VARCHAR(10) NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    semester    VARCHAR(20) NOT NULL,
    grade       INT,
    PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_code) REFERENCES courses (course_code)
);
