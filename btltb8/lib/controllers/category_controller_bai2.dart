import '../models/category_bai2.dart';
import '../utils/db_helper_bai2.dart';

class CategoryController {
  final dbHelper = DBHelper();

  Future<int> insert(Category c) async {
    final db = await dbHelper.db;
    return await db.insert('categories', c.toMap());
  }

  Future<List<Category>> getAll() async {
    final db = await dbHelper.db;
    final data = await db.query('categories');
    return data.map((e) => Category.fromMap(e)).toList();
  }
}
