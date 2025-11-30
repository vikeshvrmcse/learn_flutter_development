import 'package:flutter/material.dart';
import 'package:pattern_program/basic_requirement/colors_file.dart';

import '../utilities/dynamic_page_routing.dart';

class AllPatternsCard extends StatefulWidget {
  const AllPatternsCard({super.key});

  @override
  State<AllPatternsCard> createState() => _AllPatternsCardState();
}

class _AllPatternsCardState extends State<AllPatternsCard> {
  int hoveredIndex = -1; // Track which card is hovered

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("All patterns",
        ),
        backgroundColor: Colors.orange,
      ),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemCount: NameListFile.patternName.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: MouseRegion(
              onEnter: (_) {
                setState(() {
                  hoveredIndex = index;
                });
              },
              onExit: (_) {
                setState(() {
                  hoveredIndex = -1;
                });
              },
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PatternDetailPage(
                          patternName: NameListFile.patternName[index],
                        ),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Card(
                    elevation: 14,
                    shadowColor: Colors.orange,
                    color: hoveredIndex == index
                        ? ColorsFile.lightGreen // Hover color
                        : ColorsFile.deepGreen, // Default color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          textAlign: TextAlign.center,
                          NameListFile.patternName[index],
                          style: TextStyle(color: ColorsFile.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
