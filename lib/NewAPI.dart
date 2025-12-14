import 'package:flutter/material.dart';
import 'news_detail.dart';

class NewsItem {
  final String title;
  final String subtitle;
  final String image;
  final String content;

  NewsItem({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.content,
  });
}

class NewsPage extends StatelessWidget {
  final List<NewsItem> news = [
    NewsItem(
      title: "SpaceX Starship Completes Fifth Successful Test Flight",
      subtitle: "The private Switch 1 games haw recommend, landing eeeem.",
      image: "https://images2.thanhnien.vn/thumb_w/686/528068263637045248/2023/9/7/2023-09-07t000950z505924231rc2c33a1qz4urtrmadp3japan-space-16940461202221395306388-57-0-2724-2000-crop-1694046268466825557421.jpg",
      content:"Elon Musk's company completed the first-ever deployment of a test payload – eight dummy satellites – into space. It was the 10th test for the world's biggest and most powerful rocket, which SpaceX and NASA hope to use to get astronauts back on the moon. SpaceX launched the latest test of its mega rocket Starship on Tuesday night, August 26, and completed the first-ever deployment of a test payload – eight dummy satellites – into space. After just over an hour coasting through space, Starship splashed down as planned in the Indian Ocean. Starship blasted off from Starbase, SpaceX's launch site in southern Texas, just after 6:30 pm. It was the 10th test for the world's biggest and most powerful rocket, which SpaceX and NASA hope to use to get astronauts back on the moon. " ,
    ),
    NewsItem(
      title: "New AI Model Generates Music from Text Prompts",
      subtitle: "The system creates high-quality songs from simple text descriptions.",
      image: "https://images.unsplash.com/photo-1593642532973-d31b6557fa68?fit=crop&w=600&q=80",
      content:"",
    ),
    NewsItem(
      title: "Scientists Climate Summit Ends with New Results",
      subtitle: "Leaders agree to reduce emissions and invest in green energy.",
      image: "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?fit=crop&w=600&q=80",
      content:"",
    ),
    NewsItem(
      title: "Vietnam Launches First National Digital Library Platform",
      subtitle: "The platform aims to modernize learning and provide free access to knowledge.",
      image: "https://vstatic.vietnam.vn/vietnam/resource/IMAGE/2025/1/20/12de8590ea5541c5963f9884b0284b05",
      content:"",
    ),
    NewsItem(
      title: "New Battery Tech Doubles Electric Vehicle Range",
      subtitle: "Researchers reveal a breakthrough lithium-air design.",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJUsdEktCbP-CR1GGkB0mtVh7hXeKGNdHK7A&s",
      content:"",
    ),
    NewsItem(
      title: "Google Releases Major Android Update",
      subtitle: "The update brings improved security, new UI animations, and faster performance.",
      image: "https://cdn.images.express.co.uk/img/dynamic/59/590x/1705656_1.jpg",
      content:"",
    ),
    NewsItem(
      title: "Breakthrough in Cancer Treatment Reported",
      subtitle: "A new therapy shows promising results in early clinical trials.",
      image: "https://i.ytimg.com/vi/dx62AnUb3IM/sddefault.jpg",
      content:"",
    ),
    NewsItem(
      title: "Global E-Sports Championship Sets New Viewership Record",
      subtitle: "Over 40 million viewers tuned in for the final match.",
      image: "https://sm.ign.com/ign_me/screenshot/default/press-release-esports-world-cup-draws-unprecede_8f8c.jpg",
      content:"",
    ),
    NewsItem(
      title: "Astronomers Discover Earth-Like Exoplanet",
      subtitle: "The planet orbits within the habitable zone of a nearby star.",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHL2LxdJtHw3mIvumR6uXtKq8Mo846eJmslw&s",
      content:"",
    ),
    NewsItem(
      title: "Robotics Company Unveils Human-Like Service Robot",
      subtitle: "The robot can assist elderly people with daily tasks.",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRp8BWj-AE4RTnQktTxRQKOlY65EEZK43snhg&s",
      content:"",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.red,
        elevation: 0,
        title: const Text(
          "Tin Tức",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: news.length,
        itemBuilder: (context, index) {
          final item = news[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NewsDetailPage(item: item),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      item.image,
                      width: 95,
                      height: 95,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.image_not_supported, size: 95);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
