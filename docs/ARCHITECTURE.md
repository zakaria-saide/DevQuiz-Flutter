# Architecture

## 1. Overview

DevQuiz is a front-end only Flutter app. All data lives in memory during execution. There is no server, API or persistence.

Goals of the architecture:

- Business logic is separated from the UI and is unit-testable.
- Five people can work in parallel with minimal file conflicts.
- Every interface between members is written down in `CONTRACTS.md`.

## 2. Layers

```mermaid
flowchart TD
    W[widgets/ — presentational] --> M
    S[screens/ — pages] --> W
    S --> P[providers/ — ChangeNotifier state]
    P --> SV[services/ — pure Dart logic]
    P --> M[models/ — immutable data]
    SV --> M
    P --> D[data/ — seed questions]
    D --> M
```

| Layer | Folder | Responsibility | May import |
|---|---|---|---|
| Models | `lib/models/` | Immutable data classes | `dart:*`, `flutter/foundation` |
| Services | `lib/services/` | Score, validation, quiz selection | models |
| Data | `lib/data/` | Demo questions | models |
| Providers | `lib/providers/` | Shared state, calls services | models, services, data, `flutter/foundation` |
| Widgets | `lib/widgets/` | Reusable UI, no state access | models, material |
| Screens | `lib/screens/` | Pages, read providers, navigate | providers, widgets, models, core |
| Core | `lib/core/` | Routes, theme | material |

Hard rules: screens never import `services/` or `data/`; widgets never access a provider; `models/` and `services/` never import Flutter UI.

## 3. Folder structure

```text
lib/
├── main.dart
├── core/
│   ├── app_routes.dart
│   └── app_theme.dart
├── models/
│   ├── level.dart
│   ├── question.dart
│   ├── question_draft.dart
│   └── quiz_attempt.dart
├── data/
│   └── sample_questions.dart
├── services/
│   ├── scoring_service.dart
│   ├── question_validator.dart
│   └── quiz_builder.dart
├── providers/
│   ├── question_provider.dart
│   ├── quiz_session_provider.dart
│   └── history_provider.dart
├── screens/
│   ├── home_screen.dart
│   ├── level_select_screen.dart
│   ├── quiz_screen.dart
│   ├── result_screen.dart
│   ├── review_screen.dart
│   ├── history_screen.dart
│   ├── question_management_screen.dart
│   └── question_form_screen.dart
└── widgets/
    ├── empty_state.dart        language_card.dart
    ├── level_card.dart         option_tile.dart        quiz_progress_bar.dart
    ├── score_summary.dart      review_item.dart        attempt_tile.dart
    └── question_tile.dart      confirm_dialog.dart
test/                           # mirrors lib/
```

## 4. Domain model

```mermaid
classDiagram
    class Question {
        +String id
        +String statement
        +List~String~ options
        +int correctIndex
        +String explanation
        +String language
        +Level level
    }
    class QuizAttempt {
        +String id
        +String language
        +Level level
        +List~Question~ questions
        +List~int~ answers
        +DateTime date
        +int score
        +int total
        +double percent
    }
    class Level {
        <<enumeration>>
        beginner
        intermediate
        advanced
    }
    QuizAttempt "1" o-- "5" Question : snapshot
    Question --> Level
```

`QuizAttempt` embeds copies of its questions (snapshot) instead of only ids. This is how an old result stays unchanged when the catalog changes (decision D-03).

## 5. Screen flow

```mermaid
flowchart LR
    Home --> Levels[Level and quiz]
    Levels --> Quiz
    Quiz --> Result
    Result --> Review[Correction]
    Home --> History
    History --> Review
    Home --> Manage[Question management]
    Manage --> Form[Add / edit question]
    Levels -. fewer than 5 questions .-> Manage
```

Routes and arguments are listed in `CONTRACTS.md`.

## 6. Quiz runtime

```mermaid
sequenceDiagram
    actor U as Student
    participant L as LevelSelectScreen
    participant Q as QuestionProvider
    participant S as QuizSessionProvider
    participant B as QuizBuilder
    participant QS as QuizScreen
    participant SC as ScoringService
    participant H as HistoryProvider
    participant R as ResultScreen

    U->>L: choose level, start
    L->>Q: filter(language, level)
    Q-->>L: pool
    L->>S: start(language, level, pool)
    S->>B: build(pool)
    B-->>S: 5 questions (snapshot)
    U->>QS: answer questions
    QS->>S: answer(optionIndex)
    U->>QS: submit
    QS->>S: submit()
    S->>SC: score(questions, answers)
    SC-->>S: score
    S-->>QS: QuizAttempt
    QS->>H: add(attempt)
    QS->>R: open /result (attemptId)
```

## 7. State ownership

| Provider | Owns | Written by | Read by |
|---|---|---|---|
| `QuestionProvider` | Question catalog | Question form (add, update), management list (remove) | Home, level select, management, form |
| `QuizSessionProvider` | Quiz in progress | Level select (start), quiz screen | Quiz screen |
| `HistoryProvider` | Finished attempts | Quiz screen (add after submit) | Result, review, history, home |

Providers are registered once in `main.dart` with `MultiProvider`. `QuizSessionProvider` receives the question pool as an argument of `start`, so providers do not depend on each other.

## 8. Design decisions

| ID | Decision | Reason |
|---|---|---|
| D-01 | `provider` + `ChangeNotifier` | Required by the subject; simple |
| D-02 | `Navigator` with named routes and arguments | Required by the subject; readable flow |
| D-03 | `QuizAttempt` stores a snapshot of its questions | Old results must not change when questions change |
| D-04 | Logic in pure Dart `services/` | Unit-testable, separated from UI |
| D-05 | Quiz size is 5, random pick; fewer than 5 matching questions blocks the start | Matches the scenario; no ambiguous partial quiz |
| D-06 | Languages are derived from the catalog | Adding a question with a new language creates it automatically |
| D-07 | In-memory data, seed loaded at startup | Subject scope: no server, no API |
| D-08 | UI text in French, code and docs in English | Audience is French-speaking; code stays international |
| D-09 | `provider` is the only added dependency | Keep the project simple |
| D-10 | Widgets are presentational | Fewer conflicts and easier reuse |

Changing a decision requires a PR that updates this table.
