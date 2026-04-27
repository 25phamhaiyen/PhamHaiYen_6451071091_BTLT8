import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/task_bai3.dart';
import '../utils/db_helper_btlt.dart';

class TaskController {
  final dbHelper = DBHelper();

  Future<int> insert(Task t) async {
    final db = await dbHelper.db;
    return await db.insert('tasks', t.toMap());
  }

  Future<List<Task>> getAll() async {
    final db = await dbHelper.db;
    final data = await db.query('tasks');
    return data.map((e) => Task.fromMap(e)).toList();
  }

  Future<int> update(Task t) async {
    final db = await dbHelper.db;
    return await db.update('tasks', t.toMap(), where: 'id = ?', whereArgs: [t.id]);
  }

  Future<int> delete(int id) async {
    final db = await dbHelper.db;
    return await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  // Export to JSON
  Future<String> exportToJSON() async {
    final tasks = await getAll();
    final jsonList = tasks.map((t) => t.toMap()).toList();
    final jsonString = jsonEncode(jsonList);

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/tasks_backup.json');
    await file.writeAsString(jsonString);
    return file.path;
  }

  // Import from JSON
  Future<void> importFromJSON() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/tasks_backup.json');
    if (await file.exists()) {
      final jsonString = await file.readAsString();
      final List<dynamic> jsonList = jsonDecode(jsonString);
      
      final db = await dbHelper.db;
      final batch = db.batch();
      // Optional: clear existing tasks
      // batch.delete('tasks');
      
      for (var item in jsonList) {
        batch.insert('tasks', {
          'title': item['title'],
          'isDone': item['isDone'],
        });
      }
      await batch.commit();
    }
  }
}
