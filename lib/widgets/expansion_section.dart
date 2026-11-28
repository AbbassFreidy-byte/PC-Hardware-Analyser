import 'package:flutter/material.dart';

class ExpansionSection extends StatelessWidget {
  const new({
    super.key,
    required this.card,
    required this.accent,
    required this.title,
    required this.icon,
    required this.body,
  });

  final Color card;
  final Color accent;
  final String title;
  final IconData icon;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ExpansionTile(
        iconColor: accent,
        collapsedIconColor: accent,
        title: Row(
          children: [
            Icon(icon, color: accent),
            const SizedBox(width: 12),
            Text(title),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(18),
            child: body,
          )
        ],
      ),
    );
  }
}