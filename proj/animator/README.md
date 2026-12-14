# 🎨 Project 4: Animator

A browser app that turns small Gleam programs into animated line drawings. Combine an interpreter, a live editor, and a drawing library with Gleam and Lustre.

> 📖 Full instructions and starter zip: [CS 61A Fall 2026 — Animator](https://cs61a.org/fa26/projects/animator/).

## ✏️ What It Does

- 📝 Edit a `draw(shape_slider)` function and see its timed paths animate on a canvas.
- 🎛️ Change the shape parameter or adjust playback speed, including pause at `0` and reverse at negative speeds.
- 🗂️ Switch between examples, create named drawings, and save edits automatically in the browser.
- 🔎 Show parsing and evaluation errors; computation limits stop runaway programs.

![Animator](image.png)

## 🧩 Project Map

| Part | Focus |
| ---- | ----- |
| 🧠 Phase 1 · Q1–Q8 | Variables, calls, lists, bindings, pattern matching, recursion, and closures. |
| 🖼️ Phase 2 · Q9–Q11 | Animate paths, add controls, and persist the drawing library. |
| 🌟 Phase 3 · Q12 | Design an extension, such as new shapes, colors, or interactive behavior. |
| 📦 Q13–Q14 | Publish the app and record a short extension demo. |

The extension description and public app/video links are still placeholders in this checkout.

## 🚀 Run & Explore

Use Gleam 1.14+ and Node.js 22+. From the repo root:

```bash
cd proj/animator
gleam dev              # Serve the app and rebuild after edits
```

Open [localhost:8000](http://localhost:8000), refresh after saving, and press Ctrl-C to stop. Use `gleam dev 8001` for another port.

The app evaluates drawing code in the browser. Its CodeMirror editor loads online resources, so the editor needs an internet connection. Saved drawings use `localStorage`: keep the same hostname and port to find the same library.

## 📐 A Tiny Drawing

Paste this into the app's code editor:

```gleam
fn draw(shape_slider: Int) -> List(Path) {
  [Path(Line(Point(-200, 0), Point(shape_slider * 4, 200)), 0, 20, 3)]
}
```

`Path(shape, start, end, thickness)` schedules a shape; time is measured in tenths of a second. The example draws a line over two seconds. Coordinates are centered on `(0, 0)`, span roughly `-500` to `500`, and increase downward on the y-axis.

## 🧪 Run & Check

From `proj/animator`:

```bash
gleam test -- q1                         # One interpreter question
gleam test -- q1 q2 q3 q4 q5 q6 q7 q8    # Interpreter checks
gleam test -- q9 q10 q11                 # Interface element checks
```

Q9–Q11 only check required interface elements locally; try animation, sliders, switching drawings, and reload persistence in the browser too. Q12 checks the extension description. Q13–Q14 access published app/video links, so they are separate from the local checks above.

## 🗺️ Key Files

| File | Role |
| ---- | ---- |
| [src/app.gleam](src/app.gleam) · [animator.css](animator.css) | Interface state, controls, and layout. |
| [src/parser.gleam](src/parser.gleam) · [src/evaluator.gleam](src/evaluator.gleam) | Parse and evaluate the supported Gleam subset. |
| [src/drawing.gleam](src/drawing.gleam) · [src/render.gleam](src/render.gleam) | Convert program results into animated paths. |
| [src/data.gleam](src/data.gleam) · [src/examples.gleam](src/examples.gleam) | Saved drawings and starting examples. |
| [extension.txt](extension.txt) | Planned extension description. |

Keep [test/](test/) unchanged.
