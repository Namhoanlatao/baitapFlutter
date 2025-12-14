import 'package:flutter/material.dart';

/* ================= MAIN SCREEN ================= */
class SearchPlacesScreen extends StatelessWidget {
  const SearchPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(8.0),
          children: [
            _topActions(),
            const SizedBox(height: 8),
            _welcomeText(),
            const SizedBox(height: 16),
            _searchBox(),
            const SizedBox(height: 24),
            _savedTitle(),
            const SizedBox(height: 12),
            _placeGrid(context),
          ],
        ),
      ),
    );
  }
}

/* ================= TOP ICONS ================= */
Widget _topActions() {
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

/* ================= WELCOME TEXT ================= */
Widget _welcomeText() {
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

/* ================= SEARCH ================= */
Widget _searchBox() {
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
        hintText: 'Search places, city, hotel...',
        hintStyle: TextStyle(color: Colors.grey[500], fontSize: 16),
      ),
    ),
  );
}

/* ================= TITLE ================= */
Widget _savedTitle() {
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

/* ================= GRID ================= */
Widget _placeGrid(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8.0),
    child: GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: const [
        PlaceImage('image/anh1.jpg', 'Paris', 4.8),
        PlaceImage('image/anh2.jpg', 'Tokyo', 4.7),
        PlaceImage('image/anh3.jpg', 'London', 4.6),
        PlaceImage('image/anh4.jpg', 'New York', 4.9),
      ],
    ),
  );
}

/* ================= PLACE ITEM ================= */
class PlaceImage extends StatelessWidget {
  final String imagePath;
  final String title;
  final double rating;

  const PlaceImage(this.imagePath, this.title, this.rating, {super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PlaceDetailScreen(
              imagePath: imagePath,
              title: title,
              rating: rating,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 4),
            )
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Image.asset(
              imagePath,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                color: Colors.black54,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          rating.toString(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

/* ================= DETAIL SCREEN ================= */
class PlaceDetailScreen extends StatelessWidget {
  final String imagePath;
  final String title;
  final double rating;

  const PlaceDetailScreen({
    super.key,
    required this.imagePath,
    required this.title,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(imagePath, height: 250, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(rating.toString()),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Beautiful destination with amazing experiences. Perfect for travel and relaxation.',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
