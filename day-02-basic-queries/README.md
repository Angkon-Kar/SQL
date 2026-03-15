# Day 2 — Basic Queries (SELECT)

## 🎯 What You'll Learn
- The SELECT statement (the most important SQL command)
- Selecting specific columns vs all columns
- Column aliases with AS
- Removing duplicates with DISTINCT

## 📂 Files
| File | Description |
|------|-------------|
| `01_select_basics.sql` | SELECT *, SELECT columns, column order |
| `02_aliases.sql` | AS keyword, computed columns |
| `03_distinct.sql` | DISTINCT keyword |

## ▶️ Run It
```bash
# Make sure you ran Day 1 first to create school.db
sqlite3 school.db < 01_select_basics.sql
sqlite3 school.db < 02_aliases.sql
sqlite3 school.db < 03_distinct.sql
```
