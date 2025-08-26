import 'package:flutter/material.dart';

class LocationItem extends StatelessWidget {
  final IconData icon;
  final String txt;

  const LocationItem({super.key, required this.icon, required this.txt});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withAlpha(25),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 8),
          Icon(icon, color: Colors.blue, size: 32),
          SizedBox(height: 8),
          Text(txt, style: TextStyle(color: Colors.blue[900])),
        ],
      ),
    );
  }
}
