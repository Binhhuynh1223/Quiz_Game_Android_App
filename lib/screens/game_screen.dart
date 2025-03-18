import 'package:flutter/material.dart';
import '../models/question.dart';
import '../services/pocketbase_service.dart';
import 'package:html_unescape/html_unescape.dart';

class GameScreen extends StatefulWidget {
  static const routeName = '/game';
  final String category;

  const GameScreen({super.key, required this.category});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late Future<List<Question>> _questionsFuture;
  int _currentQuestionIndex = 0;
  List<Question> _questions = [];
  final _unescape = HtmlUnescape();

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    print('Loading questions for category: ${widget.category}');
    _questionsFuture =
        PocketBaseService().getRandomQuestionsByCategory(widget.category);

    // Debug print the loaded questions
    final questions = await _questionsFuture;
    print('Loaded ${questions.length} questions');
    if (questions.isNotEmpty) {
      print('First question: ${questions[0].question}');
    }
  }

  List<String> _getAllAnswers(Question question) {
    List<String> allAnswers = question.incorrectAnswers
        .map((answer) => _unescape.convert(answer))
        .toList();
    allAnswers.add(_unescape.convert(question.correctAnswer));
    allAnswers.shuffle();
    return allAnswers;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            widget.category,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: SafeArea(
          child: FutureBuilder<List<Question>>(
            future: _questionsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                print('Error in FutureBuilder: ${snapshot.error}');
                return Center(
                    child: Text('Error loading questions: ${snapshot.error}'));
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                print(
                    'No questions available for category: ${widget.category}');
                return const Center(
                    child: Text('No questions available for this category'));
              }

              _questions = snapshot.data!;
              final currentQuestion = _questions[_currentQuestionIndex];
              final allAnswers = _getAllAnswers(currentQuestion);

              return Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(12),
                      color: colorScheme.tertiaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Question ${_currentQuestionIndex + 1}/10',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    color: colorScheme.onTertiaryContainer,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _unescape.convert(currentQuestion.question),
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                    color: colorScheme.onTertiaryContainer,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: allAnswers.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: ElevatedButton(
                            onPressed: () {
                              if (_currentQuestionIndex < 9) {
                                setState(() {
                                  _currentQuestionIndex++;
                                });
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              backgroundColor: colorScheme.secondaryContainer,
                              elevation: 2,
                            ),
                            child: Text(
                              allAnswers[index],
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    color: colorScheme.onSecondaryContainer,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
