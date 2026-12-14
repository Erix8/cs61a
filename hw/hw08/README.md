# 🔢 Homework 8: Interpreters

Build a small arithmetic interpreter in Gleam. Turn expression trees into strings and values, then validate and apply user functions.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — HW08](https://cs61a.org/fa26/hw/hw08/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 📝 Expression to String | Format expressions with parentheses around each binary operation and spaces around its operator. |
| 2 | 🧮 Evaluate | Evaluate with variable bindings; return `Ok(value)` or a missing-name error. |
| 3 | 🛠️ Making Functions | Find duplicate parameters and unbound variables; create a `UserFn` only when valid. |
| 4 | ▶️ Applying Functions | Bind arguments to parameters and evaluate the body; report argument-count and missing-name errors. |

## 🧪 Run & Check

Use Gleam 1.14+ and Node.js. From the repo root:

```bash
cd hw/hw08
gleam test          # All tests
gleam test -- eval  # One question
gleam test -- score # All questions with a score summary
gleam run           # Run main()
```

Edit [src/hw08.gleam](src/hw08.gleam); keep [test/](test/) unchanged. `Binary` stores the operator first; function errors list each offending name once.

## 📚 Read Along

[HW08: Evaluating Arithmetic Expressions](https://cs61a.org/fa26/hw/hw08/#evaluating-arithmetic-expressions): expression types, bindings, and error handling.
