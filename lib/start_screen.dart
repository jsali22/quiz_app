import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget { // extends StatelessWidget == is a StatelessWidget
  const StartScreen(this.startQuiz, {super.key}); // defining a const constructor

  // In Dart, variables that are final cannot be reassigned a new value after they have been initialized.
  // In Dart, const means the value is constant and determined at compile-time.
  final void Function() startQuiz; // defining a final field to hold the callback functionß

  @override
  Widget build(BuildContext context) {
    return Container(decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.blue, Colors.purple],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // center the column contents vertically
          children: [
            FractionallySizedBox(
              widthFactor: 0.67, // image is 2/3 of the width of screen
              child: Image.asset('assets/images/start-screen.png'), // returning an Image widget that loads an asset image
            ),
            const SizedBox(height: 30), // adding vertical space of 80 pixels
            ElevatedButton.icon( // an elevated button with an icon
              onPressed: startQuiz,  // same as onPressed: () {}
              label: Text('Start Quiz',
              style: TextStyle(color: Colors.black, fontSize: 24),
              ),
              icon: const Icon(Icons.arrow_right_alt),
            )
          ],
        ),
      ),
    );
  }
}