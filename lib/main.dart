import 'package:flutter/material.dart';
import 'splashScreen.dart';

void main() {
  runApp(const SecretGardenApp());
}

class SecretGardenApp extends StatelessWidget {
  const SecretGardenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secret Garden',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        //primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
