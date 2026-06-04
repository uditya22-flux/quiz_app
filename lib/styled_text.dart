
import 'package:flutter/material.dart';

class StyledText extends StatelessWidget{

const StyledText(this.text,{super.key});

final String text ;

@override
  Widget build(BuildContext context) {
    
    return Text(
      text , 
      style:TextStyle(
        color: const Color.fromARGB(255, 232, 227, 227) ,
        fontSize:  25 ,
        fontWeight: FontWeight.bold,

        ),
      );
    
    
  }



}