# 🐶 Homework 9: SQL

Query dog family data with joins, grouping, and aggregation. Build derived tables from `parents`, `dogs`, and `sizes`.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — HW09](https://cs61a.org/fa26/hw/hw09/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 📏 By Parent Height | List dogs with parents, ordered by decreasing parent height. |
| 2 | 🐕 Size of Dogs | Classify each dog using `min < height <= max`. |
| 3 | 💬 Sentences | Describe same-size siblings once per pair, with names in alphabetical order. |
| 4 | 📊 Low Variance | Return height ranges by fur type only when every height is within 30% of its group average. |

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd hw/hw09
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --score              # All tests with a score summary
python3 -m pytest -k by_parent_height  # One question
python3 sqlite_shell.py --init hw09.sql # Load SQL and explore interactively
```

Edit [hw09.sql](hw09.sql); keep the source tables and [tests/](tests/) unchanged. The supplied shell uses Python's SQLite module. Exit with `.quit` and restart after edits; `siblings` is an optional helper table for Q3.

## 📚 Read Along

[Lab 10: SQL](https://cs61a.org/fa26/labs/lab10/): running SQL, filtering, joins, and aggregation.
