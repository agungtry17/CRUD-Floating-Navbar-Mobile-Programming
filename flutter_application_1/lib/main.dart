import 'package:flutter/material.dart';
import 'package:floating_navbar/floating_navbar.dart';
import 'package:floating_navbar/floating_navbar_item.dart';

import 'home_page.dart';
import 'add_page.dart';
import 'list_page.dart';
import 'profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key); // <-- key ditambahkan

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Floating Navbar CRUD',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: FloatingNavBar(
        color: Colors.blue,
        selectedIconColor: Colors.white,
        unselectedIconColor: Colors.white54,
        showTitle: true,
        horizontalPadding: 10.0, // <-- wajib ditambahkan sesuai package
        items: [
          FloatingNavBarItem(iconData: Icons.home_outlined, title: "Home", page: HomePage()),
          FloatingNavBarItem(iconData: Icons.add_circle_outline, title: "Tambah", page: AddPage()),
          FloatingNavBarItem(iconData: Icons.list_alt_outlined, title: "List Data", page: ListPage()),
          FloatingNavBarItem(iconData: Icons.person_outline, title: "Profil", page: ProfilePage()),
        ],
      ),
    );
  }
}
