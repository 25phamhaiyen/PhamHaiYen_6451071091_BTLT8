class Note {
  int? id;
  String title;
  String content;
// Constructor để tạo một đối tượng Note mới
  Note({this.id, required this.title, required this.content});
  // Chuyển đổi đối tượng Note thành Map để lưu vào cơ sở dữ liệu
  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'content': content};
  }
// Tạo một đối tượng Note từ Map lấy từ cơ sở dữ liệu
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(id: map['id'], title: map['title'], content: map['content']);
  }
}
