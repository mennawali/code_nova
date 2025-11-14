import 'package:flutter/material.dart';
import 'level1_quiz.dart';
import 'app_colors.dart';

class SequencePlanet extends StatefulWidget {
  @override
  State<SequencePlanet> createState() => _SequencePlanetState();
}

class _SequencePlanetState extends State<SequencePlanet> {
  List<String> droppedItems1 = [];
  List<String> droppedItems2 = [];
  List<String> droppedItems3 = [];

  bool isSubmitted = false;
  bool isCorrect1 = false;
  bool isCorrect2 = false;
  bool isCorrect3 = false;

  // الترتيب الصحيح لكل مجموعة
  final List<String> correctSequence1 = [
    'Add fuel',
    '''   Check 
   systems''',
    ''' Countdown
     3...2...1''',
    ''' Launch the 
     rocket''',
  ];

  final List<String> correctSequence2 = [
    '''   Put soil in   
      the pot''',
    '''    Plant the         
        seed''',
    ''' Add water''',
    '''   The flower 
       grows''',
  ];

  final List<String> correctSequence3 = [
    ''' Crack the  
       egg''',
    '''  Pour it into   
     the pan''',
    '''  Cook for a 
few seconds''',
    '''   Serve it   
  on a plate''',
  ];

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
                child: Text(
                  "Sequence Planet",
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontFamily: "Fredoka",
                    fontSize: 36,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 40, left: 14),
                child: Text(
                  " Arrange The Following :",
                  style: TextStyle(
                    fontSize: 25,
                    color: AppColors.secondary,
                    fontFamily: "Fredoka",
                  ),
                ),
              ),
              // Drop Zone 1 - Rocket
              buildDropZone(droppedItems1, 1, isCorrect1),
              Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: Center(
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      buildDraggableItem(''' Countdown
     3...2...1''', "countdown"),
                      buildDraggableItem('Add fuel', "fuel"),
                      buildDraggableItem(''' Launch the 
     rocket''', "launch"),
                      buildDraggableItem('''   Check 
   systems''', "check"),
                    ],
                  ),
                ),
              ),
              // Drop Zone 2 - Plant
              buildDropZone(droppedItems2, 2, isCorrect2),
              Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: Center(
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      buildDraggableItem(''' Add water''', "water"),
                      buildDraggableItem('''    Plant the         
        seed''', "seed"),
                      buildDraggableItem('''   The flower 
       grows''', "grows"),
                      buildDraggableItem('''   Put soil in   
      the pot''', "soil"),
                    ],
                  ),
                ),
              ),
              // Drop Zone 3 - Egg
              buildDropZone(droppedItems3, 3, isCorrect3),
              Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: Center(
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      buildDraggableItem(''' Crack the  
       egg''', "crack"),
                      buildDraggableItem('''  Cook for a 
few seconds''', "cook"),
                      buildDraggableItem('''  Pour it into   
     the pan''', "pour"),
                      buildDraggableItem('''   Serve it   
  on a plate''', "serve"),
                    ],
                  ),
                ),
              ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDropZone(List<String> droppedItems, int zoneNumber, bool isCorrect) {
    Color borderColor = AppColors.sequence;

    if (isSubmitted) {
      borderColor = isCorrect ? Colors.green : Colors.red;
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: DragTarget<String>(
          onAccept: (data) {
            setState(() {
              droppedItems.add(data);
              isSubmitted = false; // إعادة تعيين الحالة عند إضافة عنصر جديد
            });
          },
          onWillAccept: (data) => true,
          builder: (context, candidateData, rejectedData) {
            return Container(
              height: 90,
              width: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.sequence,
                border: Border.all(
                  color: candidateData.isNotEmpty
                      ? AppColors.secondary
                      : (isSubmitted ? borderColor : AppColors.sequence),
                  width: isSubmitted ? 3 : (candidateData.isNotEmpty ? 2 : 0),
                ),
              ),
              child: droppedItems.isEmpty
                  ? Center(
                child: Text(
                  'Drop here',
                  style: TextStyle(
                    color: AppColors.secondary.withOpacity(0.5),
                    fontFamily: "Fredoka",
                    fontSize: 20,
                  ),
                ),
              )
                  : Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: droppedItems.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: GestureDetector(
                        onLongPress: () {
                          setState(() {
                            droppedItems.removeAt(index);
                            isSubmitted = false;
                          });
                        },
                        child: Container(
                          width: 75,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.container_sequence,
                          ),
                          child: Center(
                            child: Text(
                              droppedItems[index],
                              style: TextStyle(
                                color: AppColors.secondary,
                                fontFamily: "Fredoka",
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildDraggableItem(String text, String id) {
    return Draggable<String>(
      data: text,
      feedback: Material(
        color: Colors.transparent,
        child: Container(
          width: 85,
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppColors.container_sequence.withOpacity(0.8),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: AppColors.secondary,
                fontFamily: "Fredoka",
                fontSize: 15,
              ),
            ),
          ),
        ),
      ),
      childWhenDragging: Container(
        width: 85,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.container_sequence.withOpacity(0.3),
        ),
      ),
      child: Container(
        width: 85,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.container_sequence,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: AppColors.secondary,
              fontFamily: "Fredoka",
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }

  bool checkSequence(List<String> userSequence, List<String> correctSequence) {
    if (userSequence.length != correctSequence.length) return false;

    for (int i = 0; i < userSequence.length; i++) {
      if (userSequence[i] != correctSequence[i]) return false;
    }
    return true;
  }

  void checkAnswers() {
    setState(() {
      isSubmitted = true;
      isCorrect1 = checkSequence(droppedItems1, correctSequence1);
      isCorrect2 = checkSequence(droppedItems2, correctSequence2);
      isCorrect3 = checkSequence(droppedItems3, correctSequence3);
    });

    bool allCorrect = isCorrect1 && isCorrect2 && isCorrect3;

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
                // لو كل الإجابات صح، روح لـ Level1Quiz
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Level1Quiz()),
                );
              } else {
                setState(() {
                  // مسح الترتيب الغلط فقط
                  if (!isCorrect1) droppedItems1.clear();
                  if (!isCorrect2) droppedItems2.clear();
                  if (!isCorrect3) droppedItems3.clear();
                  isSubmitted = false;
                });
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