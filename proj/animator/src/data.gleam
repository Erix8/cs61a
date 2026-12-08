//// The library of saved drawings. A drawing is a name and the source of its draw
//// function.

import examples
import gleam/dynamic/decode
import gleam/int
import gleam/json
import gleam/list
import gleam/result

pub type Library {
  Library(drawings: List(#(String, String)), selected: String)
}

const storage_key = "animator-library"

pub fn defaults() -> Library {
  let assert [#(name, _), ..] = examples.all
  Library(examples.all, name)
}

pub fn source(library: Library) -> String {
  library.drawings
  |> list.find(fn(drawing) { drawing.0 == library.selected })
  |> result.map(fn(drawing) { drawing.1 })
  |> result.unwrap("")
}

pub fn select(library: Library, name: String) -> Result(Library, Nil) {
  case list.any(library.drawings, fn(drawing) { drawing.0 == name }) {
    True -> Ok(Library(..library, selected: name))
    False -> Error(Nil)
  }
}

pub fn update_source(library: Library, text: String) -> Library {
  Library(
    ..library,
    drawings: list.map(library.drawings, fn(drawing) {
      case drawing.0 == library.selected {
        True -> #(drawing.0, text)
        False -> drawing
      }
    }),
  )
}

// Keep existing drawings intact when a requested name is already in use.
pub fn add(library: Library, name: String, text: String) -> Library {
  let name = available_name(library, name, 1)
  Library(list.append(library.drawings, [#(name, text)]), name)
}

fn available_name(library: Library, base: String, number: Int) -> String {
  let candidate = case number {
    1 -> base
    _ -> base <> " (" <> int.to_string(number) <> ")"
  }
  case select(library, candidate) {
    Ok(_) -> available_name(library, base, number + 1)
    Error(_) -> candidate
  }
}

pub fn save(library: Library) -> Nil {
  json.object([
    #("selected", json.string(library.selected)),
    #(
      "drawings",
      json.array(library.drawings, fn(drawing) {
        json.object([
          #("name", json.string(drawing.0)),
          #("source", json.string(drawing.1)),
        ])
      }),
    ),
  ])
  |> json.to_string
  |> storage_set(storage_key, _)
}

pub fn load() -> Library {
  let decoded = {
    use text <- result.try(storage_get(storage_key))
    json.parse(text, library_decoder())
    |> result.map_error(fn(_) { Nil })
  }
  case decoded {
    Ok(Library([#(first, _), ..] as drawings, selected)) -> {
      let library = Library(drawings, selected)
      select(library, selected)
      |> result.unwrap(Library(drawings, first))
    }
    _ -> defaults()
  }
}

fn library_decoder() -> decode.Decoder(Library) {
  let drawing_decoder = {
    use name <- decode.field("name", decode.string)
    use source <- decode.field("source", decode.string)
    decode.success(#(name, source))
  }
  use drawings <- decode.field("drawings", decode.list(drawing_decoder))
  use selected <- decode.field("selected", decode.string)
  decode.success(Library(drawings, selected))
}

// ── localStorage (data_ffi.mjs) ───────────────────────────────────────────────

/// The string stored in localStorage under key, or an Error if there isn't one.
@external(javascript, "./data_ffi.mjs", "storageGet")
pub fn storage_get(key: String) -> Result(String, Nil)

/// Store value in localStorage under key, replacing anything already there. If that
/// isn't possible, this logs the reason to the browser console.
@external(javascript, "./data_ffi.mjs", "storageSet")
pub fn storage_set(key: String, value: String) -> Nil

// ── The new-drawing prompt (data_ffi.mjs) ─────────────────────────────────────

/// Prompt the user to name a new drawing; "" (empty string) means they
/// cancelled or left it blank.
@external(javascript, "./data_ffi.mjs", "promptDrawingName")
pub fn prompt_drawing_name() -> String
