import 'package:flutter/material.dart';
import '../controllers/category_controller_bai2.dart';
import '../controllers/note_controller_bai2.dart';
import '../models/category_bai2.dart';
import '../models/note_bai2.dart';

class NoteForm extends StatefulWidget {
  @override
  _NoteFormState createState() => _NoteFormState();
}

class _NoteFormState extends State<NoteForm> {
  final noteCtrl = NoteController();
  final catCtrl = CategoryController();

  List<Category> categories = [];
  int? selectedId;

  final titleCtrl = TextEditingController();
  final contentCtrl = TextEditingController();

  load() async {
    categories = await catCtrl.getAll();
    if (categories.isNotEmpty) selectedId = categories[0].id;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  save() async {
    if (titleCtrl.text.trim().isEmpty || contentCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Vui lòng nhập đầy đủ tiêu đề và nội dung")),
      );
      return;
    }

    if (selectedId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Vui lòng tạo danh mục trước khi thêm ghi chú")),
      );
      return;
    }

    await noteCtrl.insert(
      Note(
        title: titleCtrl.text.trim(),
        content: contentCtrl.text.trim(),
        categoryId: selectedId!,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Thêm ghi chú"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(
                labelText: "Tiêu đề",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.title),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: contentCtrl,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: "Nội dung",
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(bottom: 80.0),
                  child: Icon(Icons.content_paste),
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Chọn danh mục",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey),
                color: Colors.grey[50],
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  isExpanded: true,
                  value: selectedId,
                  hint: Text("Chọn danh mục"),
                  items: categories.map<DropdownMenuItem<int>>((e) {
                    return DropdownMenuItem<int>(value: e.id!, child: Text(e.name));
                  }).toList(),
                  onChanged: (v) => setState(() => selectedId = v),
                ),
              ),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: save,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              child: Text(
                "Lưu ghi chú",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
