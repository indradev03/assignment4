import 'package:flutter/material.dart';

class GridscreenView extends StatelessWidget {
  const GridscreenView({super.key});

  final List<Map<String, String>> items = const [
    {"name": "Loki", "image": "assets/images/loki.jpg"},
    {
      "name": "Thanos",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZYUC5ncsc0ElX13aKpgC8IxCXuP_zPD3gtRKHQOWXE3DlIG5EeMVyKVPJJ1wOtO6Yry85kvRbBwCck1dz4MMsu-z7gOf8scz7PPODjlKxPw&s=10",
    },

    {"name": "John", "image": "assets/images/loki.jpg"},
    {
      "name": "Thanos",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZYUC5ncsc0ElX13aKpgC8IxCXuP_zPD3gtRKHQOWXE3DlIG5EeMVyKVPJJ1wOtO6Yry85kvRbBwCck1dz4MMsu-z7gOf8scz7PPODjlKxPw&s=10",
    },

    {"name": "John", "image": "assets/images/loki.jpg"},
    {
      "name": "Captain America",
      "image":
          "https://cf-images.us-east-1.prod.boltdns.net/v1/static/5359769168001/0a823cb0-01a9-4835-a348-c64187783ccb/d37cb96c-805c-4aa2-9f2f-e62d9eb814c7/1280x720/match/image.jpg",
    },
    {"name": "John", "image": "assets/images/loki.jpg"},
    {
      "name": "Captain America",
      "image":
          "https://cf-images.us-east-1.prod.boltdns.net/v1/static/5359769168001/0a823cb0-01a9-4835-a348-c64187783ccb/d37cb96c-805c-4aa2-9f2f-e62d9eb814c7/1280x720/match/image.jpg",
    },
    {"name": "John", "image": "assets/images/loki.jpg"},
  ];

  // Image handler
  Widget buildImage(String path) {
    if (path.startsWith("https")) {
      return Image.network(path, height: 60, width: 60, fit: BoxFit.cover);
    } else {
      return Image.asset(path, height: 60, width: 60, fit: BoxFit.cover);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Grid View Screen")),

      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: items.length,

        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),

        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: buildImage(items[index]["image"]!),
                ),

                const SizedBox(height: 10),

                Text(
                  items[index]["name"]!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
