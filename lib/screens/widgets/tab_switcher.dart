import 'package:flutter/material.dart';

class TabSwitcher extends StatelessWidget {
  final bool showReviews;
  final VoidCallback onOffers;
  final VoidCallback onReviews;

  const TabSwitcher({
    super.key,
    required this.showReviews,
    required this.onOffers,
    required this.onReviews,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xffe8eff7),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 300),
            alignment:
                showReviews ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: MediaQuery.of(context).size.width * .42,
              margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xff1e78d6),
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: onOffers,
                  child: Text(
                    "Offers",
                    style: TextStyle(
                      color: showReviews ? Colors.grey : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: onReviews,
                  child: Text(
                    "Guest Reviews",
                    style: TextStyle(
                      color: showReviews ? Colors.white : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
