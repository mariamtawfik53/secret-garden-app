import 'package:flutter/material.dart';
import 'package:final_project/details/plant_detail_page.dart';
import 'package:final_project/about/aboutscreen.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});


  final List<Map<String, dynamic>> plants = [
    {
      "name": "Aloe Vera",
      "image": "assets/images/aloe.jpg",
      "description":
      "Aloe Vera is a low-maintenance plant famous for its medicinal and skin care properties.",
      "tips": [
        "Place in bright, indirect sunlight.",
        "Water every 3 weeks, less in winter.",
        "Use well-draining soil.",
        "Avoid overwatering to prevent root rot."
      ]
    },
    {
      "name": "Snake Plant",
      "image": "assets/images/snake.jpg",
      "description":
      "Snake Plant is one of the toughest houseplants, perfect for beginners.",
      "tips": [
        "Thrives in low to bright light.",
        "Water once every 2–3 weeks.",
        "Tolerates neglect very well.",
        "Clean leaves occasionally to remove dust."
      ]
    },
    {
      "name": "Peace Lily",
      "image": "assets/images/peace.jpg",
      "description":
      "Peace Lily is a beautiful indoor plant that purifies air and produces white blooms.",
      "tips": [
        "Keep in medium, indirect sunlight.",
        "Water weekly and keep soil moist.",
        "Wipe leaves to keep them shiny.",
        "Protect from cold drafts."
      ]
    },
    {
      "name": "Green Linear-leaved",
      "image": "assets/images/Green Linear-leaved Plants.jpg",
      "description":
      "Green linear-leaved plants are known for their long, slender leaves that often grow upright or arch gracefully. ",
      "tips": [
        "Light: Place in bright, indirect sunlight. They can tolerate low light but thrive better with filtered light.",
        "Watering: Water moderately—allow the top layer of soil to dry before watering again. Avoid overwatering to prevent root rot.",
        "Humidity: Average room humidity is fine, but they will appreciate occasional misting.",
      ]
    },
    {
      "name": "Succulent",
      "image": "assets/images/Succulent Plant.jpg",
      "description":
      "Succulent plants are a diverse group of plants known for their thick, fleshy leaves or stems that store water.",
      "tips": [
        "Succulents love bright light and can tolerate direct sunlight for a few hours a day. Place them near a sunny window.",
        "Follow the “soak and dry” method. Water thoroughly but only when the soil is completely dry. Overwatering is the most common cause of problems",
      ]
    },
    {
      "name": "Green-leafed ",
      "image": "assets/images/Green-leafed .jpg",
      "description":
      "reen-leafed plants are classic houseplants characterized by their lush, vibrant green foliage.",
      "tips": [
        "Most green-leafed plants prefer indirect, bright light but can also tolerate partial shade",
        "Keep the soil slightly moist, but avoid overwatering. Let the top layer of soil dry before watering again.",
        "Use nutrient-rich, well-draining potting soil",
      ]
    },
    {
      "name": "Snake Plant",
      "image": "assets/images/snake.jpg",
      "description":
      "Snake Plant is one of the toughest houseplants, perfect for beginners.",
      "tips": [
        "Thrives in low to bright light.",
        "Water once every 2–3 weeks.",
        "Tolerates neglect very well.",
        "Clean leaves occasionally to remove dust."
      ]
    },
    {
      "name": "Peace Lily",
      "image": "assets/images/peace.jpg",
      "description":
      "Peace Lily is a beautiful indoor plant that purifies air and produces white blooms.",
      "tips": [
        "Keep in medium, indirect sunlight.",
        "Water weekly and keep soil moist.",
        "Wipe leaves to keep them shiny.",
        "Protect from cold drafts."
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA6A9A4),
      body: SafeArea(
        child: ListView(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.info_outline,
                    color: Color(0xFF493D28), size: 30),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AboutPage()),
                  );
                },
              ),
            ),


            const Padding(
              padding: EdgeInsets.only(top: 10, left: 60, bottom: 20),
              child: Text(
                "Let your home breathe \n       with plants!",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF493D28),
                ),
              ),
            ),


            ...plants.map((plant) {
              return Card(
                margin:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(15),
                  leading: ClipOval(
                    child: Image.asset(
                      plant["image"]!,
                      width: 70,
                      height: 70,
                      fit: BoxFit.contain,
                    ),
                  ),
                  title: Text(
                    plant["name"]!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF493D28),
                    ),
                  ),
                  subtitle: const Text("How to care for this plant"),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlantDetailPage(
                          name: plant["name"]!,
                          image: plant["image"]!,
                          description: plant["description"]!,
                          tips: List<String>.from(plant["tips"]),
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}


