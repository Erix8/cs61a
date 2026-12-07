//// Homework 7: Gleam.

import gleam/int
import gleam/list

/// `base` raised to the power `exp`, where `exp` is a nonnegative integer.
pub fn pow(base: Int, exp: Int) -> Int {
  case exp == 0 {
    True -> 1
    _ if exp % 2 == 0 -> {
      let x = pow(base, exp / 2)
      x * x
    }
    _ -> base * pow(base, exp - 1)
  }
}

/// The smallest factor of `n` greater than 1, where `n` is greater than 1.
pub fn smallest_factor(n: Int) -> Int {
  // Search upward from 2 until answer.
  smallest_factor_helper(n, 2)
}

/// Check the smallest factor of `n` begin from `k`.
fn smallest_factor_helper(n: Int, k: Int) -> Int {
  case k * k > n {
    False ->
      case n % k == 0 {
        True -> k
        _ -> smallest_factor_helper(n, k + 1)
      }
    // Early break instead of deeper recursive calls.
    _ -> n
  }
}

/// The integer `k` from `start` up to (but not including) `end` for
/// which `key(k)` is smallest. If several integers tie for the smallest key
/// value, return the smallest of them. Assume `start` is less than `end`.
pub fn min(start: Int, end: Int, key: fn(Int) -> Int) -> Int {
  // Search upward from key(start) to key(end - 1).
  min_helper(start + 1, end, key, start, key(start))
}

fn min_helper(
  start: Int,
  end: Int,
  key: fn(Int) -> Int,
  old_k: Int,
  old_v: Int,
) -> Int {
  case start >= end {
    True -> old_k
    False -> {
      let k = start
      // key is called at most once on each input.
      let new_v = key(k)
      // Only update k when key(k) < key(old_k).
      case new_v < old_v {
        // Use tail recursive.
        True -> min_helper(start + 1, end, key, k, new_v)
        _ -> min_helper(start + 1, end, key, old_k, old_v)
      }
    }
  }
}

/// The positive integer whose square is closest to `n`, where `n` is positive.
pub fn sqrt(n: Int) -> Int {
  min(1, n, fn(x) { int.absolute_value(n - { x * x }) })
}

/// Whether `s` is made up of adjacent pairs of equal elements.
/// An empty list is, but a list with an odd length is not.
pub fn pairs(s: List(a)) -> Bool {
  case s {
    [] -> True
    [_] -> False
    [x1, x2, ..rest] if x1 == x2 -> pairs(rest)
    _ -> False
  }
}

/// The longest sublist of `s` whose elements are strictly increasing.
/// Assume that this longest sublist is unique.
pub fn longest_increasing(s: List(Int)) -> List(Int) {
  case s {
    [] | [_] -> s
    [first, ..rest] -> {
      let with_first = [
        first,
        ..longest_increasing(list.filter(rest, fn(x) { x > first }))
      ]
      let without_first = longest_increasing(rest)
      // Find the LONGEST sublist.
      case list.length(with_first) < list.length(without_first) {
        True -> without_first
        _ -> with_first
      }
    }
  }
}

pub fn main() {
  echo "Try calling your functions here, then run this code with gleam run"
}
