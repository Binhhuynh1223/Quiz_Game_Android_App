import 'package:pocketbase/pocketbase.dart';
import '../models/question.dart';

class PocketBaseService {
  static final PocketBaseService _instance = PocketBaseService._internal();
  late final PocketBase client;

  factory PocketBaseService() {
    return _instance;
  }

  PocketBaseService._internal() {
    client = PocketBase('http://10.0.2.2:8090');
  }

  Future<List<RecordModel>> getQuestions() async {
    try {
      final records = await client.collection('questions').getFullList();
      return records;
    } catch (e) {
      print('Error fetching questions: $e');
      return [];
    }
  }

  Future<List<Question>> getRandomQuestionsByCategory(String category) async {
    try {
      // First, try to get the raw response
      final ResultList result = await client.collection('questions').getList(
            page: 1,
            perPage: 500,
            filter: 'category ~ "$category"',
          );

      if (result.items.isEmpty) {
        print('No questions found for category: $category');
        return [];
      }

      final questions = result.items.map((record) {
        final data = record.toJson();
        data['id'] = record.toJson()['id'].toString();
        return Question.fromJson(data);
      }).toList();

      questions.shuffle();
      return questions.take(10).toList();
    } catch (e, stackTrace) {
      print('Error fetching questions by category: $e');
      print('Stack trace: $stackTrace');
      return [];
    }
  }
}
