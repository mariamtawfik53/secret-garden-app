import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA6A9A4),
      appBar: AppBar(
        title: Text("About"),
        backgroundColor: Color(0xFF493D28),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Icon(
              Icons.eco,
              size: 80,
              color: Color(0xFF493D28),
            ),
            SizedBox(height: 20),


            Text(
              "About SecretGarden",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF493D28),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),


            Text(
              "This app is designed to help you take care of your indoor plants. "
                  "You can explore different types of plants, learn how to care for them, "
                  "and get useful tips to keep them healthy and fresh.",
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 30),
            Divider(thickness: 1.5),

            // Mission
            ListTile(
              leading: Icon(Icons.spa, color: Color(0xFF493D28)),
              title: Text(
                "Our Mission",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Text(
                "To make plant care easier and more enjoyable for everyone.",
              ),
            ),

            // Vision
            ListTile(
              leading: Icon(Icons.visibility, color: Color(0xFF493D28)),
              title: Text(
                "Our Vision",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Text(
                "To inspire people to bring nature closer into their daily lives.",
              ),
            ),

            // Contact
            ListTile(
              leading: Icon(Icons.email, color: Color(0xFF493D28)),
              title: Text(
                "Contact Us",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Text("support@plantapp.com"),
            ),
          ],
        ),
      ),
    );
  }
}
