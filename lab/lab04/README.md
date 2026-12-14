# 🔗 Lab 4: Linked Lists

Build and traverse recursive sequences with `Link`. Practice returning new lists while preserving existing ones.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab04](https://cs61a.org/fa26/labs/lab04/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🔮 WWPD: Linked Lists | Trace `Link`, `first`, and `rest`. |
| 2 | 🔄 Change | Return a list replacing every `old` value with `new`, without mutating the input. |
| 3 | ➖ Without One | Omit index `i`; retain every element if the index is absent. |
| 4 | 🖨️ Print Every Other | Print positions `0`, `2`, `4`, and so on. |
| 5 | 🔢 Store Digits | Store a positive integer's digits in order, without `str` or `reversed`. |

## 🌟 Optional Practice

- **Q6: Linked Sum** — count combinations totaling `total`; each listed value may be reused.
- **Q7: Max Pair Sum** — maximize the sum of adjacent pairs, leaving at least one element between pairs.

## 🧪 Run & Check

Use Python 3.12+ for generic types. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab04
export PYTHONPATH="$PWD/.grader"
python3 -m pytest -k link_wwpd --unlock # Unlock linked-list predictions
python3 -m pytest                      # All tests, including optional practice
python3 -m pytest -k store_digits      # One function
python3 -i lab04.py                    # Try calls interactively
```

Edit [lab04.py](lab04.py); [link.py](link.py) provides the data structure. The empty linked list is `()`.
