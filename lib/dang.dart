import 'dart:math';
import 'package:flutter/material.dart';

class ChangeColor extends StatefulWidget {
  const ChangeColor({super.key});

  @override
  State<ChangeColor> createState() => _ChangeColorState();
}

class _ChangeColorState extends State<ChangeColor> {
  Color bgColor = Colors.purple;
  String bgColorString = "Tím";

  List<Color> listColor = [
    Colors.red,
    Colors.green,
    Colors.pink,
    Colors.blueAccent,
    Colors.deepOrangeAccent
  ];

  List<String> listColorString = [
    "Đỏ",
    "Xanh lá cây",
    "Hồng",
    "Xanh dương",
    "Cam"
  ];

  void _ChangeColor() {
    var rand = Random();
    var i = rand.nextInt(listColor.length);
    setState(() {
      bgColor = listColor[i];
      bgColorString = listColorString[i];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Change Color App"),
          backgroundColor: Colors.yellow,
        ),
        body: myBody());
  }

  Widget myBody() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: bgColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Màu hiện tại: $bgColorString",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _ChangeColor,
            child: const Text("Đổi màu"),
          )
        ],
      ),
    );
  }
}
