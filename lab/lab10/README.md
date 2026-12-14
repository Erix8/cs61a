# 🍕 Lab 10: SQL

Query pizza shops and movie data with `SELECT`, filtering, and sorting. Store each result in a derived table.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab10](https://cs61a.org/fa26/labs/lab10/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🕛 Open Early | List shops opening before 13:00 in reverse alphabetical order. |
| 2 | 📚 Study Session | For shops opening before 14:00, calculate the hours available to study until 14:00. |
| 3 | 🎬 Newest Movies | Return the ten newest titles and years; break year ties alphabetically. |
| 4 | ⏱️ Long Movies | List movies from 2000 onward exceeding three hours, with their extra minutes; sort longest first, then by title. |

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab10
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --score               # All tests with a score summary
python3 -m pytest -k opening           # One question
python3 sqlite_shell.py --init lab10.sql # Load SQL and explore interactively
```

Edit [lab10.sql](lab10.sql); keep [movies.sql](movies.sql), source tables, and [tests/](tests/) unchanged. The supplied shell uses Python's SQLite module. End SQL statements with `;`; exit with `.quit` and restart after edits.
