import '../models/note_bai1.dart';
import '../utils/db_helper_bai1.dart';

class NoteController {
  final dbHelper = DBHelper();

  Future<int> insert(Note note) async {
    final db = await dbHelper.db;
    return await db.insert('notes', note.toMap());
  }

  Future<List<Note>> getAll() async {
    final db = await dbHelper.db;
    final data = await db.query('notes');
    return data.map((e) => Note.fromMap(e)).toList();
  }

  Future<int> update(Note note) async {
    final db = await dbHelper.db;
    return await db.update(
      'notes',
      note.toMap(),
      where: 'id=?',
      whereArgs: [note.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await dbHelper.db;
    return await db.delete('notes', where: 'id=?', whereArgs: [id]);
  }
}
