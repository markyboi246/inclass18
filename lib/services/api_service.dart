import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/question.dart';

class ApiService {
  static const String _baseUrl = 'https://opentdb.com/api.php';

  /// Fetches trivia questions from the Open Trivia Database API
  ///
  /// Parameters:
  /// - amount: 10 questions
  /// - category: 9 (General Knowledge)
  /// - difficulty: easy
  /// - type: multiple choice
  static Future<List<Question>> fetchQuestions() async {
    final response = await http.get(
      Uri.parse(
        '$_baseUrl?amount=10&category=9&difficulty=easy&type=multiple',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      // Check if the API returned results
      if (data['response_code'] == 0 && data['results'] != null) {
        List<Question> questions = (data['results'] as List)
            .map((questionData) => Question.fromJson(questionData))
            .toList();
        return questions;
      } else {
        throw Exception('No questions returned from API');
      }
    } else {
      throw Exception('Failed to load questions: ${response.statusCode}');
    }
  }
}
