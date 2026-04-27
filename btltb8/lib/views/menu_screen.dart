import 'package:flutter/material.dart';
import 'bai1_home_screen.dart' as bai1;
import 'bai2_home_screen.dart' as bai2;
import 'bai3_home_screen.dart' as bai3;
import 'bai4_home_screen.dart' as bai4;
import 'bai5_home_screen.dart' as bai5;
import 'home_screen_bai6.dart' as bai6;
import 'home_screen_bai7.dart' as bai7;

class MenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menu Bài tập SQLite'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildMenuCard(
            context,
            'Bài 1: Ghi chú cơ bản',
            'CRUD SQLite cơ bản',
            Icons.note,
            Colors.blue,
            () => bai1.HomeScreen(),
          ),
          _buildMenuCard(
            context,
            'Bài 2: Ghi chú có loại',
            'SQLite với Khóa ngoại (Categories)',
            Icons.category,
            Colors.indigo,
            () => bai2.HomeScreen(),
          ),
          _buildMenuCard(
            context,
            'Bài 3: To-do & JSON Backup',
            'SQLite + File I/O (JSON Export/Import)',
            Icons.check_box,
            Colors.teal,
            () => bai3.HomeScreenBai3(),
          ),
          _buildMenuCard(
            context,
            'Bài 4: Quản lý chi tiêu',
            'SQLite nhiều bảng & Thống kê',
            Icons.account_balance_wallet,
            Colors.deepOrange,
            () => bai4.HomeScreenBai4(),
          ),
          _buildMenuCard(
            context,
            'Bài 5: Từ điển Offline',
            'Load JSON vào SQLite lần đầu',
            Icons.translate,
            Colors.indigo,
            () => bai5.HomeScreenBai5(),
          ),
          _buildMenuCard(
            context,
            'Bài 6: Lưu ảnh Offline',
            'Quản lý File ảnh bằng SQLite',
            Icons.image,
            Colors.purple,
            () => bai6.HomeScreenBai6(),
          ),
          _buildMenuCard(
            context,
            'Bài 7: Sinh viên - Môn học',
            'Quan hệ Nhiều-Nhiều (Enrollments)',
            Icons.school,
            Colors.blueGrey,
            () => bai7.HomeScreenBai7(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, String subtitle, IconData icon, Color color, Widget Function() builder) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => builder()),
          );
        },
      ),
    );
  }
}
