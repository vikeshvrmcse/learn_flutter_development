import 'package:flutter/material.dart';
import 'package:pattern_program/basic_requirement/colors_file.dart';
import 'package:pattern_program/pages/pattern_program.dart';

class PatternDetailPage extends StatelessWidget {
  final String patternName;

  const PatternDetailPage({super.key, required this.patternName});

  // Define the map properly
  static final Map<String, List<dynamic>> map = {
    "Triangle": ['Right-Angled Triangle', 'Left-Angled Triangle',
      'Inverted Triangle', "Floyd's Triangle", "Pascal’s Triangle","Hollow Right Triangle",],
    "Pyramid": ["Alphabet Pyramid", "Hollow Pyramid","Diamond Pattern","Number Pyramid"],
    "Square": ["Hollow Square", "Filled Square","Alphabet Square"],
    "Circle":['Circle shape','Filled Circle'],
    "Diamond": ["Diamond Pattern","Hollow Diamond"],
    "Butterfly":["Butterfly Pattern"],
    "Hourglass":["Hourglass Pattern"],
    "Zig-Zag":["Zig-Zag Pattern"],
    "Heart Shape":["Heart Shape Pattern"],
    "Wave":["Wave Pattern"],
    "Spiral Matrix":["Spiral Matrix"],
    "X":["X Pattern"],
    "Cross":["Cross Pattern"],
    "Mydb":["Database"],
    "Video-Upload-Screen":['Video Upload Screen']
  };

  @override
  Widget build(BuildContext context) {
    final List<dynamic>? items = map[patternName]; // Fetch the list

    return Scaffold(
      appBar: AppBar(title: Text(patternName)), // Show pattern name in AppBar
      body: items == null
          ? const Center(child: Text("No data available"))
          : ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: Card(
                elevation: 12,
                shadowColor: Colors.orange,
                color: ColorsFile.deepGreen,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                  title: Text(items[index].toString(),
                  style: TextStyle(color: ColorsFile.white),
                  ),
                    leading: Icon(Icons.open_with_rounded,color: Colors.orange,),
                    onTap: (){
                        Navigator.push(context, MaterialPageRoute(
                            builder: (context)=>PatternProgram(programName:items[index])));
                    },
                    // Convert to String
                            ),
                ),
              ),
            );
        },
      ),
    );
  }
}
