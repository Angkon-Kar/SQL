# Day 1 — Introduction to SQL

## 🎯 What You'll Learn
- What SQL is and why it matters
- How relational databases work
- SQL data types
- Creating your first database and table

## 📂 Files
| File | Description |
|------|-------------|
| `01_what_is_sql.sql` | Comments explaining SQL concepts |
| `02_create_database.sql` | CREATE TABLE, INSERT — your first real SQL |
| `03_data_types.sql` | Exploring INT, TEXT, REAL, DATE, BOOLEAN |

## ▶️ Run It
```bash
sqlite3 school.db < 02_create_database.sql
sqlite3 school.db < 03_data_types.sql
```

## 📝 Key Terms
- **SQL** — Structured Query Language
- **RDBMS** — Relational Database Management System (SQLite, PostgreSQL, MySQL)
- **Table** — Like a spreadsheet; rows and columns
- **Primary Key** — Unique ID for each row
- **Schema** — The blueprint/structure of your database
