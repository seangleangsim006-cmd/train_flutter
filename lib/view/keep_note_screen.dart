import 'package:flutter/material.dart';
import 'package:sql/db/db_helper.dart';
import 'package:sql/view/add_note.dart';
import 'package:sql/view/update_note_screen.dart';

class KeepNoteScreen extends StatefulWidget {
  const KeepNoteScreen({super.key});

  @override
  State<KeepNoteScreen> createState() => _KeepNoteScreenState();
}

class _KeepNoteScreenState extends State<KeepNoteScreen> {
  DbHelper db = DbHelper();
  List<Map<String, dynamic>> noteList = [];
  void reloadData() async {
    final data = await db.getData();

    setState(() {
      noteList = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    reloadData();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Icon(Icons.note_alt),
        title: Text("Keep Note", style: TextStyle(fontWeight: FontWeight.w500)),
        backgroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: noteList.length,
        itemBuilder: (context, index) {
          final note = noteList[index];
          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${note['title']}",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("${note['category']}"),
                      ],
                    ),
                    Row(children: [Text("${note['description']}")]),
                    Row(
                      children: [
                        Text("${DateTime.now()}"),
                        Spacer(),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UpdateNoteScreen(
                                  id: note['id'],
                                  title: note['title'],
                                  description: note['description'],
                                  cat: note['category'],
                                ),
                              ),
                            );
                          },
                          icon: Icon(Icons.edit, color: Colors.blue),
                        ),
                        IconButton(
                          onPressed: () {
                            db.deleteNote(noteList[index]['id']);
                          },
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddNoteScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
