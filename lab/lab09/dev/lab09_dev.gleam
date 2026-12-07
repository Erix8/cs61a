//// `gleam dev` serves the app at http://localhost:8000 (or `gleam dev 8001` for
//// another port) and rebuilds it whenever a source file changes. The work is in
//// lab09_dev_ffi.mjs.

const default_port = 8000

@external(javascript, "./lab09_dev_ffi.mjs", "start")
fn start(default_port: Int) -> Nil

pub fn main() -> Nil {
  start(default_port)
}
