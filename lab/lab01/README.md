# 🧭 Lab 1: Functions & Control

Practice expressions, branches, and loops. Keep printed output separate from returned values.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab01](https://cs61a.org/fa26/labs/lab01/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🖨️ Return and Print | Predict output and return values. |
| 2 | 🔮 WWPD: What If? | Trace `if`, `elif`, and `else` branches. |
| 3 | 🔢 Pick a Digit | Return the digit `k` places from the right, starting at `0`, with one return expression. |
| 4 | 🥈 Middle Number | Return the middle of three distinct numbers with one return expression. |
| 5 | 📉 Falling Factorial | Multiply `k` descending factors starting at `n`; depth `0` gives `1`. |
| 6 | ➗ Divisible By k | Print positive multiples of `k` up to `n`, then return their count. |
| 7 | 8️⃣ Double Eights | Detect adjacent `8` digits. |
| 8 | 📝 Syllabus Quiz | Official course policy quiz; no local code. |

## 🌟 Optional Practice

**Q9: Sum Digits** — return the digit sum of a nonnegative integer.

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab01
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --unlock          # Unlock WWPD examples
python3 -m pytest                  # All tests, including optional practice
python3 -m pytest -k falling       # One function
python3 -i lab01.py                # Try calls interactively
```

Edit [lab01.py](lab01.py); keep [tests/](tests/) unchanged. Unlocking records predictions; run tests afterward to check your code.
