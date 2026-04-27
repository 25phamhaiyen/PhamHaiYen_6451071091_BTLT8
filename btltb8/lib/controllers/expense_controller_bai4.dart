import '../models/expense_bai4.dart';
import '../utils/db_helper_btlt.dart';

class ExpenseController {
  final dbHelper = DBHelper();

  // Categories
  Future<int> insertCategory(String name) async {
    final db = await dbHelper.db;
    return await db.insert('exp_categories', {'name': name});
  }

  Future<List<Map<String, dynamic>>> getCategories() async {
    final db = await dbHelper.db;
    return await db.query('exp_categories');
  }

  // Expenses
  Future<int> insertExpense(Expense e) async {
    final db = await dbHelper.db;
    return await db.insert('expenses', e.toMap());
  }

  Future<List<Expense>> getAll() async {
    final db = await dbHelper.db;
    final data = await db.rawQuery('''
      SELECT expenses.*, exp_categories.name
      FROM expenses
      LEFT JOIN exp_categories ON expenses.categoryId = exp_categories.id
    ''');
    return data.map((e) => Expense.fromMap(e)).toList();
  }

  Future<int> update(Expense e) async {
    final db = await dbHelper.db;
    return await db.update('expenses', e.toMap(), where: 'id = ?', whereArgs: [e.id]);
  }

  Future<int> delete(int id) async {
    final db = await dbHelper.db;
    return await db.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }

  // Aggregate: Total by category
  Future<List<Map<String, dynamic>>> getTotalByCategory() async {
    final db = await dbHelper.db;
    return await db.rawQuery('''
      SELECT exp_categories.name, SUM(expenses.amount) as total
      FROM expenses
      JOIN exp_categories ON expenses.categoryId = exp_categories.id
      GROUP BY exp_categories.id
    ''');
  }
}
