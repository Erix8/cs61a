# 🔁 Homework 2: Higher-Order Functions

Treat functions as inputs and outputs. Practice accumulation, repeated application, and composition.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — HW02](https://cs61a.org/fa26/hw/hw02/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | ✖️ Product | Multiply `term(1)` through `term(n)`. |
| 2 | 🧮 Accumulate | Combine terms with `fuse` and `start`; express summation and product as single-line calls to `accumulate`. |
| 3 | 🔂 Make Repeater | Return a function that applies `f` to its input `n` times. |
| 4 | 🪞 Composite Identity Function | Return a function that checks whether `f(g(x)) == g(f(x))`. |

## 🌟 Just for Fun

**Q5: Church Numerals** — represent numbers using functions; implement conversion, addition, multiplication, and exponentiation.

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd hw/hw02
export PYTHONPATH="$PWD/.grader"
python3 -m pytest                   # All doctests, including the optional puzzle
python3 -m pytest -k make_repeater   # One question
python3 -i hw02.py                  # Try calls interactively
```

Edit [hw02.py](hw02.py). For `accumulate`, `n == 0` returns `start`; a repeater returns a callable.

## 📚 Read Along

[Composing Programs §1.6](https://composingprograms.com/3ed/higher-order-functions/): higher-order functions.
