import 'package:flutter/material.dart';
import '../expansion_section.dart';
import '../result_tile.dart';
class BottleneckWidget extends StatelessWidget {
  const new({
    super.key,
    required this.card,
    required this.accent,
    required this.bottleneck,
  });

  final Color card;
  final Color accent;
  final double bottleneck;

  @override
  Widget build(BuildContext context) {
    return ExpansionSection(card: card, accent: accent, title: "Bottleneck Analyzer", icon: Icons.analytics, body: Column(
      children: [
        ResultTile(accent: accent, title: "Bottleneck %", value: "${bottleneck.toStringAsFixed(1)}%"),
        ResultTile(accent: accent, title: "Status", value: bottleneck < 10
            ? "Excellent Match"
            : "Upgrade Recommended"),
      ],
    ));
  }
}