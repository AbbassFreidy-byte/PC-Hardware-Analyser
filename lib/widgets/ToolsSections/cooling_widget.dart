import 'package:flutter/material.dart';

import '../expansion_section.dart';
import '../result_tile.dart';

class CoolingOptimizerWidget extends StatelessWidget {
  final Color card;
  final Color accent;

  final double cpuTemp;
  final double gpuTemp;

  final String coolingStatus;

  final ValueChanged<double> onCpuTempChanged;
  final ValueChanged<double> onGpuTempChanged;

  const CoolingOptimizerWidget({
    super.key,
    required this.card,
    required this.accent,
    required this.cpuTemp,
    required this.gpuTemp,
    required this.coolingStatus,
    required this.onCpuTempChanged,
    required this.onGpuTempChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionSection(
      card: card,
      accent: accent,
      title: "Cooling Optimizer",
      icon: Icons.thermostat,
      body: Column(
        children: [
          Slider(
            min: 20,
            max: 100,
            value: cpuTemp,
            activeColor: accent,
            onChanged: onCpuTempChanged,
          ),

          Text(
            "CPU Temp ${cpuTemp.toStringAsFixed(0)}°C",
          ),

          Slider(
            min: 20,
            max: 100,
            value: gpuTemp,
            activeColor: accent,
            onChanged: onGpuTempChanged,
          ),

          Text(
            "GPU Temp ${gpuTemp.toStringAsFixed(0)}°C",
          ),

          const SizedBox(height: 10),

          ResultTile(
            accent: accent,
            title: "Cooling Status",
            value: coolingStatus,
          ),
        ],
      ),
    );
  }
}