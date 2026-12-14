# 🌳 Lab 5: Trees

Build, search, and prune recursive trees. Combine branch results while keeping track of leaves and paths.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab05](https://cs61a.org/fa26/labs/lab05/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🌱 Sprout Leaves | Return a tree with new leaves added at each original leaf. |
| 2 | 🛤️ Path Sum | Check for a root-to-leaf path whose labels total `n`. |
| 3 | ✂️ Pruning Leaves | Remove original leaves labeled with values in `vals`; return `None` if nothing remains. |

## 🌟 Optional Practice

**Q4: Perfectly Balanced** — implement `sum_tree` and `balanced`; every branch must have the same total and itself be balanced.

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab05
export PYTHONPATH="$PWD/.grader"
python3 -m pytest                 # All doctests, including optional practice
python3 -m pytest -k pathsum      # One function
python3 -i lab05.py               # Try calls interactively
```

Edit [lab05.py](lab05.py); [tree.py](tree.py) provides `Tree` and `is_leaf`. A path for `pathsum` must reach a leaf; pruning does not repeatedly remove newly exposed leaves.
