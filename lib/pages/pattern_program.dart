import 'package:flutter/material.dart';
import 'package:pattern_program/all_patterns/filled_circle_pattern_page.dart';
import 'package:pattern_program/pages/learn_sqflite.dart';
import 'package:pattern_program/pages/video_upload_screen.dart';
import '../all_patterns/circles_shape.dart';
import '../all_patterns/right_triangle.dart';
class PatternProgram extends StatelessWidget {
  final String programName;
  const PatternProgram({super.key, required this.programName});

  @override
  Widget build(BuildContext context) {
    return Center(child: returnWidget(programName),);
  }

  Widget returnWidget(String widgetName){
    switch (widgetName) {
      case "Circle shape":
        return CirclePatternPage();
      case "Filled Circle":
        return FilledCirclePatternPage();
      case "Right-Angled Triangle":
        return TrianglePatternPage();
      case "Database":
        return LearnSqflite();
      case "Video Upload Screen":
        return VideoUploadScreen();
      default:
        return Scaffold(
          appBar: AppBar(
            title: Text('Koi baat nahi bro.'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Text("Andha hai kya laude",
            textAlign: TextAlign.center,
            style: TextStyle(
              decoration: TextDecoration.none,
              fontWeight: FontWeight.bold,
              fontSize: 32,
            ),),
          ),
        );
    }
  }
}
