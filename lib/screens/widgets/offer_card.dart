import 'package:flutter/material.dart';

class OfferCard extends StatelessWidget {
  const OfferCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey(1),
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.black,
      ),
      padding: const EdgeInsets.all(20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "20% off this weekend!",
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
          SizedBox(height: 5),
          Text(
            "Book now and save big on your stay.",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
