# Contributing

Rules for the 5 team members. Goal: small, reviewed, always-green changes.

## 1. Setup

```bash
git clone <repository-url>
cd devquiz
flutter pub get
flutter analyze && flutter test   # must pass on a clean clone
```

## 2. Workflow (GitHub Flow)

`main` is always working and demo-ready. All work happens on short-lived branches.

```text
issue → branch → commits → push → pull request → CI green → review → squash merge → delete branch
```

```bash
git switch main && git pull
git switch -c feat/m3-quiz-screen          # one branch per task
# ... work, commit small and often ...
git fetch origin && git rebase origin/main # at least once a day
git push -u origin feat/m3-quiz-screen
```

Then open a pull request using the template.

## 3. Branch names

`<type>/<member>-<topic>` — example: `feat/m4-history-filter`

Types: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`.

## 4. Commit messages (Conventional Commits)

`<type>(<scope>): <imperative summary>` — max 72 characters.

Scopes: `models`, `services`, `providers`, `home`, `quiz`, `result`, `review`, `history`, `questions`, `ci`, `docs`.

Examples:

```text
feat(quiz): block submission when a question is unanswered
test(services): cover 4/5 score example
fix(history): keep newest attempt first
docs(contracts): clarify QuizBuilder return value
```

## 5. Pull requests

- One task = one PR. Target under 400 changed lines.
- Title follows the commit format. Link the issue (`Closes #12`).
- Fill the template. Attach a screenshot for UI changes.
- CI must be green before asking for review.
- Draft PRs are welcome for early feedback.

## 6. Code review

| Author | Reviewer |
|---|---|
| M1 | M2 |
| M2 | M3 |
| M3 | M4 |
| M4 | M5 |
| M5 | M1 |

- Review within 24 hours. Check: acceptance criteria, business rules, layers, tests, readability.
- Comment on the code, not the person. Use "suggestion" for optional remarks.
- The seed data PR needs two reviewers who check every question and explanation.
- Authors resolve every conversation before merging.

## 7. Merging

- Method: **Squash and merge** only. The squash title follows the commit format.
- The author merges after approval and green CI.
- Delete the branch after merging.

## 8. Branch protection on `main` (configure once)

- Require a pull request with 1 approval.
- Require status check `CI / check`.
- Require conversation resolution.
- Dismiss stale approvals on new commits.
- Disallow force pushes and deletions.
- Allow squash merging only.
- Optional: require review from Code Owners.

## 9. Ownership and contracts

- Each member edits only the files they own (`.github/CODEOWNERS`).
- `lib/models/`, `lib/core/` and `docs/CONTRACTS.md` are frozen after Phase 0.
- A needed contract change goes in its own PR labeled `contract-change`, approved by M1 and announced to the team before merging.

## 10. Good practices

- Pull and rebase before starting work and before opening a PR.
- Commit small. One logical change per commit.
- Never commit build output, IDE files, keys or secrets.
- Write the test with the code, not after.
- Fix a failing `main` first, before any other work.
- Tell the team early when blocked. Daily sync: 10 minutes, three questions: done, next, blocked.
- Ask for help after 30 minutes of being stuck.

## 11. Definition of done

- Acceptance criteria of the task are met.
- `dart format .`, `flutter analyze`, `flutter test` pass.
- Tests added or updated.
- Docs updated when a rule or contract changed.
- PR reviewed, approved and merged.
