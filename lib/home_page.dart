import 'package:flutter/material.dart';
import 'package:quiz_app/background_image.dart';
import 'package:quiz_app/styled_text.dart';

class HomePage extends StatelessWidget {
  const HomePage(this.startQuiz,{required this.colors,  super.key});

  final List<Color> colors;
final void Function() startQuiz ;
  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: AlignmentGeometry.topRight,
          end: AlignmentGeometry.bottomLeft,
        ),
      ),

      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            BackgroundImage(),

            SizedBox(height: 40),

            StyledText('Learn Flutter'),

            SizedBox(height: 40),
            OutlinedButton.icon(
              
              
              onPressed:startQuiz , 
             
            icon:Icon(
              Icons.arrow_right_alt_outlined ,
            ) ,
             label: StyledText('Start Quiz'),
      ),
          ],
        ),
      ),
    );
  }
}
