
import 'package:flutter/material.dart';

class ReviewCard extends StatelessWidget {
  final String name;
  final String review;

  const ReviewCard({super.key, required this.name, required this.review});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.green, size: 18),
                    Icon(Icons.star, color: Colors.green, size: 18),
                    Icon(Icons.star, color: Colors.green, size: 18),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(review),
          ],
        ),
      ),
    );
  }
}
