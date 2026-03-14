import 'package:flutter/material.dart';

class PriceSection extends StatelessWidget {
  final double price;
  final TextEditingController controller;
  final Function(double) onChanged;

  const PriceSection({
    super.key,
    required this.price,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          children: [
            Text(
              "Price Range",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Text("\$"),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(border: InputBorder.none),
                ),
              ),
              const Icon(Icons.trending_up, color: Colors.blue),
            ],
          ),
        ),
        Slider(
          value: price,
          min: 1,
          max: 10000,
          activeColor: Colors.blue,
          onChanged: onChanged,
        )
      ],
    );
  }
}
