import 'dart:io';
import 'package:flutter/material.dart';
import '../controllers/image_controller_bai6.dart';
import '../models/image_bai6.dart';

class HomeScreenBai6 extends StatefulWidget {
  @override
  _HomeScreenBai6State createState() => _HomeScreenBai6State();
}

class _HomeScreenBai6State extends State<HomeScreenBai6> {
  final ctrl = ImageController();
  List<GalleryImage> images = [];

  load() async {
    images = await ctrl.getAll();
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
        title: Text("Bộ sưu tập ảnh"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: images.isEmpty
          ? Center(child: Text("Chưa có ảnh nào"))
          : GridView.builder(
              padding: EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: images.length,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    File(images[index].path),
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await ctrl.pickAndSaveImage();
          load();
        },
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        child: Icon(Icons.add_a_photo),
      ),
    );
  }
}
