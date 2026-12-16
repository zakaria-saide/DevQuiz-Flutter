# Business Rules

Each rule has an ID. Code comments, tests and PRs reference these IDs.

## 1. Rules

| ID | Rule |
|---|---|
| BR-01 | A question has exactly 4 options and exactly 1 correct answer (`correctIndex` between 0 and 3). |
| BR-02 | A question is valid only if all field constraints in section 2 hold. |
| BR-03 | A quiz has 5 questions with the selected language and level, picked at random without duplicates. Option order is never shuffled. |
| BR-04 | If fewer than 5 questions match the selected language and level, the quiz cannot start. The user sees a message and a link to question management. |
| BR-05 | Each question is single choice. The user may change an answer and move between questions freely until submission. |
| BR-06 | Submission is blocked while any question is unanswered. The user is told which question numbers are missing. |
| BR-07 | Score: 1 point per correct answer, 0 per incorrect answer. Percent = `score / total * 100`, displayed rounded to an integer. Example: 4 correct out of 5 → `4/5`, `80 %`. |
| BR-08 | A finished attempt stores an immutable snapshot of its questions and its answers. Editing or deleting a catalog question never changes an existing attempt. |
| BR-09 | Each submitted quiz is saved in the history exactly once, newest first. Repeated taps on submit must not create duplicates. |
| BR-10 | The user can add, edit and delete questions. Deletion asks for confirmation. Changes are visible immediately on all screens. They do not affect past attempts or a quiz in progress. |
| BR-11 | Every list has an empty state with a clear message (see section 3). |
| BR-12 | The result screen states that the score is a revision aid, not a certification. |
| BR-13 | Data is in memory only. Restarting the app restores the seed data and clears the history. |
| BR-14 | Every seed question and explanation is verified by two reviewers. A question must have one unambiguous correct answer. |
| BR-15 | Languages shown on the home screen are the distinct languages present in the catalog. A language with no questions disappears. |

## 2. Question field constraints (BR-02)

| Field | Constraint |
|---|---|
| `statement` | Not empty after trim, max 300 characters |
| `options` | Exactly 4 items; each not empty after trim, max 120 characters; no duplicates (case-insensitive) |
| `correctIndex` | Not null, between 0 and 3 |
| `explanation` | Not empty after trim, max 500 characters |
| `language` | Not empty after trim, max 30 characters |

Strings are trimmed before saving. A language that matches an existing one case-insensitively reuses the existing spelling.

## 3. Edge cases

| Case | Expected behavior |
|---|---|
| Catalog is empty | Home shows an empty state with a link to question management |
| Fewer than 5 matching questions | Start button disabled, message shown (BR-04) |
| User leaves a quiz in progress | Confirmation dialog; confirming resets the session |
| Submit with unanswered questions | Blocked; unanswered numbers shown (BR-06) |
| Double tap on submit | One attempt only (BR-09) |
| History is empty | Empty state on the history screen |
| History filter returns nothing | Empty state with a "clear filter" action |
| Question list filter returns nothing | Empty state with a "clear filter" action |
| Duplicate options or blank field in form | Field-level errors; nothing is saved |
| Question edited or deleted after an attempt | Attempt and its correction are unchanged (BR-08) |
| Last question of a language deleted | Language disappears from home (BR-15) |
| Unknown `attemptId` in a route | Screen shows an error state with a way back home |
