# 🛠️ Homework 1: Functions

Practice functions, conditionals, and loops through four small Python problems. The focus: choosing functions, writing expressions, and distinguishing printed output from return values.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — HW01](https://cs61a.org/fa26/hw/hw01/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | ➕ A Plus Abs B | Compute `a + abs(b)` by filling only the two blanks; no `abs` call. |
| 2 | 2️⃣ Two of Three | Return the sum of squares of the two smallest of three positive numbers, using one `return` statement. |
| 3 | 🥇 Largest Factor | For integer `n > 1`, return its largest factor below `n`. |
| 4 | 🧊 Hailstone | Print the sequence from positive integer `n` to `1`; return its length, including both endpoints. |

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd hw/hw01
export PYTHONPATH="$PWD/.grader"
python3 -m pytest                 # All doctests + syntax checks
python3 -m pytest -k two_of_three # One question + its syntax check
python3 -i hw01.py                # Try calls interactively
```

Edit [hw01.py](hw01.py); keep [tests/](tests/) unchanged. For `hailstone`, use integer division `//`; `hailstone(1)` prints `1` and returns `1`.

## 📚 Read Along

[Composing Programs §§1.1–1.5](https://composingprograms.com/3ed/getting-started): getting started, programming elements, defining and designing functions, and control.
