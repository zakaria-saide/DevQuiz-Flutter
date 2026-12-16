# Delivery and Demo

## 1. Deliverables checklist

- [ ] Organized Flutter source code on GitHub (`main`, tag `v1.0.0`)
- [ ] `README.md`: installation, launch, business rules
- [ ] App runs on an Android phone or emulator with all screens and a complete scenario
- [ ] Screenshots in `docs/screenshots/`: list, form or interaction, result
- [ ] Demo of 5 to 7 minutes
- [ ] Work split between members (`docs/TASKS.md`, contributor history on GitHub)
- [ ] Short presentation of choices: widgets, navigation, models, state management
- [ ] Questions and corrections verified; score not presented as a certification

## 2. Demo flow

Required sequence: input → validation → business processing → result → modification or filtering → updated state.

| Time | Step | Speaker |
|---|---|---|
| 0:00 | Context, architecture diagram, layers, team split | M1 |
| 0:45 | Question management: add a question, show blank and duplicate-option errors, then save a valid one | M5 |
| 2:00 | Start Dart / Beginner; answer; try to submit incomplete (blocked) | M3 |
| 3:15 | Submit: score computed by `ScoringService` (explain the rule and the 4/5 = 80 % example), result screen | M2 |
| 4:00 | Correction with explanations; history with filter and indicators | M4 |
| 5:00 | Edit and delete a question; show that the old result is unchanged and home counts are updated | M5 |
| 6:00 | Tests, CI, GitHub workflow, conclusion | M1 |

Prepare a clean app start before the demo. Rehearse at least twice with the real timing.

## 3. Choices to be ready to explain

| Topic | Answer |
|---|---|
| State management | `provider` with three `ChangeNotifier`s, one per concern |
| Navigation | `Navigator` with named routes and arguments |
| Models | Immutable `Question`; `QuizAttempt` keeps a snapshot of its questions |
| Lists | `ListView.builder` and `GridView.builder` |
| Logic separation | Pure Dart `services/` tested without widgets |
| Teamwork | GitHub Flow, PR review, CI, code owners |
