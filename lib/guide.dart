import 'package:flutter/material.dart';

class MySearchPlaces extends StatelessWidget {
  const MySearchPlaces({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(8.0),
          children: [
            block1(),
            const SizedBox(height: 8),
            block2(),
            const SizedBox(height: 16),
            block3(),
            const SizedBox(height: 24),
            block4(),
            const SizedBox(height: 12),
            block5(),
          ],
        ),
      ),
    );
  }
}

/* ================= BLOCK 1 ================= */
Widget block1() {
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none),
          iconSize: 28,
        ),
        const SizedBox(width: 12),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.extension),
          iconSize: 28,
        ),
      ],
    ),
  );
}

/* ================= BLOCK 2 ================= */
Widget block2() {
  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
    child: RichText(
      text: const TextSpan(
        children: [
          TextSpan(
            text: 'Welcome,',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 32,
              color: Colors.black,
            ),
          ),
          TextSpan(
            text: '\nĐăng',
            style: TextStyle(
              fontWeight: FontWeight.normal,
              fontSize: 32,
              color: Colors.black,
            ),
          ),
        ],
      ),
    ),
  );
}

/* ================= BLOCK 3 ================= */
Widget block3() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: TextField(
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[100],
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.blueAccent, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.blueAccent, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),
        prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
        hintText: 'Search',
        hintStyle: TextStyle(color: Colors.grey[500], fontSize: 16),
      ),
      style: const TextStyle(fontSize: 16),
    ),
  );
}

/* ================= BLOCK 4 ================= */
Widget block4() {
  return const Padding(
    padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(
        'Saved Places',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
    ),
  );
}

/* ================= BLOCK 5 ================= */
Widget block5() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8.0),
    child: GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: const [
        PlaceImage('image/anh1.jpg'),
        PlaceImage('image/anh2.jpg'),
        PlaceImage('image/anh3.jpg'),
        PlaceImage('image/anh4.jpg'),
      ],
    ),
  );
}

/* ================= IMAGE WIDGET ================= */
class PlaceImage extends StatelessWidget {
  final String imagePath;

  const PlaceImage(this.imagePath, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
      ),
    );
  }
}
