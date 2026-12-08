//// Animator -- an application for program-generated drawings.

import builtins
import data
import drawing
import editor
import errors
import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import lustre
import lustre/attribute as attr
import lustre/effect.{type Effect}
import lustre/element.{type Element}
import lustre/element/html
import lustre/event
import parser
import render
import shape.{type Path}

/// Your app's public address, once you've deployed it in Problem 13, such as
/// "https://your-username.github.io/animator/".
pub const public_url = ""

/// Set to True if you would like your app's URL included in the course gallery.
pub const include_app_in_gallery = False

/// A link to your video from Problem 14, which anyone with the link can watch.
pub const video_url = ""

/// Set to True if you would like your video included in the course gallery.
pub const include_video_in_gallery = False

const default_code =
  "fn draw(shape_slider: Int) -> List(Path) {\n  [Path(Line(Point(0, 0), Point(100, 100)), 0, 10, 2)]\n}\n"

// ── Model ──────────────────────────────────────────────────────────────────────

pub type Model {
  Model(
    // The code in the editor.
    source: String,
    // Whether the code editor is shown.
    code_open: Bool,
    output: String,
    shape_slider: Int,
    speed: Float,
    library: data.Library,
    naming_drawing: Bool,
  )
}

pub type Msg {
  SetCode(String)
  SetShapeSlider(String)
  SetSpeed(String)
  LibraryLoaded(data.Library)
  SelectDrawing(String)
  DrawingNamed(String)

  // Layout controls
  ToggleCode
}

// ── Init ───────────────────────────────────────────────────────────────────────

pub fn init(_flags: Nil) -> #(Model, Effect(Msg)) {
  #(
    Model(
      source: "",
      code_open: True,
      output: "",
      shape_slider: 10,
      speed: 1.0,
      library: data.defaults(),
      naming_drawing: False,
    ),
    // Effects that happen automatically at the start go here.
    effect.from(fn(dispatch) { dispatch(LibraryLoaded(data.load())) }),
  )
}

// Parse and evaluate a draw function at the given shape-slider value, returning
// the rendered paths on success, or a human-readable message on failure.
fn run_source(shape_slider: Int, source: String) -> Result(List(Path), String) {
  case parser.parse_program(source, builtins.global_frame()) {
    Error(msg) -> Error(msg)
    Ok(program) ->
      drawing.try_draw(shape_slider, program)
      // Convert Error(EvalError) to Error(String) with a useful error message.
      |> result.map_error(errors.error_message)
  }
}

// ── Update ─────────────────────────────────────────────────────────────────────

pub fn update(model: Model, msg: Msg) -> #(Model, Effect(Msg)) {
  case msg {
    ToggleCode -> #(Model(..model, code_open: !model.code_open), effect.none())

    // After each keystroke in the editor, evaluate user code and report errors.
    SetCode(text) -> {
      let library = data.update_source(model.library, text)
      let #(model, drawing_effect) =
        update_drawing(
          Model(..model, source: text, library: library),
          True,
          False,
        )
      #(
        model,
        effect.batch([
          effect.from(fn(_dispatch) { data.save(library) }),
          drawing_effect,
        ]),
      )
    }

    LibraryLoaded(library) -> open_drawing(model, library)

    SelectDrawing("action:new") -> #(
      Model(..model, naming_drawing: True),
      effect.after_paint(fn(dispatch, _root) {
        dispatch(DrawingNamed(data.prompt_drawing_name()))
      }),
    )

    SelectDrawing(value) -> {
      case string.starts_with(value, "drawing:") {
        True -> {
          let name = string.drop_start(value, string.length("drawing:"))
          case data.select(model.library, name) {
            Ok(library) -> open_drawing(model, library)
            Error(_) -> #(model, effect.none())
          }
        }
        False -> #(model, effect.none())
      }
    }

    DrawingNamed(name) -> {
      let model = Model(..model, naming_drawing: False)
      case string.trim(name) {
        "" -> #(model, effect.none())
        name -> open_drawing(model, data.add(model.library, name, default_code))
      }
    }

    SetShapeSlider(text) ->
      case int.parse(text) {
        Ok(value) ->
          update_drawing(Model(..model, shape_slider: value), False, False)
        Error(_) -> #(model, effect.none())
      }

    SetSpeed(text) ->
      // Range inputs may omit the decimal point for whole-number speeds.
      case
        float.parse(text)
        |> result.try_recover(fn(_) {
          int.parse(text) |> result.map(int.to_float)
        })
      {
        Ok(rate) -> #(
          Model(..model, speed: rate),
          effect.from(fn(_dispatch) { render.set_speed(rate) }),
        )
        Error(_) -> #(model, effect.none())
      }
  }
}

// Code edits restart playback; shape changes keep the current clock and speed.
fn update_drawing(
  model: Model,
  restart: Bool,
  clear_on_error: Bool,
) -> #(Model, Effect(Msg)) {
  case run_source(model.shape_slider, model.source) {
    Ok(paths) -> {
      let rendered =
        list.map(paths, fn(path) { render.render_path(path, "#cfe3ff") })
      #(
        Model(..model, output: ""),
        effect.from(fn(_dispatch) {
          render.set_drawing(rendered)
          case restart {
            True -> render.reset_clock()
            False -> Nil
          }
        }),
      )
    }
    // Opening a broken drawing clears the canvas; editing one preserves it.
    Error(message) -> #(Model(..model, output: message), case clear_on_error {
      True ->
        effect.from(fn(_dispatch) {
          render.set_drawing([])
          render.reset_clock()
        })
      False -> effect.none()
    })
  }
}

// Mounting an editor does not evaluate its initial source, so do both here.
fn open_drawing(model: Model, library: data.Library) -> #(Model, Effect(Msg)) {
  let source = data.source(library)
  let #(model, drawing_effect) =
    update_drawing(
      Model(..model, library: library, source: source, naming_drawing: False),
      True,
      True,
    )
  #(
    model,
    effect.batch([
      editor.mount(source, SetCode),
      drawing_effect,
      effect.from(fn(_dispatch) { data.save(library) }),
    ]),
  )
}

// ── View ──────────────────────────────────────────────────────────────────
//
// Two side-by-side panes: the code editor on the left and its rendered output on
// the right. The code column can be hidden to expand the right pane.

pub fn view(model: Model) -> Element(Msg) {
  let app_class = case model.code_open {
    True -> "app"
    False -> "app code-hidden"
  }
  // The code column still exists even when hidden (CSS collapses it) so the
  // mounted CodeMirror editor keeps its state across show/hide.
  html.div([attr.class(app_class)], [
    html.div([attr.class("code-col")], [
      editor.view_panel(ToggleCode),
    ]),
    html.div([attr.class("animation-col")], [
      view_anim(model),
      view_controls(model),
    ]),
  ])
}

fn view_anim(model: Model) -> Element(Msg) {
  html.div([attr.class("canvas-area")], [
    view_reveal_code(model),
    html.canvas([attr.id("animation-canvas"), attr.class("canvas")]),
    case model.output {
      "" -> element.none()
      message ->
        html.pre([attr.class("output"), attr.role("alert")], [
          html.text(message),
        ])
    },
  ])
}

fn view_controls(model: Model) -> Element(Msg) {
  html.div([attr.class("controls")], [
    html.label([attr.for("drawing-select")], [
      html.text("Drawing"),
      html.select(
        [
          attr.id("drawing-select"),
          attr.attribute("data-test-id", "drawing-select"),
          attr.value(case model.naming_drawing {
            True -> "action:new"
            False -> "drawing:" <> model.library.selected
          }),
          event.on_input(SelectDrawing),
        ],
        list.append(
          list.map(model.library.drawings, fn(drawing) {
            html.option(
              [
                attr.value("drawing:" <> drawing.0),
                attr.selected(
                  !model.naming_drawing && drawing.0 == model.library.selected,
                ),
              ],
              drawing.0,
            )
          }),
          [
            html.option(
              [attr.value("action:new"), attr.selected(model.naming_drawing)],
              "New drawing…",
            ),
          ],
        ),
      ),
    ]),
    html.label([attr.for("shape-slider")], [
      html.text("Shape: " <> int.to_string(model.shape_slider)),
      html.input([
        attr.id("shape-slider"),
        attr.attribute("data-test-id", "shape-slider"),
        attr.type_("range"),
        attr.min("0"),
        attr.max("100"),
        attr.step("1"),
        attr.value(int.to_string(model.shape_slider)),
        event.on_input(SetShapeSlider),
      ]),
    ]),
    html.label([attr.for("speed-slider")], [
      html.text("Speed: " <> float.to_string(model.speed) <> "×"),
      html.input([
        attr.id("speed-slider"),
        attr.attribute("data-test-id", "speed-slider"),
        attr.type_("range"),
        attr.min("-3"),
        attr.max("3"),
        attr.step("0.1"),
        attr.value(float.to_string(model.speed)),
        event.on_input(SetSpeed),
      ]),
    ]),
  ])
}

// The button that brings the code column back, overlaid on the top-left of the
// right pane. Nothing is rendered while the column is already showing (its own
// header holds the button that hides it).
fn view_reveal_code(model: Model) -> Element(Msg) {
  case model.code_open {
    True -> element.none()
    False ->
      html.button(
        [
          attr.class("icon-btn reveal-code"),
          attr.attribute("title", "Show code"),
          event.on_click(ToggleCode),
        ],
        [html.text("⟩")],
      )
  }
}

// ── Main ───────────────────────────────────────────────────────────────────────

pub fn main() -> Nil {
  let app = lustre.application(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}
