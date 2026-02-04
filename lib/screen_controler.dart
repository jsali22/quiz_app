
// Screen is a type. its a name for a set of values
import 'package:flutter/material.dart';
import 'package:quiz_app/question_screen.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/result_screen.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/model/quiz_question.dart';

enum Screen {start, question, result}

class ScreenControler extends StatefulWidget {
  const ScreenControler({required this.nextScreen, super.key});

  final Screen nextScreen;

  @override
  State<ScreenControler> createState() => _ScreenControlerState();
}

class _ScreenControlerState extends State<ScreenControler> {
  late Screen currScreen;
  List<String> selectedAnswers = [];
  late List<QuizQuestion> shuffledQuestions;
  
  @override
  void initState() {
    super.initState();
    currScreen = widget.nextScreen;
  }

  void startQuiz() {
    shuffledQuestions = List.of(questions);
    shuffledQuestions.shuffle();
    selectedAnswers.clear();

    setState(() {
      currScreen = Screen.question;
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        currScreen = Screen.result;
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers.clear();
      currScreen = Screen.start;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (currScreen == Screen.start) {
      return StartScreen(startQuiz);
    } else if (currScreen == Screen.question) {
      return QuestionScreen(shuffledQuestions: shuffledQuestions,
      onSelectAnswer: chooseAnswer,);
    } else {
      return ResultScreen(
        chosenAnswers: selectedAnswers,
        questions: shuffledQuestions,
        onRestart: restartQuiz,
      );
    }
  }
}