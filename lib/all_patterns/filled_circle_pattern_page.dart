import 'package:flutter/material.dart';
import 'dart:math';

class FilledCirclePatternPage extends StatefulWidget {
  const FilledCirclePatternPage({super.key});

  @override
  State<FilledCirclePatternPage> createState() => _FilledCirclePatternPageState();
}

class _FilledCirclePatternPageState extends State<FilledCirclePatternPage> {
  int starCount = 0; // Number of stars inside the circle

  void _addStar2() {
    setState(() {
      if (starCount < 50) starCount += 5; // Increase 5 stars per click
    });
  }

  void _resetCircle2() {
    setState(() {
      starCount = 0; // Reset all stars
    });
  }

  @override
  Widget build(BuildContext context) {
    double radius = 80; // Radius of the circle
    Random random = Random();

    return Scaffold(
      appBar: AppBar(title: const Text("Filled Star Circle")),
      body: Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: Stack(
            children: List.generate(starCount, (index) {
              double r = radius * sqrt(random.nextDouble()); // Random radius within the circle
              double theta = random.nextDouble() * 2 * pi; // Random angle

              return Positioned(
                left: 100 + r * cos(theta) - 10, // X position
                top: 100 + r * sin(theta) - 10, // Y position
                child: const Text(
                  "*",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
            heroTag: "unique_tag_2",
            onPressed: _addStar2,
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 20),
          FloatingActionButton(
            onPressed: _resetCircle2,
            child: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
