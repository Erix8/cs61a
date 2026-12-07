//// The computer's rock-paper-scissors strategy.

import gleam/list

/// One of the three things a player can choose.
pub type Choice {
  Rock
  Paper
  Scissors
}

/// One round of the game: what you chose and what the computer chose.
pub type Round {
  Round(you: Choice, computer: Choice)
}

/// How many of your most recent choices the computer considers.
const memory = 10

/// The choice that beats another choice.
pub fn counter(choice: Choice) -> Choice {
  case choice {
    Rock -> Paper
    Paper -> Scissors
    Scissors -> Rock
  }
}

/// The computer's choice based on the rounds played so far, most recent first.
pub fn computer_choice(rounds: List(Round)) -> Choice {
  let recent = list.take(rounds, memory)
  case list.shuffle(list.map(recent, fn(round) { round.you })) {
    [] -> Paper
    [guess, ..] -> counter(guess)
  }
}
