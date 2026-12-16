@AGENTS.md

## Claude Code specifics

- Start each task in a fresh session. Load only the context listed in the task.
- Propose a short plan and the list of files to touch before editing. Wait for approval on contract changes.
- Run `dart format .`, `flutter analyze` and `flutter test` before saying a task is done.
- Summarize the diff at the end: files changed, tests added, open questions.
