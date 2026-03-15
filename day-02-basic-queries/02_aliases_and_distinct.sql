-- ============================================================
-- Day 2 | File 2: Column Aliases with AS
-- ============================================================

-- Rename a column in output using AS
SELECT
    first_name  AS "First Name",
    last_name   AS "Last Name",
    gpa         AS "Grade Point Average"
FROM students;

-- AS is optional — space also works (but AS is clearer)
SELECT first_name "First Name" FROM students;

-- Alias a computed column
SELECT
    first_name || ' ' || last_name AS full_name,  -- string concat in SQLite
    gpa * 4 / 4.0                 AS gpa_normalized
FROM students;

-- Alias a table (useful for joins — covered in Day 5)
SELECT s.first_name, s.gpa
FROM   students AS s;

-- ✅ Practice:
-- 1. Select teacher first_name and last_name as "Teacher Name" (concatenated).
-- 2. Select course_name aliased as "Subject" from courses.

-- ============================================================
-- Day 2 | File 3: DISTINCT — remove duplicate values
-- ============================================================

-- Without DISTINCT — shows all grades (with repeats)
SELECT grade FROM enrollments;

-- With DISTINCT — each unique grade appears once
SELECT DISTINCT grade FROM enrollments;

-- DISTINCT on multiple columns — unique COMBINATION of values
SELECT DISTINCT grade, course_id FROM enrollments;

-- Count unique departments
SELECT DISTINCT department FROM teachers;

-- ✅ Practice:
-- 1. List all unique credits values from courses (without duplicates).
-- 2. List all unique departments from the teachers table.
-- 3. Find all unique (student_id, course_id) combinations in enrollments.
