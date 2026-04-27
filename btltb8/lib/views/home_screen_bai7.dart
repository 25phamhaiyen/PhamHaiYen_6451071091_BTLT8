import 'package:flutter/material.dart';
import '../controllers/student_course_controller_bai7.dart';
import '../models/student_course_bai7.dart';

class HomeScreenBai7 extends StatefulWidget {
  @override
  _HomeScreenBai7State createState() => _HomeScreenBai7State();
}

class _HomeScreenBai7State extends State<HomeScreenBai7> {
  final ctrl = StudentCourseController();
  List<Student> students = [];
  List<Course> courses = [];
  
  // Selected state
  Student? selectedStudent;
  List<Course> studentCourses = [];

  load() async {
    students = await ctrl.getStudents();
    courses = await ctrl.getCourses();
    if (selectedStudent != null) {
      studentCourses = await ctrl.getCoursesForStudent(selectedStudent!.id!);
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  addStudent() async {
    final textCtrl = TextEditingController();
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Thêm sinh viên"),
        content: TextField(controller: textCtrl, decoration: InputDecoration(hintText: "Tên sinh viên")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Hủy")),
          TextButton(
            onPressed: () async {
              if (textCtrl.text.isNotEmpty) {
                await ctrl.insertStudent(textCtrl.text);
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

  addCourse() async {
    final textCtrl = TextEditingController();
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Thêm môn học"),
        content: TextField(controller: textCtrl, decoration: InputDecoration(hintText: "Tên môn học")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Hủy")),
          TextButton(
            onPressed: () async {
              if (textCtrl.text.isNotEmpty) {
                await ctrl.insertCourse(textCtrl.text);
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

  register() async {
    if (selectedStudent == null) return;
    
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Đăng ký môn học"),
        content: Container(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: courses.length,
            itemBuilder: (context, index) {
              final course = courses[index];
              final isEnrolled = studentCourses.any((c) => c.id == course.id);
              return ListTile(
                title: Text(course.name),
                trailing: isEnrolled ? Icon(Icons.check_circle, color: Colors.green) : Icon(Icons.add_circle_outline),
                onTap: isEnrolled ? null : () async {
                  await ctrl.enroll(selectedStudent!.id!, course.id!);
                  load();
                  Navigator.pop(context);
                },
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Đăng ký môn học"),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: Icon(Icons.person_add), onPressed: addStudent),
          IconButton(icon: Icon(Icons.book), onPressed: addCourse),
        ],
      ),
      body: Row(
        children: [
          // Students Sidebar
          Container(
            width: 150,
            decoration: BoxDecoration(
              border: Border(right: BorderSide(color: Colors.grey[300]!)),
              color: Colors.grey[50],
            ),
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final s = students[index];
                final isSelected = selectedStudent?.id == s.id;
                return ListTile(
                  title: Text(s.name, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : null)),
                  selected: isSelected,
                  selectedTileColor: Colors.blueGrey.withOpacity(0.1),
                  onTap: () {
                    setState(() => selectedStudent = s);
                    load();
                  },
                );
              },
            ),
          ),
          
          // Details
          Expanded(
            child: selectedStudent == null
                ? Center(child: Text("Chọn sinh viên để xem danh sách môn"))
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Môn học của ${selectedStudent!.name}",
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            ElevatedButton(onPressed: register, child: Text("Đăng ký")),
                          ],
                        ),
                      ),
                      Expanded(
                        child: studentCourses.isEmpty
                            ? Center(child: Text("Chưa đăng ký môn nào"))
                            : ListView.builder(
                                itemCount: studentCourses.length,
                                itemBuilder: (context, index) {
                                  return Card(
                                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                                    child: ListTile(
                                      leading: Icon(Icons.class_),
                                      title: Text(studentCourses[index].name),
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
