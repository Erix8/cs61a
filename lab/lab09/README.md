# ✊ Lab 9: Web Applications

Build a rock-paper-scissors app with Gleam and Lustre. Connect model state, update messages, and clickable views.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Lab09](https://cs61a.org/fa26/labs/lab09/).

## 🧩 Required Questions

| # | Question | Description |
| - | -------- | ----------- |
| 1 | 🔄 Update | Play rounds against the computer, update scores, record choices, and handle reset. |
| 2 | 🎛️ Buttons | Render a button for each choice and send `UserChose` when clicked. |

## 🌟 Optional Practice

- **Q3: History** — browse previous rounds with Previous and Next controls.
- **Q4: Continue from Here** — discard later rounds and resume with scores recalculated.
- **Q5: Extensions** — customize the app with your own features.

## 🧪 Run & Check

Use Gleam 1.14+ and Node.js 22+. From the repo root:

```bash
cd lab/lab09
gleam test          # Full suite, including agent tests
gleam test -- update # One question
gleam test -- score  # All question groups with a score summary
gleam dev            # Serve the app and rebuild after edits
```

Open [localhost:8000](http://localhost:8000), reload after saving, and press Ctrl-C to stop. Use `gleam dev 8001` if port 8000 is busy.

Edit [src/rps.gleam](src/rps.gleam); [src/agent.gleam](src/agent.gleam) supplies the computer strategy. [index.html](index.html) and [rps.css](rps.css) define the page and styles.
