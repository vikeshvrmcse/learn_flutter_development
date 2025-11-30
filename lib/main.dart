import 'package:flutter/material.dart';
import 'package:pattern_program/utilities/main_page.dart';

void main(){
  runApp(StartingPoint());
}
class StartingPoint extends StatelessWidget {
  const StartingPoint({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainPage(),
    );
  }
}
