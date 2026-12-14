# 🚀 Lab 0: Getting Started

Set up Python and VS Code, predict a few expressions, and run your first function tests.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab00](https://cs61a.org/fa26/labs/lab00/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🔮 WWPD: Python Basics | Predict expression results to unlock the examples. |
| 2 | 🎉 Twenty Twenty-Six | Return `2026` using numbers and arithmetic operators. |

## 🧪 Run & Check

Install Python 3.12+ and VS Code with Microsoft's Python extension. Open the assignment folder directly in VS Code. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab00
export PYTHONPATH="$PWD/.grader"
python3 -m pytest -k python_basics --unlock # Predict outputs interactively
python3 -m pytest                          # Run tests after unlocking
python3 -i lab00.py                        # Try calls interactively
```

Edit [lab00.py](lab00.py); keep [tests/](tests/) unchanged. Type `exit()` to leave Python's `>>>` prompt. Provenance and course submission are unnecessary for local self-study.
