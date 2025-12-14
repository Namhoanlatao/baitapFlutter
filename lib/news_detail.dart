import 'package:flutter/material.dart';
import 'NewAPI.dart';

class NewsDetailPage extends StatelessWidget {
  final NewsItem item;

  const NewsDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chi Tiết"),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(item.image),
            ),
            SizedBox(height: 20),
            Text(
              item.title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              item.subtitle,
              style: TextStyle(fontSize: 16),
            ),
             SizedBox(height: 12),
            Text(
              item.content, // hiển thị nội dung chi tiết dài hơn
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
