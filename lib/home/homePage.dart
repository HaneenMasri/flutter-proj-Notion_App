import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';
import 'templatesPage.dart';
import 'notePage.dart';
import'sideBar.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  
  get noteIndex => null;

  @override
  _HomeScreenState createState() => _HomeScreenState();
}
  final List<Map<String, String>> notes = [];


class _HomeScreenState extends State<Home> {
  void _addNewNote() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final TextEditingController titleController = TextEditingController();
        return AlertDialog(
          title: const Text('New Note'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
TextButton(
  onPressed: () async {
    final appState = Provider.of<AppState>(context, listen: false);
    
    // 1. Add note to Firestore and wait for completion
    await appState.addNote({
      'title': titleController.text,
      'description': '', // Add other fields if needed
    });

    // 2. Get the updated notes list
    final updatedNotes = appState.notes;

    // 3. Navigate to detail screen with the LAST ADDED NOTE
    if (updatedNotes.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => NoteDetailScreen(
            title: updatedNotes.last['title'] ?? 'No Title',
            noteData: updatedNotes.last, noteIndex: widget.noteIndex, notes: [],
          ),
        ),
      );
    }

    // 4. Close the dialog
    Navigator.of(context).pop();
  },
  child: const Text('Add'),
),
          ],
        );
      },
    );
  }

  void _editNote(int index) {
    final titleController = TextEditingController(text: notes[index]['title']);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Note'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 10),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  notes[index] = {
                    'title': titleController.text,
                  };
                });
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
  void _deleteNote(int index) {
    final deletedNote = notes[index];
    setState(() => notes.removeAt(index));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Note deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => setState(() => notes.insert(index, deletedNote)),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Notion Clone',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(0),
              child: Container(
                color: Colors.black,
                height: 0.6
              ),
            ),
          ),
        body: Row(
          children: [
            sideBar(notes: notes, context: context),
            Expanded(
            child: TabBarView(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const SizedBox(width: 8),
                          Text(
                            'Notes',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: GridView.extent(
                          maxCrossAxisExtent: 200,
                          padding: const EdgeInsets.all(8),
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          children: notes.map((note) {
                            int index = notes.indexOf(note);
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => NoteDetailScreen(
                                      title: note['title'] ?? 'No Title',
                                      noteIndex: index,
                                      notes: notes, noteData: {},
                                    ),
                                  ),
                                );
                              },
                              child: Card(
                                elevation: 5,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        note['title']!,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                const Spacer(),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit),
                                        onPressed: () => _editNote(index),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete),
                                        onPressed: () => _deleteNote(index),
                                      ),
                                    ],
                                  ),
                                ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
                Templates(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewNote,
        child: const Icon(Icons.note_add),
      ),
    ),
  );
  }
}