import 'package:flutter/material.dart';

class SummaryItem extends StatelessWidget {
  const SummaryItem(this.data, {super.key});
  final Map<String, String> data;

  @override
  Widget build(BuildContext context) {
    final isCorrect = data['user'] == data['correct'];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          isCorrect ? Icons.check_circle : Icons.cancel,
          color: isCorrect ? Colors.green : Colors.red,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(data['question']!),
              Text('Your answer: ${data['user']}'),
              Text('Correct answer: ${data['correct']}'),
            ],
          ),
        ),
      ],
    );
  }
}