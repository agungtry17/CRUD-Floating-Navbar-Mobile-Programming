import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ListPage extends StatefulWidget {
  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  List dataList = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    String? raw = prefs.getString("data_mahasiswa");
    if (raw != null) {
      setState(() {
        dataList = jsonDecode(raw);
      });
    }
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("data_mahasiswa", jsonEncode(dataList));
  }

  void deleteItem(int index) {
    setState(() {
      dataList.removeAt(index);
    });
    saveData();
  }

  void editItem(int index) {
    TextEditingController namaC = TextEditingController(text: dataList[index]["nama"]);
    TextEditingController alamatC = TextEditingController(text: dataList[index]["alamat"]);
    TextEditingController hpC = TextEditingController(text: dataList[index]["hp"]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Edit Data"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: namaC),
            TextField(controller: alamatC),
            TextField(controller: hpC),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Batal")),
          ElevatedButton(
            onPressed: () {
              dataList[index] = {
                "nama": namaC.text,
                "alamat": alamatC.text,
                "hp": hpC.text,
              };
              saveData();
              setState(() {});
              Navigator.pop(context);
            },
            child: Text("Simpan"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List Data")),
      body: ListView.builder(
        itemCount: dataList.length,
        itemBuilder: (context, index) {
          final item = dataList[index];
          return Card(
            child: ListTile(
              title: Text(item["nama"]),
              subtitle: Text("${item["alamat"]} - ${item["hp"]}"),
              trailing: Wrap(
                children: [
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => editItem(index),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => deleteItem(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
