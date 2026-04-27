
import 'package:sqflite/sqflite.dart';
import '../models/dictionary_bai5.dart';
import '../utils/db_helper_btlt.dart';

class DictionaryController {
  final dbHelper = DBHelper();

  Future<void> initDictionary() async {
    final db = await dbHelper.db;
    final count = Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM dictionary'));
    
    if (count == 0) {
      // Load from JSON asset (Assume we have it)
      // For demo, we'll create a dummy list if asset not found or just use some hardcoded ones
      // In real case: String data = await rootBundle.loadString('assets/dictionary.json');
      
      final List<Map<String, String>> dummyData = [
        {'word': 'Hello', 'meaning': 'Xin chào'},
        {'word': 'World', 'meaning': 'Thế giới'},
        {'word': 'Flutter', 'meaning': 'Nền tảng phát triển ứng dụng di động'},
        {'word': 'Database', 'meaning': 'Cơ sở dữ liệu'},
      ];

      final batch = db.batch();
      for (var item in dummyData) {
        batch.insert('dictionary', item);
      }
      await batch.commit();
    }
  }

  Future<List<DictionaryEntry>> search(String query) async {
    final db = await dbHelper.db;
    final data = await db.query(
      'dictionary',
      where: 'word LIKE ?',
      whereArgs: ['%$query%'],
    );
    return data.map((e) => DictionaryEntry.fromMap(e)).toList();
  }
}
