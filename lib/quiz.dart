import 'package:flutter/material.dart';
import 'package:quiz_app/home_page.dart';
import 'package:quiz_app/questions_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  late Widget activeScreen;

  @override
  void initState() {

      super.initState();
    activeScreen = HomePage(
      switchScreen,

      colors: [
        const Color.fromARGB(255, 65, 100, 140),
        const Color.fromARGB(255, 196, 193, 220),
      ],
    );
  
  }

  void switchScreen() {
    setState(() {
      activeScreen = const QuestionsScreen();
    });
  }

  Widget build(context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          child: activeScreen),
          ),
    );
  }
}
