import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          CircleAvatar(radius: 20, child: Icon(Icons.arrow_back)),
          Spacer(),
          Text(
            "Smart Hotel Booking",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Spacer(),
          SizedBox(width: 40),
        ],
      ),
    );
  }
}
