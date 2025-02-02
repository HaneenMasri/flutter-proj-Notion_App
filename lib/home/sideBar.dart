import 'package:flutter/material.dart';
import 'notePage.dart';
class sideBar extends StatelessWidget {
  final List<Map<String, String>> notes;
  final BuildContext context;
  
  const sideBar({
    super.key,
    required this.notes,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            right: BorderSide(color: Colors.black),
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            ListTile(
              leading: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  color: Colors.grey,
                ),
                child: const Text(
                  "K",
                  style: TextStyle(fontSize: 19),
                ),
              ),
              title: const Text(
                'Kareem Osrof',
                style: TextStyle(fontSize: 19),
              ),
              onTap: () => Navigator.pushNamed(context, '/account'),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Home'),
              onTap: () => Navigator.pushNamed(context, '/home'),
            ),
            ListTile(
              leading: const Icon(Icons.category_outlined),
              title: const Text('Categories'),
              onTap: () => Navigator.pushNamed(context, '/templates'),
            ),
            const Divider(
              thickness: 1,
              color: Colors.grey,
              indent: 20,
              endIndent: 20,
            ),
            Column(
              children: notes.map((note) {
                int index = notes.indexOf(note);
                return ListTile(
                  leading: const Icon(Icons.file_open_outlined),
                  title: Text(
                    note['title'] ?? 'No Title',
                    style: const TextStyle(fontSize: 17),
                  ),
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
                );
              }).toList(),
            ),
            const Divider(
              thickness: 1,
              color: Colors.grey,
              indent: 20,
              endIndent: 20,
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Settings'),
              onTap: () => Navigator.pushNamed(context, '/settings'),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: const Text('Trash'),
              onTap: () => Navigator.pushNamed(context, '/settings'),
            ),
          ],
        ),
      ),
    );
  }
}