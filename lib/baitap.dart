import 'package:flutter/material.dart';

void main() {
  runApp(const CoursePage());
}

class CoursePage extends StatelessWidget {
  const CoursePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lớp học của tôi',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const CourseListScreen(),
    );
  }
}

class Course {
  final String title;
  final String code;
  final int students;
  final String imageUrl;

  Course({
    required this.title,
    required this.code,
    required this.students,
    required this.imageUrl,
  });
}

class CourseListScreen extends StatelessWidget {
  const CourseListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = [
      Course(
        title: 'XML và ứng dụng – Nhóm 1',
        code: '2025-2026.1.TIN4583.001',
        students: 58,
        imageUrl:
            'https://images.unsplash.com/photo-1498050108023-c5249f4df085',
      ),
      Course(
        title: 'Lập trình ứng dụng cho các thiết bị di động',
        code: '2025-2026.1.TIN4403.006',
        students: 55,
        imageUrl:
            'https://images.unsplash.com/photo-1519389950473-47ba0277781c',
      ),
      Course(
        title: 'Lập trình ứng dụng cho các thiết bị di động',
        code: '2025-2026.1.TIN4403.005',
        students: 52,
        imageUrl:
            'https://images.unsplash.com/photo-1521737604893-d14cc237f11d',
      ),
      Course(
        title: 'Lập trình ứng dụng cho các thiết bị di động',
        code: '2025-2026.1.TIN4403.004',
        students: 50,
        imageUrl:
            'https://images.unsplash.com/photo-1504384308090-c894fdcc538d',
      ),
      Course(
        title: 'Lập trình ứng dụng cho các thiết bị di động',
        code: '2025-2026.1.TIN4403.003',
        students: 52,
        imageUrl:
            'https://images.unsplash.com/photo-1487017159836-4e23ece2e4cf',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Lớp học của tôi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final c = courses[index];
          return CourseCard(course: c);
        },
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Course course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            offset: const Offset(0, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: Stack(
        children: [
          // --- Hình nền ---
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Ink.image(
              image: NetworkImage(course.imageUrl),
              fit: BoxFit.cover,
              child: Container(),
            ),
          ),

          // --- Lớp phủ mờ ---
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.black.withOpacity(0.45),
            ),
          ),

          // --- Nội dung ---
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(
                  course.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  course.code,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                Text(
                  '${course.students} học viên',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // --- ✅ Dấu ba chấm nằm ngang góc trên bên phải ---
          Positioned(
            top: 4,
            right: 4,
            child: IconButton(
              icon: const Icon(
                Icons.more_horiz, // dấu ba chấm nằm ngang
                color: Colors.white,
                size: 22,
              ),
              onPressed: () {
                // Xử lý khi nhấn vào dấu ba chấm
              },
            ),
          ),
        ],
      ),
    );
  }
}
