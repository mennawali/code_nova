import 'package:code_nova/Quiz/quiz_data.dart';
import 'package:code_nova/Quiz/quiz_model.dart';
import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../firebase/user_orogress_service.dart';
import '../planets/good_bye.dart';
import '../stories/level_story_screen.dart';
import '../stories/story_data.dart';



class QuizScreen extends StatefulWidget {
  final int levelIndex;

  QuizScreen({required this.levelIndex});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late LevelQuiz currentQuiz;
  List<String?> selectedAnswers = [];
  bool isSubmitted = false;
  final UserProgressService _progressService = UserProgressService();

  @override
  void initState() {
    super.initState();
    currentQuiz = levelQuizzes.firstWhere(
          (quiz) => quiz.levelIndex == widget.levelIndex,
    );
    selectedAnswers = List.filled(currentQuiz.questions.length, null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    "Quiz",
                    style: TextStyle(
                      fontSize: 36,
                      color: AppColors.secondary,
                      fontFamily: "Fredoka",
                    ),
                  ),
                ),
              ),

              ...List.generate(
                currentQuiz.questions.length,
                    (index) => buildQuestion(index),
              ),

              SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Center(
                  child: SizedBox(
                    width: 350,
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.button,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: checkAnswers,
                      child: Text(
                        "Finish",
                        style: TextStyle(
                          color: AppColors.secondary,
                          fontSize: 27,
                          fontFamily: "Fredoka",
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildQuestion(int questionIndex) {
    final question = currentQuiz.questions[questionIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            question.question,
            style: TextStyle(
              fontSize: 22,
              color: AppColors.secondary,
              fontFamily: "Fredoka",
            ),
          ),
        ),

        ...question.options.entries.map((entry) {
          return buildAnswerOption(
            entry.key,
            entry.value,
            selectedAnswers[questionIndex],
            questionIndex,
            question.correctAnswer,
          );
        }).toList(),

        SizedBox(height: 15),
      ],
    );
  }

  Widget buildAnswerOption(
      String letter,
      String text,
      String? selectedAnswer,
      int questionIndex,
      String correctAnswer,
      ) {
    bool isSelected = selectedAnswer == letter;
    bool isCorrect = correctAnswer == letter;

    Color backgroundColor = AppColors.story;
    Color borderColor = AppColors.story;

    if (isSubmitted) {
      if (isSelected) {
        backgroundColor = isCorrect ? Colors.green.shade100 : Colors.red.shade100;
        borderColor = isCorrect ? Colors.green : Colors.red;
      } else if (isCorrect) {
        backgroundColor = Colors.green.shade100;
        borderColor = Colors.green;
      }
    } else if (isSelected) {
      backgroundColor = AppColors.container_sequence;
      borderColor = AppColors.primary;
    }

    return GestureDetector(
      onTap: isSubmitted
          ? null
          : () {
        setState(() {
          selectedAnswers[questionIndex] = letter;
        });
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: borderColor,
            width: isSubmitted ? 3 : (isSelected ? 2 : 1),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.primary : AppColors.secondary,
                border: Border.all(
                  color: isSelected ? AppColors.secondary : AppColors.primary,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  letter,
                  style: TextStyle(
                    color: isSelected ? AppColors.secondary : AppColors.primary,
                    fontFamily: "Fredoka",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: isSelected
                      ? AppColors.secondary
                      : AppColors.primary.withOpacity(0.6),
                  fontSize: 20,
                  fontFamily: "Fredoka",
                ),
              ),
            ),
            if (isSubmitted && isSelected)
              Icon(
                isCorrect ? Icons.check_circle : Icons.cancel,
                color: isCorrect ? Colors.green : Colors.red,
                size: 28,
              ),
          ],
        ),
      ),
    );
  }

  void checkAnswers() async {
    if (selectedAnswers.contains(null)) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: AppColors.primary,
          title: Text(
            'Incomplete Quiz',
            style: TextStyle(
              color: AppColors.secondary,
              fontFamily: "Fredoka",
              fontSize: 24,
            ),
          ),
          content: Text(
            'Please answer all questions before submitting.',
            style: TextStyle(
              color: AppColors.secondary,
              fontFamily: "Fredoka",
              fontSize: 18,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'OK',
                style: TextStyle(
                  color: AppColors.button,
                  fontFamily: "Fredoka",
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
      );
      return;
    }

    setState(() {
      isSubmitted = true;
    });

    int correctCount = 0;
    for (int i = 0; i < currentQuiz.questions.length; i++) {
      if (selectedAnswers[i] == currentQuiz.questions[i].correctAnswer) {
        correctCount++;
      }
    }

    bool allCorrect = correctCount == currentQuiz.questions.length;

    // ⭐ حفظ النتيجة في Firebase
    await _progressService.saveQuizScore(widget.levelIndex, correctCount);

    if (allCorrect) {
      // ⭐ إتمام الـ Level
      await _progressService.completeLevel(widget.levelIndex);
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.primary,
        title: Text(
          allCorrect ? 'Perfect Score! 🎉' : 'Quiz Complete',
          style: TextStyle(
            color: AppColors.secondary,
            fontFamily: "Fredoka",
            fontSize: 24,
          ),
        ),
        content: Text(
          'You got $correctCount out of ${currentQuiz.questions.length} questions correct!',
          style: TextStyle(
            color: AppColors.secondary,
            fontFamily: "Fredoka",
            fontSize: 18,
          ),
        ),
        actions: [
          if (!allCorrect)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  selectedAnswers = List.filled(currentQuiz.questions.length, null);
                  isSubmitted = false;
                });
              },
              child: Text(
                'Try Again',
                style: TextStyle(
                  color: AppColors.button,
                  fontFamily: "Fredoka",
                  fontSize: 18,
                ),
              ),
            ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              if (allCorrect) {
                if (widget.levelIndex + 1 < stories.length) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LevelStoryScreen(
                        levelIndex: widget.levelIndex + 1,
                      ),
                    ),
                  );
                } else {

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GoodbyeScreen(),
                    ),
                  );
                }
              }
            },
            child: Text(
              'OK',
              style: TextStyle(
                color: AppColors.button,
                fontFamily: "Fredoka",
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}