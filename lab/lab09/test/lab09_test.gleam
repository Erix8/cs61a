//// The test entry point: which tests belong to which part of the lab.
////
//// `gleam test` runs every test in this directory with gleeunit, as usual;
//// `gleam test -- update` runs one part's tests and `gleam test -- score`
//// reports every part's. The agent's tests belong to no part, so they run
//// only as part of the full suite.

import grader.{check, question}
import rps_test

pub fn main() -> Nil {
  grader.main([
    question("update", 0, [
      check("update_first_round_test", rps_test.update_first_round_test),
      check("update_rounds_test", rps_test.update_rounds_test),
      check("update_uses_agent_test", rps_test.update_uses_agent_test),
      check("update_scores_test", rps_test.update_scores_test),
      check("update_reset_test", rps_test.update_reset_test),
    ]),
    question("view_buttons", 0, [
      check("view_buttons_test", rps_test.view_buttons_test),
      check("view_buttons_click_test", rps_test.view_buttons_click_test),
    ]),
    question("history", 0, [
      check("history_available_test", rps_test.history_available_test),
      check("history_previous_next_test", rps_test.history_previous_next_test),
      check("history_new_round_test", rps_test.history_new_round_test),
    ]),
    question("continue", 0, [
      check("continue_available_test", rps_test.continue_available_test),
      check("continue_from_here_test", rps_test.continue_from_here_test),
      check(
        "continue_forgets_rounds_test",
        rps_test.continue_forgets_rounds_test,
      ),
    ]),
  ])
}
