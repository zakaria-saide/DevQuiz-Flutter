# AGENTS.md

Instructions for AI coding assistants working on DevQuiz. Read this file fully before any change.

## Project

Flutter app (front-end only). Programming quiz: choose language and level, answer 5 single-choice questions, see score, correction and history, manage questions locally. Data is in memory. No server, no API.

## Stack

- Flutter (stable), Dart, Material 3
- State: `provider` with `ChangeNotifier` (only dependency besides Flutter and `flutter_lints`)
- Navigation: `Navigator` with named routes
- Lists: `ListView.builder` or `GridView.builder`
- Any new dependency needs team approval first.

## Commands

```bash
flutter pub get
flutter run
dart format .
flutter analyze
flutter test
flutter test test/services/scoring_service_test.dart   # single file
```

A task is not done until `dart format .`, `flutter analyze` and `flutter test` pass.

## Source of truth (read in this order)

1. `docs/CONTRACTS.md` — exact signatures. Never invent or rename an API.
2. `docs/BUSINESS_RULES.md` — rules and edge cases.
3. `docs/ARCHITECTURE.md` — layers and decisions.
4. `docs/TASKS.md` — who owns which files.

If code and docs disagree, stop and report it. Do not guess.

## Architecture rules

- Dependencies point downward only: `screens/widgets → providers → services → models`.
- `models/` and `services/` are pure Dart: no `package:flutter/material.dart`, no `BuildContext`.
- `widgets/` are presentational: data in through constructor parameters, events out through callbacks. No `Provider` access inside widgets.
- `screens/` read state with `context.watch` / `Consumer` in `build`, and call methods with `context.read` in callbacks.
- Screens never import `services/` or `data/`. Validation errors come from provider return values.
- Business logic (score, validation, quiz selection) never lives in a widget or screen.
- Models are immutable. Providers expose unmodifiable collections and call `notifyListeners()` after every state change.
- `setState` is allowed only for local UI state (text controllers, form focus, toggles).

## Code conventions

- Files `snake_case.dart`, classes `PascalCase`, members `camelCase`.
- `const` constructors and widgets wherever possible.
- One screen per file, named `<name>_screen.dart`.
- No `print`. No commented-out code. No unused imports.
- Code, comments, docs, commits and branch names are in English. UI text is in French.
- Keep functions short. Prefer clear names over comments.

## Key business rules (full list in `docs/BUSINESS_RULES.md`)

- Exactly 4 options, exactly 1 correct (`correctIndex` 0–3).
- Quiz size is 5, same language and level.
- Submission is blocked while any question is unanswered.
- Score: 1 point per correct answer, 0 otherwise.
- `QuizAttempt` stores an immutable snapshot of its questions.

## Boundaries

Always:
- Work only on the files listed in the task.
- Add or update tests with the code.
- Follow the signatures in `docs/CONTRACTS.md`.

Ask first:
- Changing anything in `lib/models/`, `lib/core/` or `docs/CONTRACTS.md`.
- Adding a dependency or a new folder.
- Touching a file owned by another member (see `.github/CODEOWNERS`).

Never:
- Push to `main` or force-push a shared branch.
- Add a server, API, database or persistence.
- Hard-code secrets or machine-specific paths.
- Remove or weaken a test to make it pass.

## Definition of done

- Behavior matches the task's acceptance criteria and the business rules.
- Format, analyze and tests pass.
- Tests cover the new logic and edge cases.
- Docs updated if a contract or rule changed.
- PR is small, focused and uses the PR template.
