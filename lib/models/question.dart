import 'package:html_unescape/html_unescape.dart';

class Question {
  final String question;
  final List<String> options;
  final String correctAnswer;

  Question({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    var unescape = HtmlUnescape();

    // Decode HTML entities in the question and answers
    String decodedQuestion = unescape.convert(json['question']);
    String decodedCorrectAnswer = unescape.convert(json['correct_answer']);

    // Decode options by combining incorrect answers with the correct answer
    List<String> options = (json['incorrect_answers'] as List<dynamic>)
        .map((answer) => unescape.convert(answer.toString()))
        .toList();

    options.add(decodedCorrectAnswer);
    options.shuffle();

    return Question(
      question: decodedQuestion,
      options: options,
      correctAnswer: decodedCorrectAnswer,
    );
  }
}
