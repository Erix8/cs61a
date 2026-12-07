//// Tests for the computer's strategy.

import agent.{type Choice, Paper, Rock, Round, Scissors}
import gleam/list

pub fn agent_first_choice_test() -> Nil {
  assert agent.computer_choice([]) == Paper
}

/// Rounds in which you made each of choices, against a computer that chose
/// computer every time.
fn rounds(choices: List(Choice), computer: Choice) -> List(agent.Round) {
  list.map(choices, fn(you) { Round(you:, computer:) })
}

pub fn agent_counters_recent_choices_test() -> Nil {
  // Rounds are listed most recent first.
  assert agent.computer_choice(rounds([Rock, Rock, Rock], Scissors)) == Paper
  assert agent.computer_choice(rounds([Paper], Rock)) == Scissors
  // Only the last 10 rounds count.
  let history = list.append(list.repeat(Scissors, 10), list.repeat(Rock, 50))
  use _ <- list.each(list.repeat(Nil, 20))
  assert agent.computer_choice(rounds(history, Paper)) == Rock
}

pub fn agent_is_random_test() -> Nil {
  // Each of your recent choices is countered some of the time.
  let choices =
    list.repeat(Nil, 100)
    |> list.map(fn(_) { agent.computer_choice(rounds([Rock, Paper], Rock)) })
  assert list.contains(choices, Paper)
  assert list.contains(choices, Scissors)
  assert !list.contains(choices, Rock)
}
