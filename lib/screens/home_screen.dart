// Home screen: the first screen of the app (owner: M1, task T-11).
//
// What the student sees here:
// - one card per language present in the catalog (BR-15),
// - the number of questions in each language,
// - buttons to the History and to Question Management,
// - an empty state when the catalog has no question yet (BR-11).
//
// The languages are NOT hard-coded: they come from QuestionProvider.
// So adding a question in a new language makes a new card appear,
// and deleting the last question of a language removes its card.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_routes.dart';
import '../providers/question_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/language_card.dart';

/// Home screen: choose a language to start a quiz.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// Counts the questions written in [language] in the catalog.
  int _questionCountFor(QuestionProvider catalog, String language) {
    var count = 0;
    for (final question in catalog.questions) {
      if (question.language == language) count++;
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    // Screens READ state with context.watch inside build:
    // when the catalog changes, this screen rebuilds automatically.
    final catalog = context.watch<QuestionProvider>();
    final languages = catalog.languages;

    return Scaffold(
      appBar: AppBar(title: const Text('DevQuiz')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Choisissez un langage',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Répondez à 5 questions, puis découvrez votre score '
              'et la correction.',
            ),
            const SizedBox(height: 16),

            // The middle zone takes all the remaining height.
            Expanded(
              child:
                  languages.isEmpty
                      // BR-11: empty catalog -> friendly message + action.
                      ? EmptyState(
                        message:
                            'Aucune question pour le moment. '
                            'Ajoutez-en via la gestion des questions.',
                        icon: Icons.school_outlined,
                        actionLabel: 'Ajouter ma première question',
                        onAction:
                            () => Navigator.pushNamed(
                              context,
                              AppRoutes.questions,
                            ),
                      )
                      // BR-15: one card per language of the catalog.
                      : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2, // two cards per row
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio:
                                  1.15, // width / height of a card
                            ),
                        itemCount: languages.length,
                        itemBuilder: (context, index) {
                          final language = languages[index];
                          return LanguageCard(
                            language: language,
                            questionCount: _questionCountFor(catalog, language),
                            // The level screen receives the language
                            // as a route argument (see CONTRACTS.md).
                            onTap:
                                () => Navigator.pushNamed(
                                  context,
                                  AppRoutes.levels,
                                  arguments: language,
                                ),
                          );
                        },
                      ),
            ),

            const SizedBox(height: 16),

            // Bottom buttons, always visible.
            OutlinedButton.icon(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.history),
              icon: const Icon(Icons.history),
              label: const Text('Historique'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed:
                  () => Navigator.pushNamed(context, AppRoutes.questions),
              icon: const Icon(Icons.question_answer_outlined),
              label: const Text('Gérer les questions'),
            ),
          ],
        ),
      ),
    );
  }
}
