import 'package:flutter/material.dart';
import 'package:quiz_app/questions_summary.dart';
import 'package:quiz_app/model/quiz_question.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    required this.chosenAnswers,
    required this.questions,
    required this.onRestart,
    super.key,
  });

  final List<String> chosenAnswers;
  final List<QuizQuestion> questions;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final summary = List.generate(chosenAnswers.length, (index) {
      return {
        'question': questions[index].text,
        'correct': questions[index].answers[0],
        'user': chosenAnswers[index],
      };
    });

    final correctCount = summary.where(
      (item) => item['user'] == item['correct'],
    ).length;

    return Container(decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.blue, Colors.purple],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'You got $correctCount out of ${questions.length} correct!',
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 20),
          QuestionsSummary(summary),
          ElevatedButton(
            onPressed: onRestart,
            child: const Text('Restart Quiz'),
          ),
        ],
      ),
    );
  }
}