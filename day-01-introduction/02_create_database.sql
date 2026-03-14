-- ============================================================
-- Day 1 | File 2: Create Your First Database
-- ============================================================
-- We'll build a simple "school" database used throughout this course.

-- DROP tables if they already exist (safe re-run)
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS teachers;

-- ============================================================
-- CREATE TABLE syntax:
-- CREATE TABLE table_name (
--   column_name  DATA_TYPE  CONSTRAINTS,
--   ...
-- );
-- ============================================================

CREATE TABLE teachers (
    teacher_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name   TEXT    NOT NULL,
    last_name    TEXT    NOT NULL,
    email        TEXT    UNIQUE NOT NULL,
    department   TEXT,
    hire_date    TEXT,   -- stored as 'YYYY-MM-DD' string in SQLite
    salary       REAL
);

CREATE TABLE courses (
    course_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    course_name  TEXT    NOT NULL,
    credits      INTEGER DEFAULT 3,
    teacher_id   INTEGER,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE students (
    student_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name   TEXT    NOT NULL,
    last_name    TEXT    NOT NULL,
    email        TEXT    UNIQUE NOT NULL,
    birth_date   TEXT,
    gpa          REAL    DEFAULT 0.0,
    is_active    INTEGER DEFAULT 1  -- 1 = TRUE, 0 = FALSE in SQLite
);

CREATE TABLE enrollments (
    enrollment_id  INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id     INTEGER NOT NULL,
    course_id      INTEGER NOT NULL,
    enroll_date    TEXT,
    grade          TEXT,   -- 'A', 'B', 'C', 'D', 'F'
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

-- ============================================================
-- INSERT sample data
-- ============================================================

INSERT INTO teachers (first_name, last_name, email, department, hire_date, salary) VALUES
    ('Alice',   'Johnson',  'alice@school.edu',   'Mathematics', '2015-08-01', 72000),
    ('Bob',     'Williams', 'bob@school.edu',     'Science',     '2018-01-15', 68000),
    ('Carol',   'Brown',    'carol@school.edu',   'English',     '2012-03-10', 75000),
    ('David',   'Miller',   'david@school.edu',   'History',     '2020-09-01', 62000),
    ('Eva',     'Davis',    'eva@school.edu',     'Computer Sci','2019-06-15', 80000);

INSERT INTO courses (course_name, credits, teacher_id) VALUES
    ('Algebra I',          3, 1),
    ('Calculus',           4, 1),
    ('Biology',            3, 2),
    ('Chemistry',          4, 2),
    ('English Literature', 3, 3),
    ('World History',      3, 4),
    ('Intro to Python',    3, 5),
    ('Data Structures',    4, 5);

INSERT INTO students (first_name, last_name, email, birth_date, gpa, is_active) VALUES
    ('Liam',    'Smith',    'liam@student.edu',    '2005-04-12', 3.8, 1),
    ('Emma',    'Jones',    'emma@student.edu',    '2004-11-23', 3.5, 1),
    ('Noah',    'Taylor',   'noah@student.edu',    '2005-07-08', 2.9, 1),
    ('Olivia',  'Wilson',   'olivia@student.edu',  '2004-02-14', 3.2, 1),
    ('James',   'Moore',    'james@student.edu',   '2005-09-30', 3.6, 1),
    ('Sophia',  'Anderson', 'sophia@student.edu',  '2006-01-05', 2.5, 0),  -- inactive
    ('Mason',   'Thomas',   'mason@student.edu',   '2005-06-22', 3.9, 1),
    ('Isabella','Jackson',  'isabella@student.edu','2004-12-18', 3.1, 1),
    ('Ethan',   'White',    'ethan@student.edu',   '2005-03-07', 2.8, 1),
    ('Ava',     'Harris',   'ava@student.edu',     '2006-08-15', 3.7, 1);

INSERT INTO enrollments (student_id, course_id, enroll_date, grade) VALUES
    (1, 1, '2024-09-01', 'A'),
    (1, 7, '2024-09-01', 'A'),
    (2, 5, '2024-09-01', 'B'),
    (2, 6, '2024-09-01', 'A'),
    (3, 3, '2024-09-01', 'C'),
    (3, 1, '2024-09-01', 'B'),
    (4, 5, '2024-09-01', 'A'),
    (4, 7, '2024-09-01', 'B'),
    (5, 2, '2024-09-01', 'A'),
    (5, 8, '2024-09-01', 'A'),
    (6, 6, '2024-09-01', 'D'),
    (7, 8, '2024-09-01', 'A'),
    (7, 2, '2024-09-01', 'A'),
    (8, 4, '2024-09-01', 'B'),
    (9, 3, '2024-09-01', 'C'),
    (10,7, '2024-09-01', 'A'),
    (10,1, '2024-09-01', 'A');

-- Verify data was inserted
SELECT 'Teachers:' AS check_table, COUNT(*) AS row_count FROM teachers
UNION ALL
SELECT 'Courses:', COUNT(*) FROM courses
UNION ALL
SELECT 'Students:', COUNT(*) FROM students
UNION ALL
SELECT 'Enrollments:', COUNT(*) FROM enrollments;
