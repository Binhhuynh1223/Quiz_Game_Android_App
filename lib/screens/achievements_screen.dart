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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildAchievementCard(
            context,
            title: 'Quick Learner',
            description: 'Complete 5 quizzes',
            icon: Icons.speed,
            progress: 3,
            total: 5,
            colorScheme: colorScheme,
          ),
          _buildAchievementCard(
            context,
            title: 'Perfect Score',
            description: 'Get 100% in any quiz',
            icon: Icons.star,
            progress: 0,
            total: 1,
            colorScheme: colorScheme,
          ),
          _buildAchievementCard(
            context,
            title: 'Knowledge Master',
            description: 'Complete 50 questions',
            icon: Icons.school,
            progress: 25,
            total: 50,
            colorScheme: colorScheme,
          ),
        ],
      ),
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
