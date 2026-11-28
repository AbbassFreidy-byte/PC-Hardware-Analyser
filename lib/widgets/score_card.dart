import 'package:flutter/material.dart';

class ScoreCard extends StatelessWidget {
  const new({
    super.key,
    required this.card,
    required this.score,
    required this.accent,
  });

  final Color card;
  final int score;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                const Text(
                  "ESTIMATED PC SCORE",
                  style: TextStyle(
                    color: Colors.grey,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  "$score",
                  style: const TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text("/100"),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(.15),
                    borderRadius:
                    BorderRadius.circular(8),
                  ),
                  child: Text(
                    score > 85
                        ? "Excellent Performance"
                        : score > 60
                        ? "Good Performance"
                        : "Waiting Input",
                    style: TextStyle(
                      color: accent,
                    ),
                  ),
                )
              ],
            ),
          ),

          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 110,
                height: 110,
                child: CircularProgressIndicator(
                  strokeWidth: 10,
                  value: score / 100,
                  color: accent,
                  backgroundColor: Colors.white12,
                ),
              ),
              Text(
                "$score",
                style: TextStyle(
                  color: accent,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}