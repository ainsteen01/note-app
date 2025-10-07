
import 'package:hive_flutter/adapters.dart';
import 'package:track_it/model/note_model.dart';

class HiveService {
  Box<NoteModel>? _noteBox;

  // Getter with null check
  Box<NoteModel> get noteBox {
    if (_noteBox == null) {
      throw Exception('HiveService not initialized. Call initHive() first.');
    }
    return _noteBox!;
  }

  bool get isInitialized => _noteBox != null;

  Future<void> initHive() async {
    await Hive.initFlutter();
    Hive.registerAdapter(NoteModelAdapter());
    _noteBox = await Hive.openBox<NoteModel>("notes");
  }

  Future<void> addNote(String heading, String body) async {
    final noteValues = NoteModel(noteHeading: heading, noteBody: body);
    await noteBox.add(noteValues);
  }

  List<NoteModel> getNotes() {
    return noteBox.values.toList();
  }

  Future<void> updateNotes(int index, String newHeading, String newBody) async {
    final updateNote = NoteModel(noteHeading: newHeading, noteBody: newBody);
    await noteBox.putAt(index, updateNote);
  }

  Future<void> deleteNote(int index) async {
    await noteBox.deleteAt(index);
  }

  Future<void> closeBox() async {
    await _noteBox?.close(); // Use safe call operator
  }
}