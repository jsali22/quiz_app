import 'package:flutter/material.dart';
import 'package:quiz_app/screen_controler.dart';

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text('Quiz App')
      ),
      body: ScreenControler(nextScreen: Screen.start)
    )
  ),);
}