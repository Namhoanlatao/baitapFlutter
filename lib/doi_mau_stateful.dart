import 'package:flutter/material.dart';
import 'dart:math';

class DoiMauNen extends StatefulWidget {
  const DoiMauNen({super.key});

  @override
  State<DoiMauNen> createState() => _DoiMauNen2State();
}

class _DoiMauNen2State extends State<DoiMauNen> {
  Color _backgroundColor = Colors.teal;
  String _colorName = "Xanh ngọc";

  final List<Color> _colors = [
    Colors.red,
    Colors.blue,
    Colors.orange,
    Colors.pink,
    Colors.black,
  ];

  final List<String> _colorNames = [
    "Đỏ",
    "Xanh dương",
    "Cam",
    "Hồng",
    "Đen",
  ];

  void _changeColor() {
    final random = Random();
    final index = random.nextInt(_colors.length);

    setState(() {
      _backgroundColor = _colors[index];
      _colorName = _colorNames[index];
    });
  }

  void _resetColor() {
    setState(() {
      _backgroundColor = Colors.teal;
      _colorName = "Xanh ngọc";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đổi màu nền'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Container(
        width: double.infinity,
        color: _backgroundColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'MÀU HIỆN TẠI',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _colorName,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _changeColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text('Đổi màu'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _resetColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Đặt lại'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
