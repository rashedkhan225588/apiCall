import 'package:flutter/material.dart';

class Postdetels extends StatelessWidget {
  final int id;
  final String title;
  final String description;
  final String category;
  final String image;

  const Postdetels({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Rashed Khan")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(image, height: 200),
            const SizedBox(height: 20),
            Text(title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Category: $category",
                style: const TextStyle(fontSize: 18, color: Colors.amber)),
            const SizedBox(height: 10),
            Text(description),
          ],
        ),
      ),
    );
  }
}
