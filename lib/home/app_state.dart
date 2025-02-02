import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppState extends ChangeNotifier {
  List<Map<String, String>> _notes = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Getter for notes
  List<Map<String, String>> get notes => _notes;

  // Fetch notes from Firestore
Future<void> fetchNotes() async {
  try {
    final snapshot = await _firestore.collection('notes').get();
    _notes = snapshot.docs.map((doc) {
      // Convert Map<String, dynamic> to Map<String, String>
      final data = doc.data();
      return {
        'id': doc.id, // Include the document ID if needed
        'title': data['title']?.toString() ?? 'No Title', // Convert to String
        'description': data['description']?.toString() ?? 'No Description', // Convert to String
      };
    }).toList();
    notifyListeners(); // Notify listeners to update the UI
  } catch (e) {
    print("Error fetching notes: $e");
  }
}

  // Add a note to Firestore
  Future<void> addNote(Map<String, String> note) async {
    try {
      await _firestore.collection('notes').add(note);
      _notes.add(note);
      notifyListeners(); // Notify listeners to update the UI
    } catch (e) {
      print("Error adding note: $e");
    }
  }

  // Edit a note in Firestore
  Future<void> editNote(int index, Map<String, String> newNote) async {
    try {
      final docId = _notes[index]['id']; // Assume each note has a unique ID
      await _firestore.collection('notes').doc(docId).update(newNote);
      _notes[index] = newNote;
      notifyListeners(); // Notify listeners to update the UI
    } catch (e) {
      print("Error editing note: $e");
    }
  }

  // Delete a note from Firestore
  Future<void> deleteNote(int index) async {
    try {
      final docId = _notes[index]['id'];
      await _firestore.collection('notes').doc(docId).delete();
      _notes.removeAt(index);
      notifyListeners(); // Notify listeners to update the UI
    } catch (e) {
      print("Error deleting note: $e");
    }
  }
}