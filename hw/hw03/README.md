# 🌀 Homework 3: Recursion

Break problems into smaller calls, from digit processing to branching choices. Practice base cases and recursive helpers.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — HW03](https://cs61a.org/fa26/hw/hw03/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 8️⃣ Num Eights | Count digit `8` recursively, without assignments or loops. |
| 2 | 📏 Digit Distance | Sum absolute differences between adjacent digits, without loops. |
| 3 | 🔀 Interleaved Sum | Alternate `f_odd` and `f_even` from `1` to `n`, without loops or parity tests. |
| 4 | 🪙 Count Coins | Count ways to make change with 1, 5, 10, and 25 cents, using recursion. |
| 5 | 🔢 Maximum Subsequence | Find the largest number formed from at most `t` digits of `n`, preserving order; no loops. |

## 🌟 Just for Fun

- **Q6: Towers of Hanoi** — print legal disk moves with `move_stack`.
- **Q7: Anonymous Factorial** — return a factorial function using one expression, without referring to `make_anonymous_factorial`.

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd hw/hw03
export PYTHONPATH="$PWD/.grader"
python3 -m pytest                # All doctests, including optional puzzles
python3 -m pytest -k count_coins # One question
python3 -i hw03.py               # Try calls interactively
```

Edit [hw03.py](hw03.py). Doctests check both results and syntax restrictions; each recursive branch needs a stopping case.

## 📚 Read Along

[Composing Programs §1.7](https://composingprograms.com/3ed/recursive-functions/): recursive functions and tree recursion.
