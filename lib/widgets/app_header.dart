import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final Color accent;
  final VoidCallback onThemeChanged;
  const AppHeader({
    super.key,
    required this.accent,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "PC",
          style: TextStyle(
            color: accent,
            fontSize: 42,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          "HARDWARE ANALYSER",
          style: TextStyle(
            letterSpacing: 2,
            color: Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: accent.withOpacity(.15),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: Icon(
              Icons.palette,
              color: accent,
              size: 18,
            ),
            onPressed: onThemeChanged,
          ),
        ),
      ]
    );
  }
}