-- ============================================================
-- Day 2 | File 1: SELECT Basics
-- ============================================================
-- Assumes school.db was created in Day 1.

-- ============================================================
-- SELECT * — retrieves ALL columns
-- ============================================================
SELECT * FROM students;

-- ============================================================
-- SELECT specific columns — always prefer this in real projects
-- ============================================================
SELECT first_name, last_name, gpa
FROM   students;

-- Column order in SELECT controls output order (not storage)
SELECT gpa, last_name, first_name
FROM   students;

-- ============================================================
-- SELECT with a LIMIT — only show first N rows
-- ============================================================
SELECT * FROM students LIMIT 5;

-- ============================================================
-- SELECT with a computed value (no table needed)
-- ============================================================
SELECT 10 + 5;          -- math: returns 15
SELECT 'Hello, SQL!';   -- string literal
SELECT DATE('now');     -- today's date

-- ============================================================
-- Selecting from multiple columns and doing math inline
-- ============================================================
SELECT
    first_name,
    last_name,
    gpa,
    gpa * 25 AS percentage_score   -- computed column
FROM students;

-- ✅ Practice:
-- 1. Select only the course_name and credits from courses table.
-- 2. Select first_name, last_name, and hire_date from teachers.
-- 3. Select the top 3 rows from the enrollments table.
