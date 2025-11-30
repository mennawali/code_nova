// lib/sequence_planet/sequence_planet_screen.dart

import 'package:code_nova/Quiz/quiz_screen.dart';
import 'package:code_nova/planets/sequence/sequence_checker.dart';
import 'package:code_nova/planets/sequence/sequence_data.dart';
import 'package:code_nova/planets/sequence/sequence_section.dart';
import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';


class SequencePlanet extends StatefulWidget {
  final int levelIndex;

  const SequencePlanet({Key? key, this.levelIndex = 0}) : super(key: key);

  @override
  State<SequencePlanet> createState() => _SequencePlanetState();
}

class _SequencePlanetState extends State<SequencePlanet> {

  Map<int, List<String>> droppedItems = {
    1: [],
    2: [],
    3: [],
  };


  bool isSubmitted = false;
  Map<int, bool> correctAnswers = {
    1: false,
    2: false,
    3: false,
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
              _buildHeader(),
              _buildInstructionText(),
              _buildSequenceSections(),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Center(
      child: Text(
        "Sequence Planet",
        style: TextStyle(
          color: AppColors.secondary,
          fontFamily: "Fredoka",
          fontSize: 36,
        ),
      ),
    );
  }

  Widget _buildInstructionText() {
    return Padding(
      padding: const EdgeInsets.only(top: 40, left: 14),
      child: Text(
        " Arrange The Following :",
        style: TextStyle(
          fontSize: 25,
          color: AppColors.secondary,
          fontFamily: "Fredoka",
        ),
      ),
    );
  }

  Widget _buildSequenceSections() {
    return Column(
      children: SequenceData.challenges.map((challenge) {
        return SequenceSection(
          challenge: challenge,
          droppedItems: droppedItems[challenge.id] ?? [],
          isCorrect: correctAnswers[challenge.id] ?? false,
          isSubmitted: isSubmitted,
          onItemDropped: (item) => _onItemDropped(challenge.id, item),
          onItemRemoved: (index) => _onItemRemoved(challenge.id, index),
        );
      }).toList(),
    );
  }

  Widget _buildSubmitButton() {
    return Padding(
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
            onPressed: _checkAnswers,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Submit",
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
    );
  }

  void _onItemDropped(int challengeId, String item) {
    setState(() {
      droppedItems[challengeId]?.add(item);
      isSubmitted = false;
    });
  }

  void _onItemRemoved(int challengeId, int index) {
    setState(() {
      droppedItems[challengeId]?.removeAt(index);
      isSubmitted = false;
    });
  }

  void _checkAnswers() {

    Map<int, List<String>> correctSequences = {};
    for (var challenge in SequenceData.challenges) {
      correctSequences[challenge.id] =
          challenge.correctSequence.map((item) => item.text).toList();
    }


    Map<int, bool> results = SequenceChecker.checkAllSequences(
      droppedItems,
      correctSequences,
    );

    setState(() {
      isSubmitted = true;
      correctAnswers = results;
    });

    bool allCorrect = SequenceChecker.areAllCorrect(results);

    _showResultDialog(allCorrect);
  }

  void _showResultDialog(bool allCorrect) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.primary,
        title: Text(
          allCorrect ? 'Excellent! 🎉' : 'Try Again! 💪',
          style: TextStyle(
            color: AppColors.secondary,
            fontFamily: "Fredoka",
            fontSize: 24,
          ),
        ),
        content: Text(
          allCorrect
              ? 'You got all sequences correct!'
              : 'Some sequences are incorrect. Check the red borders and try again!',
          style: TextStyle(
            color: AppColors.secondary,
            fontFamily: "Fredoka",
            fontSize: 18,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              if (allCorrect) {
                _navigateToQuiz();
              } else {
                _clearIncorrectAnswers();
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

  void _navigateToQuiz() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizScreen(levelIndex: widget.levelIndex),
      ),
    );
  }

  void _clearIncorrectAnswers() {
    setState(() {
      correctAnswers.forEach((key, isCorrect) {
        if (!isCorrect) {
          droppedItems[key]?.clear();
        }
      });
      isSubmitted = false;
    });
  }
}