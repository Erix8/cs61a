# 🐜 Project 3: Ants Vs. SomeBees

A tower defense game inspired by Plants vs. Zombies. Deploy ants, manage food, and stop incoming bee waves while practicing inheritance, composition, and mutable state.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Ants](https://cs61a.org/fa26/projects/ants/).

## 🐝 How It Plays

- 🌾 Harvest food to afford defenders, then place them along the tunnels.
- 🍃 Combine ranged attackers, blockers, and protective containers to hold off bees.
- 🌊 Adapt to water tiles and use the Queen to strengthen ants behind her.
- 👑 Defeat every bee to win. A bee reaching home base or the Queen dying ends the game.

![Ants Vs. SomeBees](image.png)

## 🧩 Project Map

| Part | Focus |
| ---- | ----- |
| 🏗️ Phase 1 · Q1–Q3 | Food production, linked places, and basic targeting. |
| 🛡️ Phase 2 · Q4–Q9 | Range limits, Fire/Wall/Hungry ants, containers, Protectors, and Tanks. |
| 🌊 Phase 3 · Q10–Q12 | Water survival, ScubaThrower, and QueenAnt. |
| 🌟 Extra challenges · EC1–EC4 | Slow, Scary, Ninja, and Laser ants with specialized attacks. |

The core model connects `Place` objects into tunnels. `Ant` and `Bee` extend `Insect`; `GameState` coordinates food, deployment, and each turn's actions.

## 🚀 Play & Explore

Use Python 3.12+ and install [uv](https://docs.astral.sh/uv/getting-started/installation/). From the repo root:

```bash
cd proj/ants
uv run python gui.py    # Install GUI dependencies and launch the game
```

The game opens in your browser, normally at [localhost:31415](http://localhost:31415). Check the terminal for the selected port. Refresh to start a new game; press Ctrl-C and relaunch after code changes.

Try a different setup from the same folder:

```bash
uv run python gui.py -d easy               # A gentler swarm
uv run python gui.py -d hard --water       # Hard mode with water
uv run python gui.py -d test --food 20     # Small test wave, extra food
```

Keep one game tab open at a time. GUI dependencies are declared in [pyproject.toml](pyproject.toml) and pinned by [uv.lock](uv.lock).

## 🧪 Run & Check

In a macOS/Linux terminal, from `proj/ants`:

```bash
export PYTHONPATH="$PWD/.grader"
python3 -m pytest --score       # Full suite, including extra challenges
python3 -m pytest -k q08a       # One part of the container-ant problem
python3 -m pytest -k q08a --unlock # Unlock predictions if needed
```

Run tests again after unlocking. Edit [ants.py](ants.py); [ants_plans.py](ants_plans.py) defines attack waves and layouts, and [gui.py](gui.py) serves the interface. Keep [tests/](tests/) unchanged. New ant classes need `implemented = True` to appear in the GUI.
