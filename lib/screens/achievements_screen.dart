import 'package:ct484_project/services/database_service.dart';
import 'package:flutter/material.dart';

class AchievementsScreen extends StatelessWidget {
  static const routeName = '/achievements';

  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surfaceContainerHigh,
        title: Text(
          'Achievements',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.onSurface),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: FutureBuilder<Map<String, int>>(
          future: DatabaseService().getStatistics(), //SQLite
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            final stats =
                snapshot.data ?? {'quizzes_taken': 0, 'perfect_quizzes': 0};
            final quizzesTaken = stats['quizzes_taken']!;
            final perfectQuizzes = stats['perfect_quizzes']!;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              'Quizzes Taken',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '$quizzesTaken',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    color: colorScheme.primary,
                                  ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              'Perfect Quizzes',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '$perfectQuizzes',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    color: colorScheme.primary,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                _buildAchievementCard(
                  context,
                  title: 'Quick Learner',
                  description: 'Complete 5 quizzes',
                  icon: Icons.speed,
                  progress: quizzesTaken,
                  total: 5,
                  colorScheme: colorScheme,
                ),
                _buildAchievementCard(
                  context,
                  title: 'Perfect Score',
                  description: 'Get 100% in any quiz',
                  icon: Icons.star,
                  progress: perfectQuizzes,
                  total: 1,
                  colorScheme: colorScheme,
                ),
                _buildAchievementCard(
                  context,
                  title: 'Knowledge Master',
                  description: 'Complete 50 questions',
                  icon: Icons.school,
                  progress: quizzesTaken * 10,
                  total: 50,
                  colorScheme: colorScheme,
                ),
              ],
            );
          }),
    );
  }

  Widget _buildAchievementCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required int progress,
    required int total,
    required ColorScheme colorScheme,
  }) {
    final percentage = (progress / total).clamp(0.0, 1.0);
    final isCompleted = progress >= total;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? colorScheme.primaryContainer
                        : colorScheme.surfaceVariant,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: isCompleted
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: percentage,
              backgroundColor: colorScheme.surfaceVariant,
              valueColor: AlwaysStoppedAnimation<Color>(
                isCompleted ? Colors.green : colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$progress/$total',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
