import 'package:flutter/material.dart';

class TrianglePatternPage extends StatefulWidget {
  const TrianglePatternPage({super.key});

  @override
  State<TrianglePatternPage> createState() => _TrianglePatternPageState();
}

class _TrianglePatternPageState extends State<TrianglePatternPage> {
  List<String> triangleRows = []; // Stores the pattern rows

  void _addStar() {
    setState(() {
      triangleRows.add('*' * (triangleRows.length + 1)); // Add next row with more stars
    });
  }

  void _resetTriangle() {
    setState(() {
      triangleRows.clear(); // Clears the pattern
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Click to Generate Triangle")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: triangleRows.length,
              itemBuilder: (context, index) {
                return Center(
                  child: Text(
                    triangleRows[index], // Show the stars
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _addStar,
                child: const Text("Add Star"),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: _resetTriangle,
                child: const Text("Reset"),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
