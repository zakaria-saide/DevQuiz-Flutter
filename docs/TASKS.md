# Tasks and Work Split

5 members, 4 phases. Ownership is by files, so pull requests rarely conflict.

## 1. Roles

| Member | Role | Owns |
|---|---|---|
| M1 | Tech lead: foundation, home, integration | `lib/models/`, `lib/core/`, `lib/main.dart`, `home_screen`, `empty_state`, `language_card`, `docs/`, CI, repo settings |
| M2 | Domain logic and data | `lib/services/`, `lib/data/`, `question_provider` |
| M3 | Quiz flow | `quiz_session_provider`, `level_select_screen`, `quiz_screen`, `level_card`, `option_tile`, `quiz_progress_bar` |
| M4 | Results, correction, history | `history_provider`, `result_screen`, `review_screen`, `history_screen`, `score_summary`, `review_item`, `attempt_tile` |
| M5 | Question management and QA | `question_management_screen`, `question_form_screen`, `question_tile`, `confirm_dialog`, manual test scenario, screenshots |

Tests live next to their owner's code (`test/` mirrors `lib/`).

## 2. Phases

```mermaid
flowchart LR
    P0[Phase 0\nFoundation\nM1 alone] --> P1[Phase 1\nParallel build\nM1–M5]
    P1 --> P2[Phase 2\nIntegration\nM1 leads]
    P2 --> P3[Phase 3\nQA and delivery\nall]
```

| Phase | Goal | Exit gate |
|---|---|---|
| 0 Foundation | Repo, CI, contracts, skeleton app | App runs with placeholder screens, CI green, contracts frozen, tag `v0.1.0` |
| 1 Parallel build | Each member implements their scope | Every screen implemented, own tests green |
| 2 Integration | Full scenario works end to end | Scenario in `TESTING.md` passes, no open blocker bug |
| 3 QA and delivery | Polish, tests, README, demo | Checklist in `DEMO.md` complete, tag `v1.0.0` |

During Phase 0, M2–M5 prepare their environment (`flutter doctor`, emulator), read `docs/` and `AGENTS.md`, and review the skeleton PR.

## 3. Task list

Task ID = issue title. Every task has an issue created from `.github/ISSUE_TEMPLATE/task.md`.

### Phase 0 — M1

| ID | Task | Acceptance criteria |
|---|---|---|
| T-01 | Create repo with `flutter create`, add this kit, configure branch protection, labels, milestones, invite members | Clean clone runs `flutter pub get`, `flutter analyze`, `flutter test` |
| T-02 | Implement models and `QuestionField`, `QuestionDraft`, `LevelLabel` | Match `CONTRACTS.md` exactly; unit tests for `QuizAttempt.percent` and `questionIds` |
| T-03 | Skeleton: `main.dart` with `MultiProvider`, routes, theme, 8 placeholder screens, provider and service stubs, 6 sample questions | All routes open; no exception at startup |
| T-04 | Merge skeleton, tag `v0.1.0`, announce contract freeze | Team confirms they can build on it |

### Phase 1 — parallel

**M1**

| ID | Task | Acceptance criteria |
|---|---|---|
| T-10 | `EmptyState` and `LanguageCard` widgets | Match contract; used by other screens |
| T-11 | `HomeScreen`: language grid with question counts, buttons to history and management, empty state | BR-11, BR-15; `GridView.builder` |
| T-12 | Track PRs, unblock members, review contract-change requests | No PR waits more than 24 h |

**M2**

| ID | Task | Acceptance criteria |
|---|---|---|
| T-20 | `ScoringService` + tests | BR-07; includes the 4/5 = 80 % example, all-wrong, all-right, empty list |
| T-21 | `QuestionValidator` + tests | BR-01, BR-02; one test per constraint |
| T-22 | `QuizBuilder` + tests | BR-03, BR-04; seeded `Random`; no duplicates; null when pool too small |
| T-23 | `QuestionProvider` + tests | CRUD per contract; trims, canonicalizes language; unmodifiable lists; `notifyListeners` |
| T-24 | Full seed data (`sample_questions.dart`) | At least 6 questions per language/level for: Dart (3 levels), Python and JavaScript (beginner, intermediate); BR-14 review by two members |
| T-25 | Seed integrity test | Every seed question passes `QuestionValidator`; ids unique |

Priority: T-20 to T-22 are merged first (small PRs). They unblock M3 and M5.

**M3**

| ID | Task | Acceptance criteria |
|---|---|---|
| T-30 | `QuizSessionProvider` + tests | BR-03 to BR-08; snapshot survives catalog change; `canSubmit` false until all answered |
| T-31 | `LevelCard`, `LevelSelectScreen` | Shows available count per level; start disabled with message when fewer than 5 (BR-04) |
| T-32 | `OptionTile`, `QuizProgressBar`, `QuizScreen` | `ListView.builder` for options; "Question n/5"; previous/next; question-number chips with answered state; submit blocked with missing numbers (BR-06); exit confirmation |
| T-33 | Submit flow | `submit()` → `history.add` → `pushReplacementNamed('/result')`; one attempt only (BR-09) |

**M4**

| ID | Task | Acceptance criteria |
|---|---|---|
| T-40 | `HistoryProvider` + tests | Newest first; `averagePercent`, `bestPercent`; `filter` |
| T-41 | `ScoreSummary`, `ResultScreen` | Shows `x/5`, percent, message, disclaimer (BR-12); buttons: correction, history, home |
| T-42 | `ReviewItem`, `ReviewScreen` | `ListView.builder`; per question: statement, chosen answer, correct answer, explanation; unknown id handled |
| T-43 | `AttemptTile`, `HistoryScreen` | Language filter, indicators (count, average, best), empty states, tap opens correction |

**M5**

| ID | Task | Acceptance criteria |
|---|---|---|
| T-50 | `QuestionTile`, `confirmDialog` | Match contract |
| T-51 | `QuestionManagementScreen` | `ListView.builder`; filters by language and level; edit, delete with confirmation; add button; empty states |
| T-52 | `QuestionFormScreen` | Add and edit modes; 4 option fields and correct-answer selector; field-level errors from provider; success feedback |
| T-53 | Widget tests | Form shows errors for blank and duplicate options; management list updates after delete |
| T-54 | Manual scenario and test checklist | `TESTING.md` checklist filled and kept up to date |

### Phase 2 — integration (M1 leads, all fix)

| ID | Task | Owner |
|---|---|---|
| T-60 | Run the full scenario on emulator, open one issue per bug | M1 |
| T-61 | Fix bugs in own files | Owners |
| T-62 | Verify the 4 validation tests of the subject (see `TESTING.md`) | M5 |
| T-63 | MVP freeze: only bug fixes after this point | M1 |

### Phase 3 — QA and delivery

| ID | Task | Owner |
|---|---|---|
| T-70 | Optional: quiz timer | M3 |
| T-71 | Optional: "errors only" mode in correction | M4 |
| T-72 | Screenshots in `docs/screenshots/` | M5 |
| T-73 | Final README (members, screenshots, run instructions) | M1 |
| T-74 | Demo rehearsal following `DEMO.md` (at least twice) | All |
| T-75 | Tag `v1.0.0` and verify a clean clone runs | M1 |

T-70 and T-71 start only after T-63 and only if the MVP is fully green.

## 4. Merge order in Phase 1

1. M2: T-20, T-21, T-22 (services)
2. M2: T-23 (`QuestionProvider`), M3: T-30, M4: T-40 (providers)
3. Screens and widgets, in any order
4. M2: T-24 (seed data) whenever ready

Until a dependency is merged, work against the Phase 0 stubs and rebase afterward.

## 5. Dependencies

```mermaid
flowchart TD
    T03[T-03 skeleton] --> T20[T-20 to T-22 services]
    T03 --> T23[T-23 QuestionProvider]
    T03 --> T30[T-30 session]
    T03 --> T40[T-40 history]
    T20 --> T30
    T23 --> T11[T-11 home]
    T23 --> T51[T-51 management]
    T21 --> T52[T-52 form]
    T30 --> T32[T-32 quiz screen]
    T40 --> T41[T-41 result]
    T32 --> T33[T-33 submit flow]
    T41 --> T33
```

## 6. Issues, labels, milestones

- Milestones: `Phase 0`, `Phase 1`, `Phase 2`, `Phase 3`.
- Labels: `task`, `bug`, `contract-change`, `blocked`, `m1` … `m5`.
- Optional: a GitHub Project board with columns Todo, In progress, In review, Done.
