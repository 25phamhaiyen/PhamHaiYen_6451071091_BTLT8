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
