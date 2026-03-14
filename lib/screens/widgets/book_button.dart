import 'package:flutter/material.dart';

class BookingButton extends StatelessWidget {
  final VoidCallback onPressed;

  const BookingButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 55),
          backgroundColor: const Color(0xff1e78d6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onPressed,
        child: const Text(
          "Book Now",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
