import 'package:hive_flutter/adapters.dart';

part 'note_model.g.dart';  // This should match YOUR file name

@HiveType(typeId: 0)
class NoteModel extends HiveObject {
  @HiveField(0)
  String noteHeading;

  @HiveField(1)
  String noteBody;

  NoteModel({required this.noteHeading, required this.noteBody});
}
