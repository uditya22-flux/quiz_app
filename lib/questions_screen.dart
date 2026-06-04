import 'package:flutter/material.dart';
import 'package:quiz_app/styled_text.dart';

class QuestionsScreen  extends StatefulWidget{

const QuestionsScreen({super.key});

@override
  State<QuestionsScreen> createState() {
   return _QuestionsScreenState() ;
  }
}

class _QuestionsScreenState extends State<QuestionsScreen>{

@override
  Widget build( context) {
   return const StyledText('QuestionsScreen');
  }

}