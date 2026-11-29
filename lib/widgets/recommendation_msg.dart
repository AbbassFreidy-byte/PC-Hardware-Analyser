import 'package:flutter/material.dart';
import 'package:pc_analyser/services/build_diagnostic.dart';

class RecommendationMsg extends StatelessWidget {
  final Color card;
  final IconData icon;
  final String title;
  final String subtitle;
  final DiagnosticState level;

  const RecommendationMsg({
    super.key,
    required this.card,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.level,
  });

  Color get levelColor {
    switch (level) {
      case DiagnosticState.success:
        return Colors.green;

      case DiagnosticState.warning:
        return Colors.orange;

      case DiagnosticState.error:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// colored status bar
          Container(
            width: 5,
            height: 80,
            decoration: BoxDecoration(
              color: levelColor,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          const SizedBox(width: 15),

          Icon(
            icon,
            color: levelColor,
            size: 32,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: TextStyle(
                    color: levelColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}