import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/model/quiz_question.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({required this.shuffledQuestions, required this.onSelectAnswer, super.key});

  final List<QuizQuestion> shuffledQuestions;
  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {

  int questionIndex = 0;
  late List<String> shuffledAnswers;

  @override
  void initState() {
    super.initState();
    shuffledAnswers = widget.shuffledQuestions[questionIndex].answers.toList();
    shuffledAnswers.shuffle();
  }

  void answerQuestion(String answer) {
    widget.onSelectAnswer(answer);

    setState(() {
      questionIndex++;

      if (questionIndex < widget.shuffledQuestions.length) {
        shuffledAnswers = widget.shuffledQuestions[questionIndex].answers.toList();
        shuffledAnswers.shuffle();
      }
    });
  }

  @override
Widget build(BuildContext context) {
  final question = widget.shuffledQuestions[questionIndex];

  return Container(
    decoration: const BoxDecoration(
    gradient: LinearGradient(
      colors: [Colors.blue, Colors.pink],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          question.text,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        ...shuffledAnswers.map(
          (ans) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: ElevatedButton(
              onPressed: () => answerQuestion(ans),
              child: Text(ans),
            ),
          ),
        ),
      ],
    ),
  );
}
}