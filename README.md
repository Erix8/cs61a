# 🪎 My Self-Study CS 61A Coursework

My self-study coursework solutions for **CS 61A: Structure and Interpretation of Computer Programs** (Fall 2026, UC Berkeley). Find the public lectures, textbook, and original handouts on the [course website](https://cs61a.org/fa26/).

> "CS 61A concentrates on the **idea of abstraction**, allowing the programmer to think in terms appropriate to the problem rather than in low-level operations dictated by the computer hardware." -- Course Syllabus

## 🔍 Explore the repository

| Folder | Contents |
| ------ | -------- |
| 🥽 [Lab](lab/README.md) | Guided practice in Python, Gleam, and SQL. |
| 📚 [Hw](hw/README.md) | Homework exercises, **more challenged** than labs. |
| 🦾 [Proj](proj/README.md) | 🐷 Hog · 🐱 Cats · 🐜 Ants · 🎨 Animator. |
| 💯 [Grader](.grader) | Shared Python test tools, linked from assignment folders. |

## 🏹 Quick Start

Install [Python 3.12+](https://www.python.org/downloads/) and [VS Code](https://code.visualstudio.com/) with Microsoft's Python extension; see the official [Lab 00 setup guide](https://cs61a.org/fa26/labs/lab00/). Open each assignment folder directly in VS Code to use its settings.

For later assignments, install [Gleam 1.14+](https://gleam.run/getting-started/installing/) with [Node.js](https://nodejs.org/en/download) for the JavaScript target, and the [SQLite CLI](https://www.sqlite.org/download.html) for SQL.

Run Python tests from an assignment folder (macOS/Linux, starting at the repo root):

```bash
python3 --version                 # 3.12+
export PYTHONPATH="$PWD/.grader"  # Bundled pytest + pytest-grader
cd hw/hw01
python3 -m pytest                 # All tests
python3 -m pytest -k hailstone    # One question
python3 -i hw01.py                # Explore interactively; exit() to leave
```

For Gleam assignments, run `gleam test` in the folder containing `gleam.toml`.

> ❗️ Provenance, Preceptor, and Gradescope submission are unnecessary for self-study practices.
> However, I found that completing assignments **without using AI tools** is more rewarding.

## 🙌 Acknowledgements

Thanks to UC Berkeley's CS 61A staff for the course materials and test tools, and to [John DeNero](denero@berkely.edu) and contributors for [Composing Programs](https://www.composingprograms.com/). Starter code and course materials belong to their respective authors.
