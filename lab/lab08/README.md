# ✨ Lab 8: Gleam Lists

Get started with Gleam's pattern matching and immutable lists. Use recursion to search choices and reshape sequences.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab08](https://cs61a.org/fa26/labs/lab08/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🧩 Perfect Fit | Check whether exactly `n` distinct positive perfect squares sum to `total`. |
| 2 | 🧹 Remove | Return the elements unequal to `x`, preserving order. |
| 3 | 👯 Pair Up | Group items into pairs; use a final triple for odd lengths of at least three. |

## 🌟 Optional Practice

**Q4: Increasing Rope** — implement `up` to split a positive integer's digits into the fewest strictly increasing lists.

## 🧪 Run & Check

Use Gleam 1.14+ and Node.js 22+; the course page includes installation steps. From the repo root:

```bash
cd lab/lab08
gleam test               # All tests, including Increasing Rope
gleam test -- perfect_fit # One question
gleam test -- score       # All questions with a score summary
gleam run                 # Run main()
```

Edit [src/lab08.gleam](src/lab08.gleam); keep [test/](test/) unchanged. For `pair_up`, inputs shorter than two items produce `[s]`, including `[[]]` for an empty input.
