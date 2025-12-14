import 'package:flutter/material.dart';

class UserInfoPage extends StatelessWidget {
  const UserInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7eef7),
      body: Column(
        children: [
          // HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: const BoxDecoration(
              color: Color(0xff1296db),
            ),
            child: const Center(
              child: Text(
                "Thông tin người dùng",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          const CircleAvatar(
            radius: 45,
            backgroundImage: NetworkImage(
              "https://dummyjson.com/icon/emilys",
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "Bảo Đăng",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Text(
            "@dangdudu",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _infoCard(
                    icon: Icons.email,
                    title: "Email",
                    content: "phanbabaodang@gmail.com",
                  ),
                  _infoCard(
                    icon: Icons.phone,
                    title: "Số điện thoại",
                    content: "+81 093-543-8055",
                  ),
                  _infoCard(
                    icon: Icons.person,
                    title: "Giới tính",
                    content: "male",
                  ),

                  _infoCard(
                    icon: Icons.cake,
                    title: "Ngày sinh",
                    content: "2004-07-31",
                  ),

                  _infoCard(
                    icon: Icons.calendar_month,
                    title: "Tuổi",
                    content: "21",
                  ),

                  _infoCard(
                    icon: Icons.home,
                    title: "Địa chỉ",
                    content: "55 Tôn Quang Phiệt",
                  ),

                  _infoCard(
                    icon: Icons.location_city,
                    title: "Thành phố",
                    content: "Huế",
                  ),

                  _infoCard(
                    icon: Icons.flag,
                    title: "Quốc gia",
                    content: "Việt Nam",
                  ),

                  _infoCard(
                    icon: Icons.bloodtype,
                    title: "Nhóm máu",
                    content: "A",
                  ),

                  _infoCard(
                    icon: Icons.height,
                    title: "Chiều cao",
                    content: "170 cm",
                  ),

                  _infoCard(
                    icon: Icons.monitor_weight,
                    title: "Cân nặng",
                    content: "70 kg",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            blurRadius: 3,
            offset: Offset(0, 2),
            color: Colors.black12,
          )
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 13, color: Colors.grey)),
                const SizedBox(height: 5),
                Text(content,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
