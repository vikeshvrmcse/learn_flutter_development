import 'package:flutter/material.dart';
import 'dart:math';

class CirclePatternPage extends StatefulWidget {
  const CirclePatternPage({super.key});

  @override
  State<CirclePatternPage> createState() => _CirclePatternPageState();
}

class _CirclePatternPageState extends State<CirclePatternPage> {
  int starCount = 0; // Number of stars to display

  void _addStar() {
    setState(() {
      starCount++; // Add one more star on each click
    });
  }

  void _resetCircle() {
    setState(() {
      starCount = 0; // Reset to zero
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Click to Generate Star Circle")),
      body: Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: Stack(
            children: List.generate(starCount, (index) {
              double angle = (2 * pi * index) / max(starCount, 1);
              double radius = 80; // Adjust the size of the circle

              return Positioned(
                left: 100 + radius * cos(angle) - 10, // Centering stars
                top: 100 + radius * sin(angle) - 10, // Centering stars
                child: const Text(
                  "*",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              );
            }),
          ),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(
            onPressed: _addStar,
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 20),
          FloatingActionButton(
            onPressed: _resetCircle,
            child: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
