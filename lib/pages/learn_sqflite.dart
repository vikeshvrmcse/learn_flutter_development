import 'package:flutter/material.dart';
import '../database_local/db_manager/data_manager.dart';

class LearnSqflite extends StatefulWidget {
  const LearnSqflite({super.key});

  @override
  State<LearnSqflite> createState() => _LearnSqfliteState();
}

class _LearnSqfliteState extends State<LearnSqflite> {
  List<Map<String, dynamic>> myData = [];
  DataMSanager? myDB;
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController descriptioncontroller = TextEditingController();
  int? sno;
  bool cond = false;

  @override
  void initState() {
    super.initState();
    myDB = DataMSanager.getInstance;
    getNotes();
  }

  void getNotes() async {
    myData = await myDB!.getAllNotes();
    setState(() {}); // Update UI after fetching notes
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Learn SQL Flutter")),
      body: myData.isNotEmpty
          ? ListView.builder(
        itemCount: myData.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Text(myData[index][DataMSanager.SNO_CLM].toString()),
            title: Text(myData[index][DataMSanager.TITLE_CLM]),
            subtitle: Text(myData[index][DataMSanager.DESCR_CLM]),
            trailing: SizedBox(
              width: 100, // Ensure proper spacing
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.green),
                    onPressed: () {
                      titlecontroller.text =
                      myData[index][DataMSanager.TITLE_CLM];
                      descriptioncontroller.text =
                      myData[index][DataMSanager.DESCR_CLM];
                      sno = myData[index][DataMSanager.SNO_CLM]; // Fix

                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return getBottomSheet(isUpdate: true);
                        },
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      bool deleted = await myDB!
                          .deleteNote(sno: myData[index][DataMSanager.SNO_CLM]);
                      if (deleted) {
                        getNotes();
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      )
          : const Center(child: Text("Notes not available")),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          titlecontroller.clear();
          descriptioncontroller.clear();
          sno = null; // Reset sno for new entry
          cond = false; // Reset cond state
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return getBottomSheet();
            },
          );
        },
      ),
    );
  }

  Widget getBottomSheet({bool isUpdate = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Prevents taking full height
        children: [
          Text(
            isUpdate ? "Update note in database" : "Add note in database",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: titlecontroller,
            decoration: InputDecoration(
              hintText: "Enter title",
              label: const Text("Title"),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11.0),
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: descriptioncontroller,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Enter description",
              label: const Text("Description"),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11.0),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    var mtitle = titlecontroller.text;
                    var mdescr = descriptioncontroller.text;

                    if (mtitle.isNotEmpty && mdescr.isNotEmpty) {
                      bool check = isUpdate
                          ? await myDB!.updateNote(title: mtitle, description: mdescr, sno: sno!)
                          : await myDB!.addNote(title: mtitle, description: mdescr);
                      cond = check;
                      if (check) {
                        setState(() {
                          cond = check;// Update cond to true before closing the modal
                        });

                        getNotes();
                        Future.delayed(Duration(milliseconds: 5000), () {
                          Navigator.pop(context); // Close modal after a delay
                        });
                      }
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11.0),
                    ),
                  ),
                  child: Text(isUpdate ? "Update note" : "Add note"),
                ),

              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () => Navigator.pop(context), // Dismiss the modal
                child: const Text("Close"),
              ),
              const SizedBox(width: 10),
              cond
                  ? const Icon(Icons.turned_in, color: Colors.green)
                  : const Icon(Icons.turned_in_not_sharp, color: Colors.red)
            ],
          ),
        ],
      ),
    );
  }
}
