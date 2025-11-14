import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'condition_planet.dart';
import 'level_three_story.dart';
// import 'level_three_story.dart'; // استبدلها بالصفحة اللي بعد الكويز

class Level2Quiz extends StatefulWidget {
  @override
  State<Level2Quiz> createState() => _Level2QuizState();
}

class _Level2QuizState extends State<Level2Quiz> {
  String? selectedAnswer1;
  String? selectedAnswer2;
  String? selectedAnswer3;
  String? selectedAnswer4;

  bool isSubmitted = false;

  final Map<int, String> correctAnswers = {
    1: 'B',
    2: 'A',
    3: 'C',
    4: 'B',
  };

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
                    "Variables Quiz 🪐",
                    style: TextStyle(
                      fontSize: 36,
                      color: AppColors.secondary,
                      fontFamily: "Fredoka",
                    ),
                  ),
                ),
              ),

              // Question 1
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "1- What is a variable in coding?",
                  style: TextStyle(
                    fontSize: 22,
                    color: AppColors.secondary,
                    fontFamily: "Fredoka",
                  ),
                ),
              ),
              buildAnswerOption(
                'A',
                'A robot that moves',
                selectedAnswer1,
                1,
              ),
              buildAnswerOption(
                'B',
                'A container that stores information',
                selectedAnswer1,
                1,
              ),
              buildAnswerOption(
                'C',
                'A type of game',
                selectedAnswer1,
                1,
              ),

              SizedBox(height: 15),

              // Question 2
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "2- Can the value inside a variable change?",
                  style: TextStyle(
                    fontSize: 22,
                    color: AppColors.secondary,
                    fontFamily: "Fredoka",
                  ),
                ),
              ),
              buildAnswerOption(
                'A',
                'Yes, we can change it anytime',
                selectedAnswer2,
                2,
              ),
              buildAnswerOption(
                'B',
                'No, it stays the same forever',
                selectedAnswer2,
                2,
              ),
              buildAnswerOption(
                'C',
                'Only on Sundays',
                selectedAnswer2,
                2,
              ),

              SizedBox(height: 15),

              // Question 3
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "3- If we write: name = \"Ali\", what is \"Ali\"?",
                  style: TextStyle(
                    fontSize: 22,
                    color: AppColors.secondary,
                    fontFamily: "Fredoka",
                  ),
                ),
              ),
              buildAnswerOption(
                'A',
                'The variable',
                selectedAnswer3,
                3,
              ),
              buildAnswerOption(
                'B',
                'A number',
                selectedAnswer3,
                3,
              ),
              buildAnswerOption(
                'C',
                'The value stored in the variable',
                selectedAnswer3,
                3,
              ),

              SizedBox(height: 15),

              // Question 4
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "4- Which of these is a correct variable?",
                  style: TextStyle(
                    fontSize: 22,
                    color: AppColors.secondary,
                    fontFamily: "Fredoka",
                  ),
                ),
              ),
              buildAnswerOption(
                'A',
                '5 = age',
                selectedAnswer4,
                4,
              ),
              buildAnswerOption(
                'B',
                'age = 5',
                selectedAnswer4,
                4,
              ),
              buildAnswerOption(
                'C',
                '= age 5',
                selectedAnswer4,
                4,
              ),

              SizedBox(height: 15),

              // Submit Button
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Center(
                  child: Container(
                    width: 350,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColors.button,
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.button,
                        elevation: 0,
                      ),
                      onPressed: () {
                        checkAnswers();
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildAnswerOption(
      String letter,
      String text,
      String? selectedAnswer,
      int questionNumber,
      ) {
    bool isSelected = selectedAnswer == letter;
    bool isCorrect = correctAnswers[questionNumber] == letter;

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
      borderColor = AppColors.secondary;
    }

    return GestureDetector(
      onTap: isSubmitted
          ? null
          : () {
        setState(() {
          switch (questionNumber) {
            case 1:
              selectedAnswer1 = letter;
              break;
            case 2:
              selectedAnswer2 = letter;
              break;
            case 3:
              selectedAnswer3 = letter;
              break;
            case 4:
              selectedAnswer4 = letter;
              break;
          }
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
                color: isSelected ? AppColors.secondary : Colors.transparent,
                border: Border.all(
                  color: AppColors.secondary,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  letter,
                  style: TextStyle(
                    color: isSelected ? AppColors.primary : AppColors.secondary,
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
                  color: AppColors.primary,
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

  void checkAnswers() {
    if (selectedAnswer1 == null ||
        selectedAnswer2 == null ||
        selectedAnswer3 == null ||
        selectedAnswer4 == null) {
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

    bool allCorrect = selectedAnswer1 == correctAnswers[1] &&
        selectedAnswer2 == correctAnswers[2] &&
        selectedAnswer3 == correctAnswers[3] &&
        selectedAnswer4 == correctAnswers[4];

    int correctCount = 0;
    if (selectedAnswer1 == correctAnswers[1]) correctCount++;
    if (selectedAnswer2 == correctAnswers[2]) correctCount++;
    if (selectedAnswer3 == correctAnswers[3]) correctCount++;
    if (selectedAnswer4 == correctAnswers[4]) correctCount++;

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
          'You got $correctCount out of 4 questions correct!',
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
                  selectedAnswer1 = null;
                  selectedAnswer2 = null;
                  selectedAnswer3 = null;
                  selectedAnswer4 = null;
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
                // Navigate to next level
                Navigator.push(context, MaterialPageRoute(builder: (context) => LevelThreeStory()));
                print("Success! Moving to next level...");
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