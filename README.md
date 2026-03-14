# 🗄️ SQL in 15 Days

A complete, structured SQL learning journey from absolute beginner to confident practitioner.

## 📅 Learning Roadmap

| Day | Topic | Key Concepts |
|-----|-------|-------------|
| 01 | Introduction & Setup | What is SQL, RDBMS, SQLite setup, first database |
| 02 | Basic Queries | SELECT, FROM, column aliases, DISTINCT |
| 03 | Filtering & Sorting | WHERE, AND/OR, IN, BETWEEN, LIKE, ORDER BY |
| 04 | Built-in Functions | String, numeric, date functions, NULL handling |
| 05 | Joins (Part 1) | INNER JOIN, LEFT JOIN, RIGHT JOIN |
| 06 | Aggregations | GROUP BY, HAVING, COUNT, SUM, AVG, MIN, MAX |
| 07 | Subqueries | Nested queries, correlated subqueries, EXISTS |
| 08 | Advanced Joins | FULL OUTER JOIN, CROSS JOIN, SELF JOIN |
| 09 | Indexes & Performance | CREATE INDEX, EXPLAIN, query optimization |
| 10 | Views & CTEs | CREATE VIEW, WITH clause, recursive CTEs |
| 11 | Stored Procedures | CREATE PROCEDURE, parameters, triggers |
| 12 | Transactions | COMMIT, ROLLBACK, SAVEPOINT, ACID properties |
| 13 | Window Functions | OVER, PARTITION BY, RANK, ROW_NUMBER, LAG/LEAD |
| 14 | Advanced Topics | JSON in SQL, full-text search, schema design |
| 15 | Capstone Project | End-to-end real-world project |

## 🛠️ Setup

### Using SQLite (recommended for beginners — no install needed)
```bash
# macOS
brew install sqlite

# Ubuntu/Debian
sudo apt install sqlite3

# Windows
# Download from https://sqlite.org/download.html
```

### Using PostgreSQL (recommended for production learning)
```bash
# macOS
brew install postgresql

# Ubuntu/Debian
sudo apt install postgresql

# Windows
# Download from https://www.postgresql.org/download/
```

### Run any SQL file
```bash
sqlite3 mydb.db < filename.sql
```

## 📁 Folder Structure
```
sql-15-days/
├── README.md
├── day-01-introduction/
│   ├── README.md
│   ├── 01_what_is_sql.sql
│   ├── 02_create_database.sql
│   └── 03_data_types.sql
├── day-02-basic-queries/
│   ├── README.md
│   ├── 01_select_basics.sql
│   ├── 02_aliases.sql
│   └── 03_distinct.sql
... (continues for all 15 days)
```

## 💡 How to Use This Repo
1. Start from `day-01` and work forward
2. Read the `README.md` inside each day's folder
3. Run each `.sql` file in order
4. Try the practice exercises at the end of each file
5. Don't skip days — each builds on the last

## 🎯 By the End You Will Know
- Write complex queries with confidence
- Design normalized database schemas
- Optimize slow queries using indexes
- Use advanced features: CTEs, window functions, transactions
- Build a complete database-backed project

---
*Happy learning! Push your progress to GitHub daily for accountability.*
