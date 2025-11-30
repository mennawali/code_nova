class QuizQuestion {
  final String question;
  final Map<String, String> options;
  final String correctAnswer;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

class LevelQuiz {
  final int levelIndex;
  final List<QuizQuestion> questions;

  LevelQuiz({
    required this.levelIndex,
    required this.questions,
  });
}