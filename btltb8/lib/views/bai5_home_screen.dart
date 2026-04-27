import 'package:flutter/material.dart';
import '../controllers/dictionary_controller_bai5.dart';
import '../models/dictionary_bai5.dart';

class HomeScreenBai5 extends StatefulWidget {
  @override
  _HomeScreenBai5State createState() => _HomeScreenBai5State();
}

class _HomeScreenBai5State extends State<HomeScreenBai5> {
  final ctrl = DictionaryController();
  List<DictionaryEntry> results = [];
  final searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    await ctrl.initDictionary();
    search("");
  }

  search(String q) async {
    results = await ctrl.search(q);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Từ điển Offline"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: searchCtrl,
              decoration: InputDecoration(
                hintText: "Tìm kiếm từ...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onChanged: search,
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(child: Text("Không tìm thấy kết quả"))
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final item = results[index];
                      return Card(
                        margin: EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(item.word, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
                          subtitle: Text(item.meaning),
                          leading: CircleAvatar(
                            backgroundColor: Colors.indigo.withOpacity(0.1),
                            child: Text(item.word[0].toUpperCase()),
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
