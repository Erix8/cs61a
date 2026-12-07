//// Homework 8: Interpreters.

import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/string

/// The four arithmetic operators: +, -, *, and /.
pub type Operator {
  Add
  Sub
  Mul
  Div
}

/// An expression that can be evaluated.
pub type Expr {
  Var(String)
  N(Int)
  Binary(operator: Operator, left: Expr, right: Expr)
}

/// A variable name must be one letter from a to z.
pub fn is_variable(name: String) -> Bool {
  string.length(name) == 1
  && string.contains("abcdefghijklmnopqrstuvwxyz", name)
}

/// The symbol for each operator.
pub fn symbol(operator: Operator) -> String {
  case operator {
    Add -> "+"
    Sub -> "-"
    Mul -> "*"
    Div -> "/"
  }
}

/// The result of applying an operator to numbers.
pub fn calculate(operator: Operator, a: Int, b: Int) -> Int {
  case operator {
    Add -> a + b
    Sub -> a - b
    Mul -> a * b
    Div -> a / b
  }
}

/// An expression written out, with every Binary expression in parentheses.
pub fn to_string(expr: Expr) -> String {
  case expr {
    Var(var) -> var
    N(n) -> int.to_string(n)
    Binary(operator, left, right) ->
      "("
      <> to_string(left)
      <> " "
      <> symbol(operator)
      <> " "
      <> to_string(right)
      <> ")"
  }
}

pub type EvalError {
  NameNotFound(String)
  // WrongArgumentCount is used later in Q4: apply
  WrongArgumentCount(want: Int, got: Int)
}

/// The value of `expr` when each variable has the value it is bound to in
/// `bindings`, or `NameNotFound(name)` for a variable that isn't bound.
pub fn eval(expr: Expr, bindings: Dict(String, Int)) -> Result(Int, EvalError) {
  case expr {
    Binary(operator, left, right) ->
      case eval(left, bindings), eval(right, bindings) {
        Ok(a), Ok(b) -> Ok(calculate(operator, a, b))
        Error(e), _ | _, Error(e) -> Error(e)
      }
    Var(var) -> {
      case dict.get(bindings, var) {
        Ok(value) -> Ok(value)
        Error(Nil) -> Error(NameNotFound(var))
      }
    }
    N(n) -> Ok(n)
  }
}

/// A function: a list of formal parameters and a body expression.
pub type UserFn {
  UserFn(params: List(String), body: Expr)
}

pub type FnError {
  DuplicateParameterNames(List(String))
  VariablesNotBound(List(String))
}

/// A function with formal parameters `params` and a `body` expression, or an
/// error if a parameter is repeated or the body has a variable that is not a
/// parameter. Each error lists the names involved, without repeats.
pub fn make_fn(params: List(String), body: Expr) -> Result(UserFn, FnError) {
  assert list.all(params, is_variable)
    as "Each parameter must be one letter from a to z"
  case find_duplicates(params) {
    [] ->
      case find_unbound(body, params) {
        [] -> Ok(UserFn(params, body))
        s -> Error(VariablesNotBound(list.unique(s)))
      }
    s -> Error(DuplicateParameterNames(list.unique(s)))
  }
}

/// Every name that appears in `params` more than once.
pub fn find_duplicates(params: List(String)) -> List(String) {
  case params {
    [param, ..rest] -> {
      let rest_duplicates = find_duplicates(rest)
      case list.contains(rest, param) {
        // May list a param name more than once.
        True -> [param, ..rest_duplicates]
        _ -> rest_duplicates
      }
    }
    _ -> []
  }
}

/// Every variable in `expr` that is not one of `params`.
pub fn find_unbound(expr: Expr, params: List(String)) -> List(String) {
  case expr {
    Var(var) -> {
      case list.contains(params, var) {
        False -> [var]
        _ -> []
      }
    }
    Binary(_, left, right) -> {
      let left_unbounds = find_unbound(left, params)
      let right_unbounds = find_unbound(right, params)
      // May list a variable name more than once.
      list.append(left_unbounds, right_unbounds)
    }
    _ -> []
  }
}

/// The value of the body of `f` when each parameter is bound to the argument
/// in the same position in `args`, or an error if the number of arguments is
/// wrong or the body has a variable that isn't a parameter.
pub fn apply(f: UserFn, args: List(Int)) -> Result(Int, EvalError) {
  let params_len = list.length(f.params)
  let args_len = list.length(args)
  case params_len == args_len {
    False -> Error(WrongArgumentCount(params_len, args_len))
    _ -> {
      case eval(f.body, dict.from_list(list.zip(f.params, args))) {
        Ok(result) -> Ok(result)
        Error(e) -> Error(e)
      }
    }
  }
}

pub fn main() {
  echo "Try calling your functions here, then run this code with gleam run"
}
