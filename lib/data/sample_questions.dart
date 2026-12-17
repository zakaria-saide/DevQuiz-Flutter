// Demo questions loaded at startup (the "seed").
//
// Phase 0 ships only 6 Dart/beginner questions: exactly enough to
// play one full 5-question quiz. M2 will expand this file in Phase 1
// (task T-24) to at least 6 questions per language/level combination,
// and every question will be reviewed by two team members (BR-14).
//
// Every question here must respect the field constraints of BR-02:
// 4 different options, 1 correct answer, non-empty explanation...

import '../models/level.dart';
import '../models/question.dart';

/// The 6 seed questions of the Phase 0 skeleton.
final List<Question> sampleQuestions = [
  Question(
    id: 'seed-dart-b-01',
    statement: "What does print('Hello') do in Dart?",
    options: const [
      'It reads text typed by the user',
      'It displays Hello in the console',
      'It deletes the Hello variable',
      'It stops the program',
    ],
    correctIndex: 1,
    explanation:
        "print() writes a value to the console. Here, it displays the text Hello.",
    language: 'Dart',
    level: Level.beginner,
  ),
  Question(
    id: 'seed-dart-b-02',
    statement: 'Which declaration creates a variable that cannot change?',
    options: const [
      'var name = "Ali";',
      'int number = 3;',
      'final city = "Berkane";',
      'String text = "Hi";',
    ],
    correctIndex: 2,
    explanation:
        'final creates a variable whose value can be assigned only once.',
    language: 'Dart',
    level: Level.beginner,
  ),
  Question(
    id: 'seed-dart-b-03',
    statement: 'What is the value of x after this line? int x = 2 + 3;',
    options: const ['23', '5', '6', 'Error'],
    correctIndex: 1,
    explanation: 'The + operator adds the two numbers: 2 + 3 = 5.',
    language: 'Dart',
    level: Level.beginner,
  ),
  Question(
    id: 'seed-dart-b-04',
    statement: 'How do we insert a variable name inside a Dart string?',
    options: const ['With #name', 'With @name', 'With %name', 'With \$name'],
    correctIndex: 3,
    explanation:
        'Dart uses string interpolation: "Hello \$name" inserts the value of name.',
    language: 'Dart',
    level: Level.beginner,
  ),
  Question(
    id: 'seed-dart-b-05',
    statement: 'Which line correctly creates a list of two numbers in Dart?',
    options: const [
      'var numbers = [10, 20];',
      'var numbers = (10, 20);',
      'var numbers = {10, 20};',
      'var numbers = "10, 20";',
    ],
    correctIndex: 0,
    explanation: 'A Dart list literal uses square brackets: [10, 20].',
    language: 'Dart',
    level: Level.beginner,
  ),
  Question(
    id: 'seed-dart-b-06',
    statement: 'What does this condition check? age >= 18',
    options: const [
      'age is exactly 18',
      'age is different from 18',
      'age is 18 or more',
      'age is less than 18',
    ],
    correctIndex: 2,
    explanation:
        'The operator >= means "greater than or equal to", so 18 or more.',
    language: 'Dart',
    level: Level.beginner,
  ),
];
