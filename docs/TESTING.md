# Testing

## 1. Strategy

| Level | Tool | Scope | Owner |
|---|---|---|---|
| Unit | `flutter_test` | models, services, providers | Author of the code |
| Widget | `flutter_test` | form validation, quiz submission block, list updates | M5 and screen owners |
| Manual | emulator or phone | full scenario | M5 |

Rules:

- Tests are written with the code.
- Services are tested without any Flutter widget.
- Use a seeded `Random` for quiz selection tests.
- Test names describe behavior: `blocks submission when a question is unanswered`.

## 2. Commands

```bash
flutter test                                   # all tests
flutter test test/services                     # one folder
flutter test test/services/scoring_service_test.dart
flutter analyze
dart format --output=none --set-exit-if-changed .
```

## 3. Subject validation tests → automated tests

| Subject test | Automated test | Rule |
|---|---|---|
| Each question has 4 options and 1 correct answer | `QuestionValidator` tests + seed integrity test over all seed questions | BR-01, BR-02 |
| A question without an answer blocks final validation | `QuizSessionProvider.canSubmit` / `submit` test + widget test on `QuizScreen` | BR-06 |
| The score matches the answers | `ScoringService` tests including 4 of 5 → 4/5 = 80 % | BR-07 |
| Editing the catalog does not change an old result | Provider test: add attempt, then `update` and `remove` the question, attempt is unchanged | BR-08 |

## 4. Manual scenario (full MVP)

Run on a clean app start. Tick each step.

- [ ] Home shows languages with question counts
- [ ] Choose Dart, then Beginner; start the quiz
- [ ] Progress shows "Question 1/5" and updates while answering
- [ ] Change an answer: the new choice replaces the old one
- [ ] Try to submit with one question unanswered: blocked, missing number shown
- [ ] Answer everything and submit: result screen shows score, percent and the disclaimer
- [ ] Open the correction: each question shows chosen answer, correct answer and explanation
- [ ] Open History: the attempt is listed first; filter by language works; indicators are correct
- [ ] Open Question management: filter by language and level works
- [ ] Add a question with blank fields: errors shown, nothing saved
- [ ] Add a question with duplicate options: error shown
- [ ] Add a valid question: it appears in the list and in the home counts
- [ ] Edit a question: change is visible immediately
- [ ] Delete a question: confirmation asked, then removed
- [ ] Re-open the earlier correction: it is unchanged
- [ ] Delete questions until Dart/Beginner has fewer than 5: start is blocked with a message
- [ ] Leave a quiz in progress: confirmation asked
- [ ] Empty states appear for empty history and empty filtered lists

## 5. Bug reports

One GitHub issue per bug with label `bug`: steps, expected result, actual result, screenshot, related rule ID.
