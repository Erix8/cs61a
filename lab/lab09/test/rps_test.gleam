//// Tests for the rock-paper-scissors app.

import agent.{Paper, Rock, Round, Scissors}
import gleam/int
import gleam/list
import gleam/string
import lustre/dev/query
import lustre/dev/simulate.{type Simulation}
import lustre/element
import rps.{UserChose, UserClickedReset}

/// The model after choosing each of choices in order, starting from init.
fn play(choices: List(agent.Choice)) -> rps.Model {
  use model, choice <- list.fold(choices, rps.init(Nil))
  rps.update(model, UserChose(choice))
}

/// Each player's score and the rounds played so far, ignoring any other fields
/// of the model (such as ones you add for history).
fn scores(model: rps.Model) -> #(Int, Int, List(agent.Round)) {
  #(model.your_score, model.computer_score, model.rounds)
}

pub fn update_first_round_test() -> Nil {
  // The computer plays paper in the first round.
  assert scores(play([Rock])) == #(0, 1, [Round(Rock, Paper)])
  assert scores(play([Paper])) == #(0, 0, [Round(Paper, Paper)])
  assert scores(play([Scissors])) == #(1, 0, [Round(Scissors, Paper)])
}

pub fn update_rounds_test() -> Nil {
  // After you choose scissors, the computer counters scissors with rock.
  assert scores(play([Scissors, Scissors, Paper]))
    == #(2, 1, [
      Round(Paper, Rock),
      Round(Scissors, Rock),
      Round(Scissors, Paper),
    ])
}

pub fn update_uses_agent_test() -> Nil {
  let choices = [Rock, Paper, Scissors, Rock, Rock, Paper, Scissors, Paper]
  use _ <- list.each(list.repeat(Nil, 20))
  let rounds = list.reverse(play(choices).rounds)
  assert list.map(rounds, fn(round) { round.you }) == choices
  // Each round, the computer counters one of your earlier choices.
  use round, i <- list.index_map(rounds)
  let earlier = list.take(choices, i)
  assert i == 0
    || list.contains(list.map(earlier, agent.counter), round.computer)
}

pub fn update_scores_test() -> Nil {
  let choices = [Rock, Paper, Scissors, Rock, Rock, Paper, Scissors, Paper]
  use _ <- list.each(list.repeat(Nil, 20))
  let model = play(choices)
  assert list.length(model.rounds) == 8
  let wins = fn(a, b) {
    list.count(model.rounds, fn(round) { rps.beats(a(round), b(round)) })
  }
  let you = fn(round: agent.Round) { round.you }
  let computer = fn(round: agent.Round) { round.computer }
  assert model.your_score == wins(you, computer)
  assert model.computer_score == wins(computer, you)
}

pub fn update_reset_test() -> Nil {
  assert rps.update(play([Rock, Paper]), UserClickedReset) == rps.init(Nil)
}

/// The button whose text is the emoji for choice.
fn button(choice: agent.Choice) -> query.Query {
  query.element(
    matching: query.tag("button") |> query.and(query.text(rps.emoji(choice))),
  )
}

pub fn view_buttons_test() -> Nil {
  let buttons = rps.view_buttons()
  assert list.length(query.find_all(buttons, query.element(query.tag("button"))))
    == 3
  assert query.find(buttons, button(Rock)) |> is_ok
  assert query.find(buttons, button(Paper)) |> is_ok
  assert query.find(buttons, button(Scissors)) |> is_ok
}

pub fn view_buttons_click_test() -> Nil {
  let model =
    simulate.simple(rps.init, rps.update, rps.view)
    |> simulate.start(Nil)
    |> simulate.click(on: button(Scissors))
    |> simulate.click(on: button(Scissors))
    |> simulate.click(on: button(Paper))
    |> simulate.model
  assert scores(model)
    == #(2, 1, [
      Round(Paper, Rock),
      Round(Scissors, Rock),
      Round(Scissors, Paper),
    ])
}

fn is_ok(result: Result(a, b)) -> Bool {
  case result {
    Ok(_) -> True
    Error(_) -> False
  }
}

// --- History (Q3) and Continue from here (Q4) ---
//
// These tests use only the page, never the model, so any model that tracks
// the displayed round works. They click buttons by their text, and expect a
// button that isn't available to be disabled (or absent).

/// A simulated app, before any rounds have been played.
fn start() -> Simulation(rps.Model, rps.Message) {
  simulate.simple(rps.init, rps.update, rps.view)
  |> simulate.start(Nil)
}

/// The button with this text, such as "Previous round".
fn control(label: String) -> query.Query {
  query.element(matching: query.tag("button") |> query.and(query.text(label)))
}

/// Whether the page has a button with this text that isn't disabled.
fn available(sim: Simulation(rps.Model, rps.Message), label: String) -> Bool {
  case query.find(simulate.view(sim), control(label)) {
    Ok(button) -> !query.matches(button, query.attribute("disabled", ""))
    Error(Nil) -> False
  }
}

/// Click the button with this text, which must be available.
fn press(
  sim: Simulation(rps.Model, rps.Message),
  label: String,
) -> Simulation(rps.Model, rps.Message) {
  assert available(sim, label) as { "\"" <> label <> "\" is not available" }
  simulate.click(sim, on: control(label))
}

/// Click the button for a choice, playing a round.
fn choose(
  sim: Simulation(rps.Model, rps.Message),
  choice: agent.Choice,
) -> Simulation(rps.Model, rps.Message) {
  simulate.click(sim, on: button(choice))
}

/// The HTML of the first element with this class, or "" if there is none.
fn html_of(sim: Simulation(rps.Model, rps.Message), class: String) -> String {
  case query.find(simulate.view(sim), query.element(query.class(class))) {
    Ok(found) -> element.to_string(found)
    Error(Nil) -> ""
  }
}

/// What the page shows after a round: its hands and the scoreboard.
type Shown {
  Shown(hands: String, scoreboard: String)
}

fn shown(sim: Simulation(rps.Model, rps.Message)) -> Shown {
  Shown(hands: html_of(sim, "hands"), scoreboard: html_of(sim, "scoreboard"))
}

/// Play each choice in order, recording what the page shows after each round.
/// Returns the simulation and those records, most recent first.
fn play_all(
  choices: List(agent.Choice),
) -> #(Simulation(rps.Model, rps.Message), List(Shown)) {
  use #(sim, shows), choice <- list.fold(choices, #(start(), []))
  let sim = choose(sim, choice)
  #(sim, [shown(sim), ..shows])
}

/// The message shown when viewing the round n rounds ago.
fn ago(n: Int) -> String {
  case n {
    1 -> "(1 round ago)"
    _ -> "(" <> int.to_string(n) <> " rounds ago)"
  }
}

fn page(sim: Simulation(rps.Model, rps.Message)) -> String {
  element.to_string(simulate.view(sim))
}

/// Check that the page shows the round n rounds ago, out of the rounds in
/// history (most recent first), with the latest scores in scoreboard.
fn check_back(
  sim: Simulation(rps.Model, rps.Message),
  n: Int,
  history: List(Shown),
  scoreboard: String,
) -> Nil {
  let assert [round, ..] = list.drop(history, n)
  assert html_of(sim, "hands") == round.hands
    as { "the page should show the round " <> ago(n) }
  assert html_of(sim, "scoreboard") == scoreboard
    as "the scores should not change while viewing past rounds"
  case n {
    0 -> {
      assert !string.contains(page(sim), "ago)")
        as "no \"ago\" message should appear for the latest round"
    }
    _ -> {
      assert string.contains(page(sim), ago(n))
        as { "the page should say " <> ago(n) }
    }
  }
  assert available(sim, "Previous round") == { n + 1 < list.length(history) }
    as "\"Previous round\" should be available when an earlier round exists"
  assert available(sim, "Next round") == { n > 0 }
    as "\"Next round\" should be available when viewing a previous round"
}

pub fn history_available_test() -> Nil {
  let sim = start()
  assert !available(sim, "Previous round")
  assert !available(sim, "Next round")
  let sim = choose(sim, Rock)
  assert !available(sim, "Previous round")
  assert !available(sim, "Next round")
  let sim = choose(sim, Paper)
  assert available(sim, "Previous round")
  assert !available(sim, "Next round")
  let sim = press(sim, "Previous round")
  assert !available(sim, "Previous round")
  assert available(sim, "Next round")
  // Starting over forgets which round was displayed.
  let sim = press(sim, "Start over")
  assert !available(sim, "Previous round")
  assert !available(sim, "Next round")
  assert !string.contains(page(sim), "ago)")
}

pub fn history_previous_next_test() -> Nil {
  let #(sim, history) = play_all([Rock, Paper, Scissors, Rock, Paper])
  let assert [latest, ..] = history
  let check = fn(sim, n) { check_back(sim, n, history, latest.scoreboard) }
  check(sim, 0)
  let sim = press(sim, "Previous round")
  check(sim, 1)
  let sim = press(sim, "Previous round")
  check(sim, 2)
  let sim = press(sim, "Next round")
  check(sim, 1)
  let sim = press(sim, "Previous round")
  check(sim, 2)
  let sim = press(sim, "Previous round")
  check(sim, 3)
  let sim = press(sim, "Previous round")
  check(sim, 4)
  let sim = press(sim, "Next round")
  check(sim, 3)
  let sim = press(sim, "Next round")
  check(sim, 2)
  let sim = press(sim, "Next round")
  check(sim, 1)
  let sim = press(sim, "Next round")
  check(sim, 0)
}

pub fn history_new_round_test() -> Nil {
  let #(sim, history) = play_all([Rock, Paper, Scissors])
  let sim = press(sim, "Previous round")
  let sim = press(sim, "Previous round")
  // A new round is displayed, after all the earlier rounds.
  let sim = choose(sim, Rock)
  let history = [shown(sim), ..history]
  let assert [latest, ..] = history
  let check = fn(sim, n) { check_back(sim, n, history, latest.scoreboard) }
  check(sim, 0)
  let sim = press(sim, "Previous round")
  check(sim, 1)
  let sim = press(sim, "Previous round")
  check(sim, 2)
  let sim = press(sim, "Previous round")
  check(sim, 3)
}

pub fn continue_available_test() -> Nil {
  let #(sim, _) = play_all([Rock, Paper, Scissors])
  assert !available(sim, "Continue from here")
  let sim = press(sim, "Previous round")
  assert available(sim, "Continue from here")
  let sim = press(sim, "Previous round")
  assert available(sim, "Continue from here")
  let sim = press(sim, "Continue from here")
  assert !available(sim, "Continue from here")
}

pub fn continue_from_here_test() -> Nil {
  let #(sim, history) = play_all([Rock, Paper, Scissors, Rock, Paper])
  let sim = press(sim, "Previous round")
  let sim = press(sim, "Previous round")
  let sim = press(sim, "Continue from here")
  // The two later rounds are gone, and the scores are as they were then.
  let history = list.drop(history, 2)
  let assert [latest, ..] = history
  let check = fn(sim, n) { check_back(sim, n, history, latest.scoreboard) }
  check(sim, 0)
  let sim = press(sim, "Previous round")
  check(sim, 1)
  let sim = press(sim, "Previous round")
  check(sim, 2)
  let sim = press(sim, "Next round")
  check(sim, 1)
}

pub fn continue_forgets_rounds_test() -> Nil {
  use _ <- list.each(list.repeat(Nil, 20))
  // After the first round, the computer counters rock or scissors at random.
  let #(sim, history) = play_all([Rock, Scissors, Scissors, Scissors])
  let sim = press(sim, "Previous round")
  let sim = press(sim, "Previous round")
  let sim = press(sim, "Previous round")
  let sim = press(sim, "Continue from here")
  // You won the second round, so the scores must go back to the first's.
  let assert Ok(first) = list.last(history)
  let before = shown(sim).scoreboard
  assert before == first.scoreboard
    as "the scores should count only the rounds that remain"
  // Only rock remains in the history, so the computer must counter it with
  // paper, which ties your paper and leaves the scores unchanged.
  let sim = choose(sim, Paper)
  assert shown(sim).scoreboard == before
    as "the computer should only see the rounds that remain"
}
