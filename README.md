# DevQuiz

Programming quiz app built with Flutter. A student picks a language and a level, answers 5 single-choice questions, sees the score, reviews the corrections and finds the result in the history. Questions can be added, edited and deleted locally.

> Mini-project 05 — ENIAD Berkane, GINF, Cross-platform mobile development (2026–2027).
> The score is a revision aid. It is **not** a certification.

## Features (MVP)

- Choose a language, then a level.
- Answer 5 single-choice questions with a progress indicator.
- Submission is blocked while a question is unanswered.
- Score and percentage (example: 4 correct out of 5 = 4/5 = 80 %).
- Correction screen with explanations.
- History of attempts with a language filter and indicators.
- Question management: add, edit, delete, filter. Empty lists and input errors are handled.

## Requirements

- Flutter SDK (stable channel) with Dart SDK as defined in `pubspec.yaml`
- Android emulator or Android phone (`flutter devices` must list it)

## Quick start

```bash
git clone <repository-url>
cd devquiz
flutter pub get
flutter run            # add -d <device-id> if several devices are connected
```

Quality checks (run before every push):

```bash
dart format .
flutter analyze
flutter test
```

## Project structure

```text
lib/
├── main.dart          # app entry, provider registration
├── core/              # routes, theme
├── models/            # Question, QuizAttempt, Level, QuestionDraft
├── data/              # in-memory seed questions
├── services/          # pure Dart business logic (score, validation, quiz builder)
├── providers/         # ChangeNotifier state (catalog, quiz session, history)
├── screens/           # one file per screen
└── widgets/           # reusable presentational widgets
test/                  # mirrors lib/
```

## Business rules (summary)

- A question has exactly 4 options and exactly 1 correct answer.
- A quiz has 5 questions of the chosen language and level.
- A quiz cannot be submitted with unanswered questions.
- Correct answer = 1 point, incorrect = 0.
- A finished attempt keeps a snapshot of its questions and answers: editing or deleting questions never changes an old result.
- Data lives in memory only. Restarting the app restores the demo data.

Full list: [docs/BUSINESS_RULES.md](docs/BUSINESS_RULES.md).

## Documentation

| File | Purpose |
|---|---|
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Layers, folders, diagrams, design decisions |
| [docs/CONTRACTS.md](docs/CONTRACTS.md) | Exact signatures of models, services and providers |
| [docs/BUSINESS_RULES.md](docs/BUSINESS_RULES.md) | Rules and edge cases |
| [docs/TASKS.md](docs/TASKS.md) | Work split between the 5 members, phases, merge order |
| [docs/TESTING.md](docs/TESTING.md) | Test strategy and manual scenario |
| [docs/AI_WORKFLOW.md](docs/AI_WORKFLOW.md) | How to work with AI assistants (context engineering) |
| [docs/DEMO.md](docs/DEMO.md) | Deliverables checklist and demo script |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Git workflow, commits, pull requests, code review |
| [AGENTS.md](AGENTS.md) | Instructions loaded by AI coding assistants |

## Team

| Member | Name | Role |
|---|---|---|
| M1 | _name_ | Tech lead — foundation, home, integration |
| M2 | _name_ | Domain logic and data |
| M3 | _name_ | Quiz flow |
| M4 | _name_ | Results, correction, history |
| M5 | _name_ | Question management and QA |

## Screenshots

See `docs/screenshots/` (list, form, result).

## Limitations

- No server, no API, no persistence.
- Question content is reviewed by the team but is not an official curriculum.
