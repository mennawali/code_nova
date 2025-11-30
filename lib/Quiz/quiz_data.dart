import 'quiz_model.dart';

List<LevelQuiz> levelQuizzes = [
  // Level 0: Sequence
  LevelQuiz(
    levelIndex: 0,
    questions: [
      QuizQuestion(
        question: "1- What does sequence mean in coding?",
        options: {
          'A': 'Doing things in any order',
          'B': 'Doing things step by step',
          'C': 'Doing only one thing',
        },
        correctAnswer: 'B',
      ),
      QuizQuestion(
        question: "2- If we change the order of the steps, what happens?",
        options: {
          'A': 'The program works the same',
          'B': 'The program might do something wrong',
          'C': 'The robot moves faster',
        },
        correctAnswer: 'B',
      ),
      QuizQuestion(
        question: "3- Which one is NOT a sequence?",
        options: {
          'A': 'Making a sandwich',
          'B': 'Getting dressed',
          'C': 'Jumping randomly',
        },
        correctAnswer: 'C',
      ),
      QuizQuestion(
        question: "4- Which of these is in the correct order to brush your teeth?",
        options: {
          'A': 'putToothpaste(); brushTeeth(); rinseMouth();',
          'B': 'brushTeeth(); rinseMouth(); putToothpaste();',
          'C': 'rinseMouth(); putToothpaste(); brushTeeth();',
        },
        correctAnswer: 'A',
      ),
    ],
  ),

  // Level 1: Variables
  LevelQuiz(
    levelIndex: 1,
    questions: [
      QuizQuestion(
        question: "1- What is a variable in coding?",
        options: {
          'A': 'A robot that moves',
          'B': 'A container that stores information',
          'C': 'A type of game',
        },
        correctAnswer: 'B',
      ),
      QuizQuestion(
        question: "2- Can the value inside a variable change?",
        options: {
          'A': 'Yes, we can change it anytime',
          'B': 'No, it stays the same forever',
          'C': 'Only on Sundays',
        },
        correctAnswer: 'A',
      ),
      QuizQuestion(
        question: "3- If we write: name = \"Ali\", what is \"Ali\"?",
        options: {
          'A': 'The variable',
          'B': 'A number',
          'C': 'The value stored in the variable',
        },
        correctAnswer: 'C',
      ),
      QuizQuestion(
        question: "4- Which of these is a correct variable?",
        options: {
          'A': '5 = age',
          'B': 'age = 5',
          'C': '= age 5',
        },
        correctAnswer: 'B',
      ),
    ],
  ),

  // Level 2: Conditions
  LevelQuiz(
    levelIndex: 2,
    questions: [
      QuizQuestion(
        question: "1- What does an IF do?",
        options: {
          'A': 'Checks if something is true',
          'B': 'Draws a picture',
          'C': 'Makes the robot dance',
        },
        correctAnswer: 'A',
      ),
      QuizQuestion(
        question: "2- What happens if the condition is TRUE?",
        options: {
          'A': 'The code sleeps',
          'B': 'The robot does the action',
          'C': 'Nothing happens',
        },
        correctAnswer: 'B',
      ),
      QuizQuestion(
        question: "3- What happens if the condition is FALSE?",
        options: {
          'A': 'The robot repeats',
          'B': 'The robot breaks',
          'C': 'The robot does nothing',
        },
        correctAnswer: 'C',
      ),
      QuizQuestion(
        question: "4- What does ELSE mean?",
        options: {
          'A': 'Same as IF',
          'B': 'Do something different',
          'C': 'Stop the game',
        },
        correctAnswer: 'B',
      ),
    ],
  ),

  // Level 3: Loops
  LevelQuiz(
    levelIndex: 3,
    questions: [
      QuizQuestion(
        question: "1- What does a LOOP do?",
        options: {
          'A': 'Repeats actions multiple times',
          'B': 'Stops the robot',
          'C': 'Changes colors',
        },
        correctAnswer: 'A',
      ),
      QuizQuestion(
        question: "2- What is a FOR loop used for?",
        options: {
          'A': 'Checks a condition once',
          'B': 'Repeats code a fixed number of times',
          'C': 'Randomly does actions',
        },
        correctAnswer: 'B',
      ),
      QuizQuestion(
        question: "3- What does a WHILE loop do?",
        options: {
          'A': 'Executes code once',
          'B': 'Stops immediately',
          'C': 'Repeats as long as condition is true',
        },
        correctAnswer: 'C',
      ),
      QuizQuestion(
        question: "4- What can a LOOP help robots do?",
        options: {
          'A': 'Finish tasks faster by repeating',
          'B': 'Sleep more',
          'C': 'Forget instructions',
        },
        correctAnswer: 'A',
      ),
    ],
  ),

  // Level 4: Functions
  LevelQuiz(
    levelIndex: 4,
    questions: [
      QuizQuestion(
        question: "1- What is a function in coding?",
        options: {
          'A': 'A robot',
          'B': 'A set of steps with a name',
          'C': 'A computer error',
        },
        correctAnswer: 'B',
      ),
      QuizQuestion(
        question: "2- Why do we use functions?",
        options: {
          'A': 'To make code shorter and easier',
          'B': 'To make drawings',
          'C': 'To make the computer sleep',
        },
        correctAnswer: 'A',
      ),
      QuizQuestion(
        question: "3- Which one is a function?",
        options: {
          'A': 'runFast();',
          'B': 'banana',
          'C': 'Jumping randomly',
        },
        correctAnswer: 'A',
      ),
      QuizQuestion(
        question: "4- What happens when we change steps inside a function?",
        options: {
          'A': 'Nothing changes',
          'B': 'The function may produce the wrong result',
          'C': 'It becomes faster',
        },
        correctAnswer: 'B',
      ),
    ],
  ),

  // Level 5: Stack
  LevelQuiz(
    levelIndex: 5,
    questions: [
      QuizQuestion(
        question: "1- What is a stack in coding?",
        options: {
          'A': 'A line of robots',
          'B': 'A pile where last in is first out',
          'C': 'A random list of numbers',
        },
        correctAnswer: 'B', // تم التصليح من 'A' إلى 'B'
      ),
      QuizQuestion(
        question: "2- In a stack, which item is removed first?",
        options: {
          'A': 'The last item added',
          'B': 'The first item added',
          'C': 'Any item randomly',
        },
        correctAnswer: 'A',
      ),
      QuizQuestion(
        question: "3- Which of these is NOT like a stack?",
        options: {
          'A': 'Books piled on a table',
          'B': 'Plates stacked in a cupboard',
          'C': 'Chairs in a circle',
        },
        correctAnswer: 'C',
      ),
      QuizQuestion(
        question: "4- If we push A, B, C in order, which is popped first?",
        options: {
          'A': 'A',
          'B': 'C',
          'C': 'B',
        },
        correctAnswer: 'B', // تم التصليح من 'C' إلى 'B'
      ),
    ],
  ),

  // Level 6: Queue
  LevelQuiz(
    levelIndex: 6,
    questions: [
      QuizQuestion(
        question: "1- What is a queue in coding?",
        options: {
          'A': 'A stack of plates',
          'B': 'A line where the first comes first served',
          'C': 'Robots jumping randomly',
        },
        correctAnswer: 'B',
      ),
      QuizQuestion(
        question: "2- Which principle does a queue follow?",
        options: {
          'A': 'FIFO (First In First Out)',
          'B': 'LIFO (Last In First Out)',
          'C': 'Random order',
        },
        correctAnswer: 'A',
      ),
      QuizQuestion(
        question: "3- What happens if a robot joins a queue?",
        options: {
          'A': 'It gets to the front immediately',
          'B': 'It disappears',
          'C': 'It waits at the end of the line',
        },
        correctAnswer: 'C',
      ),
      QuizQuestion(
        question: "4- Which is an example of a queue in real life?",
        options: {
          'A': 'A stack of books',
          'B': 'Waiting in line at the ice cream shop',
          'C': 'Throwing coins randomly',
        },
        correctAnswer: 'B',
      ),
    ],
  ),
];