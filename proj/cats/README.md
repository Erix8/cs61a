# 🐱 Project 2: Cats

**Computer Aided Typing Software**: a typing test with topic selection, speed and accuracy feedback, autocorrect, and multiplayer logic. Practice text processing, recursion, and data abstraction.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Cats](https://cs61a.org/fa26/projects/cats/).

## ⌨️ What It Does

- 🔎 Choose passages by topic, ignoring case and punctuation when matching keywords.
- ⏱️ Measure typing speed using five characters per word, and compare typed words with the source for accuracy.
- 🪄 Suggest nearby dictionary words using recursive difference functions and an edit limit.
- 🏁 Track multiplayer progress and identify who typed each word fastest.

![Computer Aided Typing Software](image.png)

## 🧩 Project Map

| Part | Focus |
| ---- | ----- |
| 📝 Phase 1 · Q1–Q4 | Select passages, filter topics, and calculate accuracy and WPM. |
| 🩹 Phase 2 · Q5–Q7 | Implement autocorrect, substitution distance, and edit distance. |
| 🤝 Phase 3 · Q8–Q10 | Report progress, derive word durations, and assign fastest words. |
| 🌟 Optional extensions | Tune `final_diff` and add memoization for repeated calculations. |

This version's `final_diff` supports adjacent swaps and gives smaller penalties to case and typographic punctuation differences. `score.py` compares corrections against supplied typo examples.

## 🚀 Type & Explore

Use Python 3.12+. From the repo root:

```bash
cd proj/cats
python3 cats_gui.py      # Open the typing GUI
```

The GUI opens at [localhost:31415](http://localhost:31415). Press Ctrl-C to stop the server; run Hog and Cats GUIs separately because they use the same default port.

Other ways to explore, from the same folder:

```bash
python3 cats.py -t               # Terminal typing test
python3 cats.py -t cats kittens  # Filter passages by topic
python3 score.py                 # Evaluate the optional final_diff
```

Multiplayer is disabled locally by default. Set `enable_multiplayer = True` in `cats.py` to use the course matchmaking service; online races depend on that service being available.

## 🧪 Run & Check

In a macOS/Linux terminal, from `proj/cats`:

```bash
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --score       # Full suite with a score summary
python3 -m pytest -k q07        # Edit-distance tests
python3 -m pytest -k q07 --unlock # Unlock predictions if needed
```

Run tests again after unlocking. Edit [cats.py](cats.py); [utils.py](utils.py) provides text helpers, [data/](data/) holds passages and dictionaries, and [cats_gui.py](cats_gui.py) connects the browser interface. Keep [tests/](tests/) unchanged.
