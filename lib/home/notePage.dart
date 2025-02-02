import 'package:flutter/material.dart';
import 'sideBar.dart';

class NoteDetailScreen extends StatefulWidget {
  final String title;
  final int noteIndex;
  final List<Map<String, String>> notes;
  final Map<String, String> noteData;

  const NoteDetailScreen({
    super.key,
    required this.title,
    required this.noteIndex,
    required this.notes,
    required this.noteData,
  });

  @override
  _NoteDetailScreenState createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetailScreen> {
  late TextEditingController titleController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.title);
  }

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  void _saveNote() {
    setState(() {
      widget.notes[widget.noteIndex] = {
        'title': titleController.text,
      };
    });
    Navigator.pop(context);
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
            preferredSize: const Size.fromHeight(0),
            child: Container(
              color: Colors.black,
              height: 0.6,
            ),
          ),
        ),
        body: Row(
          children: [
            sideBar(notes: widget.notes, context: context),
          ],
        ),
      ),
    );
  }
}