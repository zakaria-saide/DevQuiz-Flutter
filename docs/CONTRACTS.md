# Contracts

Exact public API between layers and between members. Signatures here are the source of truth. They are frozen at the end of Phase 0. Changes follow the `contract-change` process in `CONTRIBUTING.md`.

IDs: `DateTime.now().microsecondsSinceEpoch.toString()`. Seed questions use fixed ids such as `seed-dart-b-01`.

## 1. Models (`lib/models/`) — owner M1

```dart
enum Level { beginner, intermediate, advanced }

extension LevelLabel on Level {
  String get label; // French UI label: Débutant, Intermédiaire, Avancé
}

class Question {
  final String id;
  final String statement;
  final List<String> options; // unmodifiable, length 4
  final int correctIndex;     // 0..3
  final String explanation;
  final String language;
  final Level level;
  Question copyWith({...});
}

enum QuestionField { statement, options, correctIndex, explanation, language }

class QuestionDraft { // form input, not yet validated
  final String statement;
  final List<String> options;
  final int? correctIndex;
  final String explanation;
  final String language;
  final Level level;
  factory QuestionDraft.fromQuestion(Question q);
}

class QuizAttempt { // finished quiz, immutable
  final String id;
  final String language;
  final Level level;
  final List<Question> questions; // snapshot
  final List<int> answers;        // same length as questions
  final DateTime date;
  final int score;
  int get total;                  // questions.length
  double get percent;             // 0..100, 0 if total == 0
  List<String> get questionIds;
}
```

## 2. Services (`lib/services/`) — owner M2

```dart
class ScoringService {
  static bool isCorrect(Question q, int? answer);
  static int score(List<Question> questions, List<int?> answers); // null answer = 0 point
  static double percent(int score, int total);                    // 0 if total == 0
}

class QuestionValidator {
  /// Empty map means valid. Messages are user-facing French strings.
  static Map<QuestionField, String> validate(QuestionDraft draft);
}

class QuizBuilder {
  static const int quizSize = 5;
  /// Random sample without duplicates. Returns null if pool.length < size.
  static List<Question>? build(List<Question> pool, {int size = quizSize, Random? random});
}
```

## 3. Providers (`lib/providers/`)

### QuestionProvider — owner M2

```dart
class QuestionProvider extends ChangeNotifier {
  QuestionProvider({List<Question> seed = const []});
  List<Question> get questions;                 // unmodifiable
  List<String> get languages;                   // distinct, sorted A→Z
  List<Question> filter({String? language, Level? level});
  Question? findById(String id);
  Map<QuestionField, String> add(QuestionDraft draft);            // {} = saved
  Map<QuestionField, String> update(String id, QuestionDraft draft); // {} = saved; unknown id → StateError
  bool remove(String id);                                         // true if it existed
}
```

Behavior: validates with `QuestionValidator`, trims strings, reuses the existing spelling of a language (case-insensitive match), calls `notifyListeners()` on success.

### QuizSessionProvider — owner M3

```dart
class QuizSessionProvider extends ChangeNotifier {
  String? get language;
  Level? get level;
  List<Question> get questions;       // snapshot, empty when no session
  List<int?> get answers;             // unmodifiable, null = unanswered
  int get currentIndex;
  bool get isActive;
  int get answeredCount;
  double get progress;                // answeredCount / questions.length, 0 if none
  List<int> get unansweredNumbers;    // 1-based
  bool get canSubmit;                 // every question answered

  bool start({required String language, required Level level, required List<Question> pool}); // false if pool too small
  void answer(int optionIndex);       // current question, replaces previous answer
  void goTo(int index);
  void next();
  void previous();
  QuizAttempt submit();               // StateError if !canSubmit; session is kept
  void reset();
}
```

### HistoryProvider — owner M4

```dart
class HistoryProvider extends ChangeNotifier {
  List<QuizAttempt> get attempts;     // newest first, unmodifiable
  int get count;
  double? get averagePercent;         // null if empty
  double? get bestPercent;            // null if empty
  void add(QuizAttempt attempt);
  QuizAttempt? findById(String id);
  List<QuizAttempt> filter({String? language});
}
```

## 4. Routes (`lib/core/app_routes.dart`) — owner M1

| Route | Screen | Arguments | Owner |
|---|---|---|---|
| `/` | `HomeScreen` | none | M1 |
| `/levels` | `LevelSelectScreen` | `String language` | M3 |
| `/quiz` | `QuizScreen` | none (reads session) | M3 |
| `/result` | `ResultScreen` | `String attemptId` | M4 |
| `/review` | `ReviewScreen` | `String attemptId` | M4 |
| `/history` | `HistoryScreen` | none | M4 |
| `/questions` | `QuestionManagementScreen` | none | M5 |
| `/questions/form` | `QuestionFormScreen` | `String? questionId` (null = add) | M5 |

Navigation rules:

- After a successful submit, use `pushReplacementNamed('/result', arguments: attemptId)` so Back does not return to the quiz.
- "Home" buttons use `pushNamedAndRemoveUntil('/', (route) => false)`.
- Leaving a quiz in progress asks for confirmation.

## 5. Shared widgets — owners as listed

| Widget | Parameters | Owner |
|---|---|---|
| `EmptyState` | `String message`, `IconData icon`, `String? actionLabel`, `VoidCallback? onAction` | M1 |
| `LanguageCard` | `String language`, `int questionCount`, `VoidCallback onTap` | M1 |
| `LevelCard` | `Level level`, `int availableCount`, `VoidCallback onTap` | M3 |
| `OptionTile` | `String text`, `bool selected`, `VoidCallback onTap` | M3 |
| `QuizProgressBar` | `int current`, `int total`, `int answered` | M3 |
| `ScoreSummary` | `int score`, `int total`, `double percent` | M4 |
| `ReviewItem` | `Question question`, `int? answer`, `int number` | M4 |
| `AttemptTile` | `QuizAttempt attempt`, `VoidCallback onTap` | M4 |
| `QuestionTile` | `Question question`, `VoidCallback onEdit`, `VoidCallback onDelete` | M5 |
| `confirmDialog` | `Future<bool> confirmDialog(BuildContext, {String title, String message})` | M5 |

## 6. Phase 0 stub policy

The skeleton provides every signature above. Stub bodies return safe empty values (empty list, `0`, `false`, `{}`) and never throw at app start. `sample_questions.dart` ships with 6 valid Dart/beginner questions so the full scenario can be exercised from day one. Each owner replaces the bodies of their own files in Phase 1.
