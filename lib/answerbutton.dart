import 'package:flutter/material.dart' ;


class Answerbutton extends StatelessWidget{

  Answerbutton({required this.answerText , required this.onTap ,super.key});

  final String answerText ;
  final void Function() onTap ;

  @override
  Widget build(BuildContext context) {
    

        
           return  ElevatedButton(
            onPressed: onTap ,
            
            style: ElevatedButton.styleFrom(
           
 backgroundColor: const Color.fromARGB(255, 118, 107, 132),
 foregroundColor: Colors.white ,
 shape:RoundedRectangleBorder(borderRadius:BorderRadiusGeometry.circular(40)) ,
padding : EdgeInsets.symmetric(
  vertical: 10, 
  horizontal: 40
) ,
            ),

            
             child:  Text(
              answerText,
              textAlign: TextAlign.center,),

             
             
             );


  }

}