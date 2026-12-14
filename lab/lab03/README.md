# 📋 Lab 3: Lists

Explore indexing, comprehensions, and recursive list processing. Practice filtering values and preserving their order.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab03](https://cs61a.org/fa26/labs/lab03/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🔮 WWPD: Lists & Ranges | Predict indexing, slicing, and range results. |
| 2 | 🖨️ Print If | Print elements satisfying `f`; return `None`. |
| 3 | 📏 Close | Count positions where `abs(s[i] - i) <= k`. |
| 4 | 🗺️ WWPD: Comprehensions | Predict generated and filtered lists. |
| 5 | 🟩 Squares Only | Return square roots of perfect-square elements, in order. |
| 6 | 8️⃣ Double Eights | Detect adjacent `8`s recursively; no loops, strings, or `in`. |
| 7 | 🪗 Flatten | Flatten nested lists into a new list, leaving the input unchanged. |

## 🌟 Optional Practice

- **Q8: Ten-Pairs** — recursively count digit pairs totaling `10`; implement `count_digit` without loops too.
- **Q9: Making Onions** — build `make_onion` to check reachability using up to `limit` calls to `f` or `g`.

## 🧪 Run & Check

Use Python 3.12+. From the repo root, in a macOS/Linux terminal:

```bash
cd lab/lab03
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --unlock          # Unlock WWPD examples
python3 -m pytest                  # All doctests + syntax checks
python3 -m pytest -k double_eights # One function + its syntax check
python3 -i lab03.py                # Try calls interactively
```

Edit [lab03.py](lab03.py); keep [tests/](tests/) unchanged. Syntax checks enforce the recursion restrictions.
