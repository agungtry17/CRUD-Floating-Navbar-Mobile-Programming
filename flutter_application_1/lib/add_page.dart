import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddPage extends StatefulWidget {
  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final namaC = TextEditingController();
  final alamatC = TextEditingController();
  final hpC = TextEditingController();

  List dataList = [];

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    String? raw = prefs.getString("data_mahasiswa");
    if (raw != null) {
      dataList = jsonDecode(raw);
    }

    dataList.add({
      "nama": namaC.text,
      "alamat": alamatC.text,
      "hp": hpC.text,
    });

    prefs.setString("data_mahasiswa", jsonEncode(dataList));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Data berhasil ditambahkan")),
    );

    namaC.clear();
    alamatC.clear();
    hpC.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Data")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: namaC, decoration: InputDecoration(labelText: "Nama")),
            TextField(controller: alamatC, decoration: InputDecoration(labelText: "Alamat")),
            TextField(controller: hpC, decoration: InputDecoration(labelText: "Nomor HP"), keyboardType: TextInputType.phone),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveData,
              child: Text("SIMPAN"),
            ),
          ],
        ),
      ),
    );
  }
}
