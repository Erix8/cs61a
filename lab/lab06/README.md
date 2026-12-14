# 🧬 Lab 6: Mutation

Track shared lists, group values in dictionaries, and model changing state with classes.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab06](https://cs61a.org/fa26/labs/lab06/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🔮 WWPD: List Mutation | Trace aliases, nested lists, and mutation methods. |
| 2 | ➕ Insert Items | Insert `after` following every original `before` occurrence; mutate and return the same list. |
| 3 | 🗂️ Group By | Group elements into lists keyed by `fn(element)`, preserving their order within each group. |
| 4 | 🪙 Mint | Stamp coins with the mint's year; add age-based worth after 50 years. |
| 5 | 🍬 Vending Machine | Manage stock, funds, purchases, and change through instance methods. |

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab06
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --unlock          # Unlock WWPD examples
python3 -m pytest                  # All tests
python3 -m pytest -k insert_items  # One function
python3 -i lab06.py                # Try calls interactively
```

Edit [lab06.py](lab06.py); keep [tests/](tests/) unchanged. Handle `before == after` without inserting forever, and distinguish class attributes from instance attributes.
