# AI Workflow (Context Engineering)

How the team uses AI assistants (Claude Code, Copilot, ChatGPT, Cursor…) safely and consistently. The principle: give the model the smallest context that makes the task unambiguous, and review everything it produces.

## 1. Context layers

| Layer | Content | How it is loaded |
|---|---|---|
| L1 Always | `AGENTS.md` (Claude Code also reads `CLAUDE.md`, which imports it) | Automatic or pasted first |
| L2 Per task | The task issue, plus the docs listed below | Pasted or referenced in the prompt |
| L3 Per change | The files to edit and their tests | Opened or attached |

Keep L1 short. Put detail in `docs/`, not in prompts.

## 2. What to load per role

| Member | L2 documents |
|---|---|
| M1 | `ARCHITECTURE.md`, `CONTRACTS.md`, `TASKS.md` |
| M2 | `CONTRACTS.md` (models, services, QuestionProvider), `BUSINESS_RULES.md` |
| M3 | `CONTRACTS.md` (QuizSessionProvider, routes, widgets), `BUSINESS_RULES.md` BR-03 to BR-09 |
| M4 | `CONTRACTS.md` (HistoryProvider, routes, widgets), `BUSINESS_RULES.md` BR-07 to BR-12 |
| M5 | `CONTRACTS.md` (QuestionProvider, routes), `BUSINESS_RULES.md` BR-01, BR-02, BR-10, BR-11, `TESTING.md` |

## 3. Working rules

1. One task per session. Start a new session for the next task.
2. Ask for a plan first. Check that it touches only allowed files.
3. State the acceptance criteria and the file allowlist in the prompt.
4. Ask for tests with the code.
5. Read the whole diff. You must be able to explain every line in the demo.
6. Run `dart format .`, `flutter analyze` and `flutter test` yourself.
7. If the AI suggests changing a contract, a model or a rule: stop and open a `contract-change` issue.
8. Never paste secrets or personal data into a prompt.
9. Update docs in the same PR when behavior changes. Stale docs produce wrong code.
10. When the AI makes a repeated mistake, add a short rule to `AGENTS.md` through a PR.

## 4. Prompt template

```text
Task: T-XX — <title>
Goal: <one sentence>

Context (read first): AGENTS.md, docs/CONTRACTS.md (section X), docs/BUSINESS_RULES.md (BR-..)

Files you may create or edit:
- lib/...
- test/...

Acceptance criteria:
- ...
- ...

Constraints:
- Follow the signatures in CONTRACTS.md exactly.
- Do not touch other files. Do not add dependencies.

Steps:
1. Propose a short plan and wait.
2. Implement.
3. Add tests.
4. Run dart format, flutter analyze, flutter test and report results.
```

## 5. Review checklist for AI-generated code

- Matches `CONTRACTS.md` names and types
- Respects layers (no logic in widgets, no provider in widgets)
- Handles edge cases from `BUSINESS_RULES.md`
- No unused code, no invented dependency
- Tests fail without the implementation and pass with it
