# 🌳 Homework 4: Recursive Data

Explore data classes, linked lists, and trees. Use recursive structure to combine results and choose between alternatives.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — HW04](https://cs61a.org/fa26/hw/hw04/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | ⚖️ Mobiles | Compute `total_mass` and check equal torque plus balance of every nested structure. |
| 2 | 🔀 Interleave | Alternate two linked lists into a new list, keeping leftovers and leaving inputs unchanged. |
| 3 | 🎒 Knapsack | Return treasures of greatest total worth within the weight limit, preserving input order. |
| 4 | 🫐 Finding Berries! | Check whether any tree node has the label `'berry'`. |
| 5 | 🛤️ Maximum Path Sum | Find the greatest label sum along a path starting at the root; it may stop at any node. |

## 🧪 Run & Check

Use Python 3.12+ for the type aliases and generic functions. From the repo root, in a macOS/Linux terminal:

```bash
cd hw/hw04
export PYTHONPATH="$PWD/.grader"
python3 -m pytest              # All doctests
python3 -m pytest -k knapsack  # One question
python3 -i hw04.py             # Try calls interactively
```

Edit [hw04.py](hw04.py); [link.py](link.py) and [tree.py](tree.py) provide the data structures. The empty linked list is `()`; a root path need not reach a leaf.

## 📚 Read Along

[Composing Programs §2.3](https://composingprograms.com/3ed/compound-data/): compound data.
