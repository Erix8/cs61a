# 🐷 Project 1: The Game of Hog

A two-player dice game with a simulator, playable interfaces, and competing strategies. Practice control flow, higher-order functions, and experiments with randomness.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Hog](https://cs61a.org/fa26/projects/hog/).

## 🎲 How It Plays

Take turns choosing **0–10 dice**. The first player to finish a turn with at least **100 points** wins.

| Rule | Effect |
| ---- | ------ |
| 😢 Sow Sad | Any roll of `1` makes the entire turn worth just `1` point. Otherwise, add the rolls. |
| 🐗 Boar Brawl | Roll zero dice for `max(1, 3 * abs(opponent_tens - player_ones))` points. |
| 🐽 Sus Fuss | If the updated total has exactly 3 or 4 factors, advance it to the next prime. |

![The Game of Hog](image.png)

## 🧩 Project Map

| Part | Focus |
| ---- | ----- |
| 🏗️ Phase 1 · Q0–Q5 | Understand dice, implement scoring rules, and simulate alternating turns. |
| 🧠 Phase 2 · Q6–Q11 | Build strategy functions, estimate average scores, and compare win rates. |
| 🌟 Optional · Q12 | Improve `final_strategy` and test it against a baseline. |

A strategy receives both players' scores and returns how many dice to roll. The GUI supports two human players or a match against a strategy from `hog.py`.

## 🚀 Play & Explore

Use Python 3.12+. From the repo root:

```bash
cd proj/hog
python3 hog_gui.py       # Play in the browser
```

The GUI opens a local page, normally at [localhost:31415](http://localhost:31415); check the printed URL if that port is busy. Press Ctrl-C to stop the server.

Other ways to explore, from the same folder:

```bash
python3 hog_ui.py -n 1   # Terminal game against always_roll_5
python3 hog_ui.py -n 2   # Two human players in the terminal
python3 hog.py -r        # Run strategy experiments
```

Experiment results are estimates and vary between runs.

## 🧪 Run & Check

In a macOS/Linux terminal, from `proj/hog`:

```bash
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --score       # Full suite with a score summary
python3 -m pytest -k q01        # One question
python3 -m pytest -k q01 --unlock # Unlock predictions if needed
```

Run tests again after unlocking. Edit [hog.py](hog.py); [dice.py](dice.py) supplies random and deterministic dice, while [hog_ui.py](hog_ui.py) and [hog_gui.py](hog_gui.py) provide the interfaces. Keep [tests/](tests/) unchanged.
