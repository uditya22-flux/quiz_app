import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart' ;
import 'package:quiz_app/questiona_summary.dart';

class Result_Screen extends StatelessWidget {

  const  Result_Screen({super.key , required this.chosenAnswers }) ;


  final List<String>chosenAnswers ;

  List<Map<String , Object>> getSummaryData()
  {
  final List<Map<String , Object>>Summary=[] ;

  for(var i = 0 ; i<chosenAnswers.length ; i++)
  {
   Summary.add({
     'question_index' : i ,
     'question' : questions[i].text ,
     'correct_answer' : questions[i].answers[0],
     'user_answer': chosenAnswers[i] ,





   } ,
   );


  }


    return Summary  ;


  }

@override
Widget build(BuildContext context){
final summarydata = getSummaryData() ;
    final numTotalQuestions = questions.length ;
    final numCorrectQuestions = summarydata.where( (data) {

      return  data ['user_answer'] == data['correct_answer'] ;

    }).length ;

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

Text('You answered $numCorrectQuestions out of $numTotalQuestions questions correctly ') ,

SizedBox(height : 30 ) , 
 
 QuestionsSummary(summarydata) ,

 SizedBox(height : 30 ),

 TextButton(onPressed: (){} ,
  child: Text('Restart Quiz'))















             
            ],
          ),
        ),
      ),
    );
  }
}
















 


