import 'package:flutter/material.dart';
import '../controllers/note_controller_bai1.dart';
import '../models/note_bai1.dart';
import 'note_form_bai1.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = NoteController();
  List<Note> notes = [];

  loadData() async {
    notes = await controller.getAll();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  deleteNote(int id) async {
    await controller.delete(id);
    loadData();
  }

  Future<void> confirmDelete(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Xóa ghi chú'),
        content: Text('Bạn có chắc muốn xóa ghi chú này không?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text('Hủy')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: Text('Xóa')),
        ],
      ),
    );
    if (confirmed == true) {
      deleteNote(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ghi chú cơ bản - 6451071049')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: notes.isEmpty
            ? Center(
                child: Text(
                  'Chưa có ghi chú nào. Nhấn nút + để thêm ghi chú mới.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
              )
            : ListView.separated(
                itemCount: notes.length,
                separatorBuilder: (_, __) => SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final note = notes[index];
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      leading: CircleAvatar(
                        child: Text('${index + 1}'),
                      ),
                      title: Text(
                        note.title,
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          note.content,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => NoteForm(note: note)),
                        );
                        loadData();
                      },
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => confirmDelete(note.id!),
                        tooltip: 'Xóa ghi chú',
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => NoteForm()),
          );
          loadData();
        },
        child: Icon(Icons.add),
        tooltip: 'Thêm ghi chú mới',
      ),
    );
  }
}
