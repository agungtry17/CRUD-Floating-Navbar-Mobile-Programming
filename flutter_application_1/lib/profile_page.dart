import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profil")),
      body: Center(
        child: Text(
          "Ini halaman profil",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
