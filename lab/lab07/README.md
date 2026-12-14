# ⏭️ Lab 7: Iterators and Generators

Consume iterators carefully and produce values lazily with `yield`. Practice sequences that continue indefinitely.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab07](https://cs61a.org/fa26/labs/lab07/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🔮 WWPD: Iterators | Trace `iter`, `next`, and iterator consumption. |
| 2 | 🔢 Count Occurrences | Count `x` among the next `n` items, advancing only that far. |
| 3 | 🔂 Repeated | Find the first value repeated `k` times consecutively, consuming as few items as possible. |
| 4 | 🧊 Infinite Hailstone | Yield the hailstone sequence forever, including the repeating `1, 4, 2` cycle. |
| 5 | 🤝 Merge | Merge two increasing infinite iterators in order, removing duplicates. |

## 🌟 Optional Practice

- **Q6: Squares** — yield combinations of perfect squares at least `k * k` that sum to `total`.
- **Q7: WWPD: Mutation** — trace how mutations affect shared objects.

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab07
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --unlock          # Unlock WWPD examples
python3 -m pytest                  # All tests, including optional practice
python3 -m pytest -k repeated      # One function
python3 -i lab07.py                # Try calls interactively
```

Edit [lab07.py](lab07.py); keep [tests/](tests/) unchanged. Inspect infinite generators with a few `next()` calls instead of converting them to lists.
