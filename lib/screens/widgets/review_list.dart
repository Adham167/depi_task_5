import 'package:depi_task_5/main.dart';
import 'package:depi_task_5/screens/widgets/review_card.dart';
import 'package:flutter/material.dart';

class ReviewList extends StatelessWidget {
  const ReviewList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      key: ValueKey(2),
      children: [
        ReviewCard(
          name: "John D.",
          review: "Amazing stay, highly recommend the spa!",
        ),
        SizedBox(height: 10),
        ReviewCard(
          name: "Sarah K.",
          review: "Great service, room was very clean.",
        ),
      ],
    );
  }
}
