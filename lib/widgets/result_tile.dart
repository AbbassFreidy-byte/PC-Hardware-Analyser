import 'package:flutter/material.dart';

class ResultTile extends StatelessWidget {
  const new({
    super.key,
    required this.accent,
    required this.title,
    required this.value,
  });

  final Color accent;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(title),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              color: accent,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}