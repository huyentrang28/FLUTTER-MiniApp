import 'package:flutter/foundation.dart';
import '../models/note.dart';

class NotesProvider extends ChangeNotifier {
  final List<Note> _notes = [];

  List<Note> get notes => List.unmodifiable(_notes);

  int get notesCount => _notes.length;

  // Get a note by ID
  Note? getNoteById(String id) {
    try {
      return _notes.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  // Add a new note
  void addNote(String title, String content) {
    if (title.trim().isEmpty) {
      throw Exception('Title cannot be empty');
    }

    final now = DateTime.now();
    final newNote = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      content: content.trim(),
      createdAt: now,
      updatedAt: now,
    );

    _notes.insert(0, newNote); // Add to the beginning of the list
    notifyListeners();
  }

  // Update an existing note
  void updateNote(String id, String title, String content) {
    if (title.trim().isEmpty) {
      throw Exception('Title cannot be empty');
    }

    final noteIndex = _notes.indexWhere((note) => note.id == id);
    if (noteIndex == -1) {
      throw Exception('Note not found');
    }

    final updatedNote = _notes[noteIndex].copyWith(
      title: title.trim(),
      content: content.trim(),
      updatedAt: DateTime.now(),
    );

    _notes[noteIndex] = updatedNote;
    notifyListeners();
  }

  // Delete a note
  void deleteNote(String id) {
    final noteIndex = _notes.indexWhere((note) => note.id == id);
    if (noteIndex == -1) {
      throw Exception('Note not found');
    }

    _notes.removeAt(noteIndex);
    notifyListeners();
  }

  // Search notes by title or content
  List<Note> searchNotes(String query) {
    if (query.trim().isEmpty) {
      return notes;
    }

    final lowercaseQuery = query.toLowerCase();
    return _notes.where((note) {
      return note.title.toLowerCase().contains(lowercaseQuery) ||
          note.content.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  // Clear all notes
  void clearAllNotes() {
    _notes.clear();
    notifyListeners();
  }

  // Get notes sorted by creation date (newest first)
  List<Note> get notesSortedByDate {
    final sortedNotes = List<Note>.from(_notes);
    sortedNotes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sortedNotes;
  }

  // Get notes sorted by update date (most recently updated first)
  List<Note> get notesSortedByUpdate {
    final sortedNotes = List<Note>.from(_notes);
    sortedNotes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return sortedNotes;
  }
}
