# 📊 Lab 11: SQL Aggregation

Join tables, summarize groups, and decode messages. Practice `GROUP BY`, aggregate functions, and `HAVING`.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab11](https://cs61a.org/fa26/labs/lab11/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🐶 Movies with Dogs | Return movie titles and character names containing `dog`. |
| 2 | 🌟 Leads of Leads | List actors with more than ten lead roles and their counts. |
| 3 | 🎞️ Long Movies by Decade | Count movies exceeding three hours in each decade. |
| 4 | 🪑 Total Seats | Sum seats per course using at least two exam rooms. |
| 5 | 🚪 Shared Rooms | Count the distinct rooms each course shares with another course. |
| 6 | 🔐 A Secret Message | Decode each original word once, preserving message order. |
| 7 | 🔓 What Happens Now? | Apply the substitution twice, still preserving word order. |

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab11
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --score               # All tests with a score summary
python3 -m pytest -k seats             # One question
python3 sqlite_shell.py --init lab11.sql # Load SQL and explore interactively
```

Edit [lab11.sql](lab11.sql); keep [movies.sql](movies.sql), [data.sql](data.sql), and [tests/](tests/) unchanged. Filter rows with `WHERE` and groups with `HAVING`; use `.quit` and restart the shell after edits.
