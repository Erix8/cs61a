# 🔁 Lab 2: Higher-Order Functions

Pass functions around, return new functions, and trace the environments they capture.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab02](https://cs61a.org/fa26/labs/lab02/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | ⚡ WWPD: Short-Circuiting | Predict how `and` and `or` select values. |
| 2 | 🔮 WWPD: Higher-Order Functions | Trace function calls and returned functions. |
| 3 | 🐑 WWPD: Lambda | Follow anonymous functions and nested calls. |
| 4 | 🛤️ Piecewise | Return a function using `f(x)` below boundary `b`, otherwise `g(x)`. |
| 5 | 🔢 Count Cond | Return a counter for values `i` from `1` to `n` satisfying `condition(n, i)`. |
| 6 | 🗺️ HOF Diagram Practice | Draw the environment diagram for the code on the course page. |
| 7 | 📝 Week 3 Survey | Official course survey; the local survey check is already stubbed for practice. |

## 🌟 Optional Practice

**Q8: I Heard You Liked Functions...** — implement `cycle`, returning functions that apply `f1`, `f2`, and `f3` repeatedly for `n` calls.

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab02
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --unlock          # Unlock WWPD examples
python3 -m pytest                  # All tests, including cycle
python3 -m pytest -k count_cond    # One function
python3 -i lab02.py                # Try calls interactively
```

Edit [lab02.py](lab02.py); keep [tests/](tests/) unchanged. Returned functions retain access to the enclosing call's arguments.
