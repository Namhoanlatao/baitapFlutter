import 'package:flutter/material.dart';
import 'dangnhap2.dart';
import 'baitap.dart';
import 'guide.dart';
import 'guide2.dart';
import 'dem_so.dart';
import 'dem_thoi_gian.dart';
import 'doi_mau_stateful.dart';
import 'dangnhap1.dart';
import 'dangky.dart';
import 'news_detail.dart';
import 'NewAPI.dart';
import 'product.dart';
import 'profile.dart';
import 'dang.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage2(),
    );
  }
}
