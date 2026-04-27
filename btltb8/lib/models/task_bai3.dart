// lib/models/task_bai3.dart
class Task {
  int? id;
  String title;
  bool isDone;

  Task({this.id, required this.title, this.isDone = false});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone ? 1 : 0,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      isDone: map['isDone'] == 1,
    );
  }
}

// lib/models/expense_bai4.dart
class Expense {
  int? id;
  double amount;
  String note;
  int categoryId;
  String? categoryName;

  Expense({this.id, required this.amount, required this.note, required this.categoryId, this.categoryName});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'note': note,
      'categoryId': categoryId,
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      amount: (map['amount'] as num).toDouble(),
      note: map['note'],
      categoryId: map['categoryId'],
      categoryName: map['name'],
    );
  }
}

// lib/models/dictionary_bai5.dart
class DictionaryEntry {
  int? id;
  String word;
  String meaning;

  DictionaryEntry({this.id, required this.word, required this.meaning});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'word': word,
      'meaning': meaning,
    };
  }

  factory DictionaryEntry.fromMap(Map<String, dynamic> map) {
    return DictionaryEntry(
      id: map['id'],
      word: map['word'],
      meaning: map['meaning'],
    );
  }
}

// lib/models/image_bai6.dart
class GalleryImage {
  int? id;
  String path;

  GalleryImage({this.id, required this.path});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'path': path,
    };
  }

  factory GalleryImage.fromMap(Map<String, dynamic> map) {
    return GalleryImage(
      id: map['id'],
      path: map['path'],
    );
  }
}

// lib/models/student_course_bai7.dart
class Student {
  int? id;
  String name;

  Student({this.id, required this.name});

  Map<String, dynamic> toMap() => {'id': id, 'name': name};
  factory Student.fromMap(Map<String, dynamic> map) => Student(id: map['id'], name: map['name']);
}

class Course {
  int? id;
  String name;

  Course({this.id, required this.name});

  Map<String, dynamic> toMap() => {'id': id, 'name': name};
  factory Course.fromMap(Map<String, dynamic> map) => Course(id: map['id'], name: map['name']);
}

class Enrollment {
  int? id;
  int studentId;
  int courseId;

  Enrollment({this.id, required this.studentId, required this.courseId});

  Map<String, dynamic> toMap() => {'id': id, 'studentId': studentId, 'courseId': courseId};
  factory Enrollment.fromMap(Map<String, dynamic> map) => Enrollment(id: map['id'], studentId: map['studentId'], courseId: map['courseId']);
}
