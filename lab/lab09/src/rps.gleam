//// Rock, paper, scissors against the computer, as a Lustre web app.

import agent.{type Choice, type Round, Paper, Rock, Round, Scissors}
import gleam/int
import gleam/list
import lustre
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html
import lustre/event

// --- Model ---

/// Each player's score and every round played so far, most recent first.
pub type Model {
  Model(your_score: Int, computer_score: Int, rounds: List(Round))
}

/// The model before any rounds have been played.
pub fn init(_flags) -> Model {
  Model(your_score: 0, computer_score: 0, rounds: [])
}

// --- Update ---

pub type Message {
  UserChose(Choice)
  UserClickedReset
}

/// The model that results from a message. UserChose plays a round of
/// rock-paper-scissors against the computer. UserClickedReset starts over.
pub fn update(model: Model, message: Message) -> Model {
  case message {
    UserClickedReset -> init(Nil)
    UserChose(your_choice) -> {
      let computer_choice = agent.computer_choice(model.rounds)
      Model(
        model.your_score + point(your_choice, computer_choice),
        model.computer_score + point(computer_choice, your_choice),
        [Round(your_choice, computer_choice), ..model.rounds],
      )
    }
  }
}

/// Whether choice a beats choice b.
pub fn beats(a: Choice, b: Choice) -> Bool {
  a == agent.counter(b)
}

/// How much point adds to a.
fn point(a: Choice, b: Choice) -> Int {
  case beats(a, b) {
    True -> 1
    False -> 0
  }
}

// --- View ---

/// The whole page.
pub fn view(model: Model) -> Element(Message) {
  html.div([], [
    html.div([attribute.class("scoreboard")], [
      view_score_card(model.your_score, "You"),
      view_score_card(model.computer_score, "Computer"),
    ]),
    view_buttons(),
    case model.rounds {
      [] -> element.none()
      [Round(you:, computer:), ..] ->
        html.p([attribute.class("hands")], [
          html.text(emoji(you) <> " vs " <> emoji(computer)),
        ])
    },
    html.button([attribute.class("button"), event.on_click(UserClickedReset)], [
      html.text("Start over"),
    ]),
  ])
}

/// A player's score above their name.
fn view_score_card(score: Int, label: String) -> Element(Message) {
  html.div([attribute.class("score-card")], [
    html.div([attribute.class("score-number")], [
      html.text(int.to_string(score)),
    ]),
    html.div([attribute.class("score-label")], [html.text(label)]),
  ])
}

/// The emoji for a choice.
pub fn emoji(choice: Choice) -> String {
  case choice {
    Rock -> "✊"
    Paper -> "✋"
    Scissors -> "✌️"
  }
}

/// A button for each choice, showing its emoji. Clicking one sends UserChose.
pub fn view_buttons() -> Element(Message) {
  // YOUR CODE HERE (replace the code below)
  html.div(
    [attribute.class("choices")],
    list.map([Rock, Paper, Scissors], fn(choice) {
      html.button([event.on_click(UserChose(choice))], [
        html.text(emoji(choice)),
      ])
    }),
  )
}

// --- Main ---

/// Start the app inside the element with id "app" in index.html.
pub fn main() {
  let app = lustre.simple(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}
