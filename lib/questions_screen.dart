import 'package:flutter/material.dart';
import 'package:quiz_app/styled_text.dart';
import 'package:quiz_app/answerbutton.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key , required this.onSelectAnswer ,});

  final void Function(String answers) onSelectAnswer ;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;

  void answerQuestion() {

    widget.onSelectAnswer('....') ;
    setState(() {
      currentQuestionIndex ++;
    });
  }

  @override
  Widget build(context) {
    final currentQuestion = questions[currentQuestionIndex];
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 188, 87, 141),
            Color.fromARGB(255, 216, 168, 190),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Container(
        margin: EdgeInsets.all(40),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentQuestion.text,
               
                style : GoogleFonts.smoochSans
                (
                  color:const Color.fromARGB(255, 205, 182, 182) ,
                  fontSize: 24 ,
                  fontWeight: FontWeight.bold , 
                  
                  ) ,
                 textAlign: TextAlign.center,
                ),
               
              
              const SizedBox(height: 30),

              ...currentQuestion.getShuffledanswers().map((answer) {
                return Answerbutton(answerText: answer, onTap: answerQuestion);
              }),
            ],
          ),
        ),
      ),
    );
  }
}
