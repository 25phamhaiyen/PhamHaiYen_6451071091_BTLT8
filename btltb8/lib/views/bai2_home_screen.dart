import 'package:flutter/material.dart';
import '../controllers/category_controller_bai2.dart';
import '../controllers/note_controller_bai2.dart';
import '../models/category_bai2.dart';
import '../models/note_bai2.dart';
import 'note_form_bai2.dart';
import 'bai2_category_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final noteCtrl = NoteController();
  final catCtrl = CategoryController();

  List<Note> notes = [];
  List<Category> cats = [];
  int? filterId;

  load() async {
    cats = await catCtrl.getAll();

    if (filterId == null) {
      notes = await noteCtrl.getAll();
    } else {
      notes = await noteCtrl.filterByCategory(filterId!);
    }

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ghi chú theo danh mục"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.category),
            tooltip: "Quản lý danh mục",
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CategoryScreen()),
              );
              load();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.withOpacity(0.05),
              border: Border(bottom: BorderSide(color: Colors.indigo.withOpacity(0.1))),
            ),
            child: Row(
              children: [
                Icon(Icons.filter_list, color: Colors.indigo),
                SizedBox(width: 12),
                Text("Lọc theo:", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.indigo.withOpacity(0.3)),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int?>(
                        isExpanded: true,
                        hint: Text("Tất cả"),
                        value: filterId,
                        items: [
                          DropdownMenuItem<int?>(
                            value: null,
                            child: Text("Tất cả danh mục"),
                          ),
                          ...cats.map((e) {
                            return DropdownMenuItem<int?>(value: e.id, child: Text(e.name));
                          }),
                        ],
                        onChanged: (v) {
                          filterId = v;
                          load();
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: notes.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.note_alt_outlined, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text("Chưa có ghi chú nào", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(12),
                    itemCount: notes.length,
                    itemBuilder: (_, i) {
                      final note = notes[i];
                      return Card(
                        elevation: 2,
                        margin: EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          title: Text(
                            note.title,
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 4),
                              Text(note.content, maxLines: 2, overflow: TextOverflow.ellipsis),
                              SizedBox(height: 8),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.indigo.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  note.categoryName ?? "Không có danh mục",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.indigo,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.delete_outline, color: Colors.redAccent),
                            onPressed: () async {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text("Xác nhận"),
                                  content: Text("Bạn có chắc muốn xóa ghi chú này?"),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, false),
                                      child: Text("Hủy"),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, true),
                                      child: Text("Xóa", style: TextStyle(color: Colors.red)),
                                    ),
                                  ],
                                ),
                              );
                              if (confirm == true) {
                                await noteCtrl.delete(note.id!);
                                load();
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => NoteForm()),
          );
          load();
        },
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
      ),
    );
  }
}
