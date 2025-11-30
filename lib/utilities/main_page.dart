import 'package:flutter/material.dart';
import '../pages/all_patterns_card.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Center(child: const Text('Welcome in PtnPro')),
      ),
      body: Stack(
        children: [
          // Your main content goes here
          Positioned(
            top: MediaQuery.of(context).size.height / 2 - 55, // Center vertically
            left: MediaQuery.of(context).size.width / 2 - 55, // Center horizontally
            child:TextButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(MaterialState.hovered)) {
                    return Colors.deepOrange; // Hover color
                  }
                  return Colors.orange; // Default color
                }),
                foregroundColor: MaterialStateProperty.all(Colors.white), // Text color
                overlayColor: MaterialStateProperty.all(Colors.orangeAccent.withOpacity(0.2)), // Ripple effect color
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10), // Button corners
                  ),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AllPatternsCard()),
                );
              },
              child: const Padding(
                padding: EdgeInsets.all(18.0),
                child: Text("Click PtnPro"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
