-- ============================================================
-- Day 1 | File 3: SQL Data Types
-- ============================================================

-- ============================================================
-- SQLite is flexible with types. PostgreSQL is strict.
-- Below covers the COMMON types that work across databases.
-- ============================================================

DROP TABLE IF EXISTS data_types_demo;

CREATE TABLE data_types_demo (
    -- INTEGERS (whole numbers)
    id              INTEGER PRIMARY KEY,
    age             INTEGER,         -- e.g. 25
    year            INTEGER,         -- e.g. 2024

    -- REAL / FLOAT (decimal numbers)
    price           REAL,            -- e.g. 19.99
    gpa             REAL,            -- e.g. 3.85

    -- TEXT / VARCHAR (strings)
    name            TEXT,            -- e.g. 'Alice'
    description     TEXT,            -- long text

    -- BOOLEAN (SQLite stores as 0/1)
    is_active       INTEGER,         -- 0 = false, 1 = true

    -- DATE / DATETIME (SQLite stores as TEXT in ISO format)
    birth_date      TEXT,            -- 'YYYY-MM-DD'
    created_at      TEXT             -- 'YYYY-MM-DD HH:MM:SS'
);

-- Insert a row demonstrating all types
INSERT INTO data_types_demo VALUES (
    1,
    22,
    2024,
    99.95,
    3.75,
    'Alice Wonderland',
    'A curious student who loves adventure.',
    1,
    '2002-06-15',
    '2024-09-01 08:30:00'
);

SELECT * FROM data_types_demo;

-- ============================================================
-- NULL — the absence of a value
-- NULL is NOT zero, NOT empty string — it means "unknown"
-- ============================================================

INSERT INTO data_types_demo (id, name) VALUES (2, 'Bob');
-- All other columns are NULL for row 2

-- Check for NULL using IS NULL / IS NOT NULL
SELECT name, age
FROM   data_types_demo
WHERE  age IS NULL;       -- finds Bob

SELECT name, age
FROM   data_types_demo
WHERE  age IS NOT NULL;   -- finds Alice

-- COALESCE returns the first non-NULL value
SELECT name, COALESCE(age, 0) AS age_or_zero
FROM   data_types_demo;

-- ✅ Practice:
-- 1. Add a new column 'phone TEXT' to the table using ALTER TABLE.
-- 2. Insert a row where phone is '555-1234' and age is NULL.
-- 3. Write a query that shows all rows where phone IS NOT NULL.
