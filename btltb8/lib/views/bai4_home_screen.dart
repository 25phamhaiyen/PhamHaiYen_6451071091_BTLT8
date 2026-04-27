import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../controllers/expense_controller_bai4.dart';
import '../models/expense_bai4.dart';

class HomeScreenBai4 extends StatefulWidget {
  @override
  _HomeScreenBai4State createState() => _HomeScreenBai4State();
}

class _HomeScreenBai4State extends State<HomeScreenBai4> {
  final ctrl = ExpenseController();
  List<Expense> expenses = [];
  List<Map<String, dynamic>> categories = [];
  List<Map<String, dynamic>> totals = [];

  final amountCtrl = TextEditingController();
  final noteCtrl = TextEditingController();
  int? selectedCatId;

  final fmt = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');

  load() async {
    expenses = await ctrl.getAll();
    categories = await ctrl.getCategories();
    totals = await ctrl.getTotalByCategory();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  addCategory() async {
    final textCtrl = TextEditingController();
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Thêm danh mục"),
        content: TextField(controller: textCtrl, decoration: InputDecoration(hintText: "Tên danh mục")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Hủy")),
          TextButton(
            onPressed: () async {
              if (textCtrl.text.isNotEmpty) {
                await ctrl.insertCategory(textCtrl.text);
                load();
                Navigator.pop(context);
              }
            },
            child: Text("Thêm"),
          ),
        ],
      ),
    );
  }

  addExpense() async {
    if (amountCtrl.text.isEmpty || selectedCatId == null) return;
    await ctrl.insertExpense(Expense(
      amount: double.parse(amountCtrl.text),
      note: noteCtrl.text,
      categoryId: selectedCatId!,
    ));
    amountCtrl.clear();
    noteCtrl.clear();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Quản lý chi tiêu"),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: Icon(Icons.category), onPressed: addCategory),
        ],
      ),
      body: Column(
        children: [
          // Input section
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.deepOrange.withOpacity(0.05),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: amountCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(labelText: "Số tiền", prefixIcon: Icon(Icons.money)),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: DropdownButton<int>(
                        isExpanded: true,
                        hint: Text("Danh mục"),
                        value: selectedCatId,
                        items: categories.map<DropdownMenuItem<int>>((e) {
                          return DropdownMenuItem<int>(value: e['id'] as int, child: Text(e['name'] as String));
                        }).toList(),
                        onChanged: (v) => setState(() => selectedCatId = v),
                      ),
                    ),
                  ],
                ),
                TextField(
                  controller: noteCtrl,
                  decoration: InputDecoration(labelText: "Ghi chú", prefixIcon: Icon(Icons.note)),
                ),
                SizedBox(height: 12),
                ElevatedButton(
                  onPressed: addExpense,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 45),
                  ),
                  child: Text("Thêm chi tiêu"),
                ),
              ],
            ),
          ),
          
          // Totals section
          if (totals.isNotEmpty)
            Container(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: totals.length,
                itemBuilder: (context, index) {
                  final t = totals[index];
                  return Container(
                    margin: EdgeInsets.only(right: 8),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        "${t['name']}: ${fmt.format(t['total'])}",
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.deepOrange),
                      ),
                    ),
                  );
                },
              ),
            ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                final ex = expenses[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(fmt.format(ex.amount), style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                    subtitle: Text("${ex.categoryName} - ${ex.note}"),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.grey),
                      onPressed: () async {
                        await ctrl.delete(ex.id!);
                        load();
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
