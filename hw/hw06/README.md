# 🏦 Homework 6: Classes

Model bank accounts and a card game with classes. Practice inheritance, instance state, and method overrides.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — HW06](https://cs61a.org/fa26/hw/hw06/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 📝 Mid-Semester Feedback | Official course survey; the local `midsem_survey` check is already stubbed for practice. |
| 2 | 💳 Free Checking | Add `time_to_retire` without changing the balance; charge withdrawal fees after two free attempts. |
| 3 | 🥒 Cucumber | Complete `Round`: track turns, reject invalid plays, and record the winner of a completed round. |

## 🌟 Optional Practice

**Q4: Cat** — extend `Pet` with greetings, hunger, and eating; update `fullness` and `is_hungry` together.

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd hw/hw06
export PYTHONPATH="$PWD/.grader"
python3 -m pytest                 # All doctests, including Cat
python3 -m pytest -k FreeChecking # One class
python3 -i hw06.py                # Try calls interactively
```

Edit [hw06.py](hw06.py). Failed withdrawals still use a free attempt; tied highest cards give control to the latest player.

## 📚 Read Along

[Composing Programs §2.5](https://composingprograms.com/3ed/object-oriented-programming/): object-oriented programming.
