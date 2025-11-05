import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
Widget buildConditionCard({
  required IconData icon,
  required String label,
  required String value,
  required Color color,
}) {
  return Container(
    width: 150,
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: color.withOpacity(0.05),
      border: Border.all(color: color.withOpacity(0.3)),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 30),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 13, color: Colors.black54)),
      ],
    ),
  );
}