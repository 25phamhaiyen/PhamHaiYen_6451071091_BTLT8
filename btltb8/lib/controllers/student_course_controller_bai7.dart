import '../models/student_course_bai7.dart';
import '../utils/db_helper_btlt.dart';

class StudentCourseController {
  final dbHelper = DBHelper();

  // Students
  Future<int> insertStudent(String name) async {
    final db = await dbHelper.db;
    return await db.insert('students', {'name': name});
  }

  Future<List<Student>> getStudents() async {
    final db = await dbHelper.db;
    final data = await db.query('students');
    return data.map((e) => Student.fromMap(e)).toList();
  }

  // Courses
  Future<int> insertCourse(String name) async {
    final db = await dbHelper.db;
    return await db.insert('courses', {'name': name});
  }

  Future<List<Course>> getCourses() async {
    final db = await dbHelper.db;
    final data = await db.query('courses');
    return data.map((e) => Course.fromMap(e)).toList();
  }

  // Enrollments
  Future<void> enroll(int studentId, int courseId) async {
    final db = await dbHelper.db;
    await db.insert('enrollments', {'studentId': studentId, 'courseId': courseId});
  }

  Future<List<Course>> getCoursesForStudent(int studentId) async {
    final db = await dbHelper.db;
    final data = await db.rawQuery('''
      SELECT courses.*
      FROM courses
      JOIN enrollments ON courses.id = enrollments.courseId
      WHERE enrollments.studentId = ?
    ''', [studentId]);
    return data.map((e) => Course.fromMap(e)).toList();
  }
}
