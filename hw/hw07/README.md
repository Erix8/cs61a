# ✨ Homework 7: Gleam

Bring recursion and higher-order functions to Gleam. Practice pattern matching, list processing, and efficient recursive calls.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — HW07](https://cs61a.org/fa26/hw/hw07/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | ⚡ Powers | Compute `base` raised to a nonnegative exponent using multiplication and logarithmically many recursive calls. |
| 2 | 🔍 Smallest Factor | Return the smallest divisor greater than `1` for integer `n > 1`. |
| 3 | 📉 Minimize | Minimize `key(k)` over `[start, end)`, breaking ties toward smaller `k`; implement `sqrt` with a one-line call to `min`. |
| 4 | 👯 Pairs | Check for adjacent equal pairs; the empty list qualifies. |
| 5 | 📈 Longest Increasing Sublist | Return the unique longest strictly increasing subsequence, preserving order while allowing gaps. |

## 🧪 Run & Check

Use Gleam 1.14+ and Node.js. From the repo root:

```bash
cd hw/hw07
gleam test          # All tests
gleam test -- pow   # One question
gleam test -- score # All questions with a score summary
gleam run           # Run main()
```

Edit [src/hw07.gleam](src/hw07.gleam); keep [test/](test/) unchanged. Add trial calls to `main()` and use `echo` to inspect values.

## 📚 Read Along

[Lab 08: Gleam Lists](https://cs61a.org/fa26/labs/lab08/): installation, pattern matching, and list recursion.
