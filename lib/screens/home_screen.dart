import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../core/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> images = [
      "assets/images/home1.png",
      "assets/images/home2.png",
      "assets/images/home3.png",
      "assets/images/home4.png",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("الصفحة الرئيسية"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // 🖼 عرض الصور أوتوماتيك
            CarouselSlider(
              items: images.map((img) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    img,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                enlargeCenterPage: true,
                viewportFraction: 0.8,
              ),
            ),

            const SizedBox(height: 30),

            // أزرار التنقل
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.dummy);
              },
              child: const Text("Push"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, AppRoutes.dummy);
              },
              child: const Text("PushReplacement"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.dummy,
                      (route) => false,
                );
              },
              child: const Text("PushAndRemoveUntil"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Pop"),
            ),
          ],
        ),
      ),
    );
  }
}
