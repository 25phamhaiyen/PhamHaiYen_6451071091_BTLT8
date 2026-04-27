import 'package:flutter/material.dart';
import '../controllers/task_controller_bai3.dart';
import '../models/task_bai3.dart';

class HomeScreenBai3 extends StatefulWidget {
  @override
  _HomeScreenBai3State createState() => _HomeScreenBai3State();
}

class _HomeScreenBai3State extends State<HomeScreenBai3> {
  final ctrl = TaskController();
  final textCtrl = TextEditingController();
  List<Task> tasks = [];

  load() async {
    tasks = await ctrl.getAll();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  add() async {
    if (textCtrl.text.isEmpty) return;
    await ctrl.insert(Task(title: textCtrl.text));
    textCtrl.clear();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("To-do List & JSON"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textCtrl,
                    decoration: InputDecoration(
                      hintText: "Nhập công việc...",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                ElevatedButton(
                  onPressed: add,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                  ),
                  child: Text("Thêm"),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.download),
                    label: Text("Export JSON"),
                    onPressed: () async {
                      final path = await ctrl.exportToJSON();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Đã lưu tại: $path")),
                      );
                    },
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.upload),
                    label: Text("Import JSON"),
                    onPressed: () async {
                      await ctrl.importFromJSON();
                      load();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Đã import dữ liệu từ file")),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 8),
                  child: CheckboxListTile(
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isDone ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    value: task.isDone,
                    onChanged: (val) async {
                      task.isDone = val!;
                      await ctrl.update(task);
                      load();
                    },
                    secondary: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await ctrl.delete(task.id!);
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
