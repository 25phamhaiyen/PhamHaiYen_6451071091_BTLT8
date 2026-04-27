import '../models/note_bai2.dart';
import '../utils/db_helper_bai2.dart';

class NoteController {
  final dbHelper = DBHelper();

  Future<int> insert(Note n) async {
    final db = await dbHelper.db;
    return await db.insert('notes', n.toMap());
  }

  Future<List<Note>> getAll() async {
    final db = await dbHelper.db;

    final data = await db.rawQuery('''
      SELECT notes.*, categories.name
      FROM notes
      LEFT JOIN categories
      ON notes.categoryId = categories.id
    ''');

    return data.map((e) => Note.fromMap(e)).toList();
  }

  Future<List<Note>> filterByCategory(int id) async {
    final db = await dbHelper.db;

    final data = await db.rawQuery(
      '''
      SELECT notes.*, categories.name
      FROM notes
      LEFT JOIN categories
      ON notes.categoryId = categories.id
      WHERE categoryId = ?
    ''',
      [id],
    );

    return data.map((e) => Note.fromMap(e)).toList();
  }

  Future<int> update(Note n) async {
    final db = await dbHelper.db;
    return await db.update(
      'notes',
      n.toMap(),
      where: 'id = ?',
      whereArgs: [n.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await dbHelper.db;
    return await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}
