# 🧬 Homework 5: List Mutation

Modify nested lists in place and explore subset sums. Track which objects change and which references stay shared.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — HW05](https://cs61a.org/fa26/hw/hw05/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🗺️ Deep Map | Apply `f` to every number in a nested list in place; return `None` and create no new lists. |
| 2 | 🪙 All Odd Sums | Return all distinct odd subset sums of a linked list, sorted in ascending order. |
| 3 | ➕ Adder | Add two numbers stored as digit lists; mutate and return `x`, leaving `y` unchanged. |

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd hw/hw05
export PYTHONPATH="$PWD/.grader"
python3 -m pytest              # All doctests
python3 -m pytest -k deep_map  # One question
python3 -i hw05.py             # Try calls interactively
```

Edit [hw05.py](hw05.py); [link.py](link.py) provides linked lists. Check object identity as well as values: `deep_map` must preserve nested list objects.

## 📚 Read Along

[Composing Programs §2.4](https://composingprograms.com/3ed/mutable-data/): mutable data.
