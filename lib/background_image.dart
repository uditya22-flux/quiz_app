import 'package:flutter/material.dart';

class BackgroundImage extends StatelessWidget {
  const BackgroundImage({super.key});

  @override
  Widget build(context) {
    return Center(
      child : Column(
      children:[
        
        Image.asset
        ('assets/images/quiz-logo.png',
        
            color: const Color.fromARGB(145, 252, 252, 252),),
    
      
      ]
      )
      
    );
  } 
}
