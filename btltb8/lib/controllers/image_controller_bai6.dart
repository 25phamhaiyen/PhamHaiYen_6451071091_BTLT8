import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';
import '../models/image_bai6.dart';
import '../utils/db_helper_btlt.dart';

class ImageController {
  final dbHelper = DBHelper();
  final _picker = ImagePicker();

  Future<void> pickAndSaveImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    final directory = await getApplicationDocumentsDirectory();
    final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
    final savedImage = await File(image.path).copy('${directory.path}/$fileName');

    final db = await dbHelper.db;
    await db.insert('images', {'path': savedImage.path});
  }

  Future<List<GalleryImage>> getAll() async {
    final db = await dbHelper.db;
    final data = await db.query('images');
    return data.map((e) => GalleryImage.fromMap(e)).toList();
  }
}
