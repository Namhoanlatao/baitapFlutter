import 'package:flutter/material.dart';

import 'dangnhap1.dart';
import 'dangnhap2.dart';
import 'dangky.dart';
import 'profile.dart';
import 'dang.dart';

import 'baitap.dart';
import 'guide.dart';
import 'guide2.dart';

import 'dem_so.dart';
import 'dem_thoi_gian.dart';
import 'doi_mau_stateful.dart';

import 'NewAPI.dart';
import 'product.dart';
import 'dang.dart';

void main() {
  runApp(const MyWebApp());
}

class MyWebApp extends StatelessWidget {
  const MyWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(useMaterial3: true),
      home: const WebMenuPage(),
    );
  }
}

class WebMenuPage extends StatefulWidget {
  const WebMenuPage({super.key});

  @override
  State<WebMenuPage> createState() => _WebMenuPageState();
}

class _WebMenuPageState extends State<WebMenuPage> {
  Widget _currentPage = const Center(
    child: Text(
      'CHỌN CHỨC NĂNG',
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    ),
  );

  void _openPage(Widget page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          /// ===== MENU TRÁI =====
          Container(
            width: 280,
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade50,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Column(
              children: [
                /// HEADER
                Container(
                  height: 120,
                  color: Colors.blue,
                  alignment: Alignment.center,
                  child: const Text(
                    'FLUTTER\nBÀI TẬP',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                /// MENU
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(12),
                    children: [
                      _menuButton(Icons.login, 'Đăng nhập 1', LoginPage1()),
                      _menuButton(Icons.login, 'Đăng nhập 2', LoginPage2()),
                      _menuButton(Icons.app_registration, 'Đăng ký', RegisterPage()),
                      _menuButton(Icons.person, 'Profile', UserInfoPage()),
                      _menuButton(Icons.assignment, 'Bài tập', CoursePage()),
                      _menuButton(Icons.book, 'Hướng dẫn 1', MySearchPlaces()),
                      _menuButton(Icons.menu_book, 'Hướng dẫn 2', SearchPlacesScreen()),
                      _menuButton(Icons.plus_one, 'Đếm số', CounterApp()),
                      _menuButton(Icons.timer, 'Đếm thời gian', CountdownTimerApp()),
                      _menuButton(Icons.color_lens, 'Đổi màu', DoiMauNen()),
                      _menuButton(Icons.cloud, 'News API', NewsPage()),
                      _menuButton(Icons.shopping_cart, 'Product', ProductListScreen()),
                      _menuButton(Icons.star, 'Trang Dang', ChangeColor()),
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// ===== NỘI DUNG PHẢI =====
          Expanded(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: _currentPage,
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuButton(IconData icon, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ElevatedButton.icon(
        onPressed: () => _openPage(page),
        icon: Icon(icon, size: 20),
        label: Text(title),
        style: ElevatedButton.styleFrom(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
