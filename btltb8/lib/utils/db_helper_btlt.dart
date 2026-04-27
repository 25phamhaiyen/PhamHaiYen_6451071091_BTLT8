import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  initDB() async {
    String path = join(await getDatabasesPath(), 'btlt.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Bài 3: To-do list
        await db.execute('''
          CREATE TABLE tasks(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            isDone INTEGER
          )
        ''');

        // Bài 4: Quản lý chi tiêu
        await db.execute('''
          CREATE TABLE exp_categories(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE expenses(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            amount REAL,
            note TEXT,
            categoryId INTEGER,
            FOREIGN KEY(categoryId) REFERENCES exp_categories(id)
          )
        ''');

        // Bài 5: Từ điển
        await db.execute('''
          CREATE TABLE dictionary(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            word TEXT,
            meaning TEXT
          )
        ''');

        // Bài 6: Lưu ảnh
        await db.execute('''
          CREATE TABLE images(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            path TEXT
          )
        ''');

        // Bài 7: Sinh viên - Môn học
        await db.execute('''
          CREATE TABLE students(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE courses(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE enrollments(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            studentId INTEGER,
            courseId INTEGER,
            FOREIGN KEY(studentId) REFERENCES students(id),
            FOREIGN KEY(courseId) REFERENCES courses(id)
          )
        ''');
      },
    );
  }
}
