import 'package:flutter/material.dart';
import 'package:implement_test_mobile_app/constants/hardware_data.dart';

import '../../models/cpu.dart';
import '../../models/gpu.dart';
import '../../models/motherboard.dart';
import '../../models/ram.dart';

import '../hardware_dropdown.dart';
import '../result_tile.dart';
import '../expansion_section.dart';

class HardwareAnalyzerWidget extends StatelessWidget {
  final Color card;
  final Color accent;

  final Cpu? selectedCpu;
  final Gpu? selectedGpu;
  final Motherboard? selectedMotherboard;
  final Ram? selectedRam;

  final List<Cpu> cpuOptions;
  final List<Gpu> gpuOptions;
  final List<Motherboard> motherboards;
  final List<Ram> ramOptions;

  final int estimatedWatts;
  final int recommendedWatts;
  final ValueChanged<Cpu?> onCpuChanged;
  final ValueChanged<Gpu?> onGpuChanged;
  final ValueChanged<Motherboard?> onMotherboardChanged;
  final ValueChanged<Ram?> onRamChanged;

  const HardwareAnalyzerWidget({
    super.key,
    required this.card,
    required this.accent,
    required this.selectedCpu,
    required this.selectedGpu,
    required this.selectedMotherboard,
    required this.selectedRam,
    required this.cpuOptions,
    required this.gpuOptions,
    required this.motherboards,
    required this.ramOptions,
    required this.estimatedWatts,
    required this.recommendedWatts,
    required this.onCpuChanged,
    required this.onGpuChanged,
    required this.onMotherboardChanged,
    required this.onRamChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionSection(
      card: card,
      accent: accent,
      title: "Hardware Analyzer",
      icon: Icons.computer,
      body: Column(
        children: [

          HardwareDropdown<Cpu>(
            label: "CPU",
            value: selectedCpu,
            items: HardwareData.cpus,
            itemLabel: (cpu) => cpu.name,
            onChanged: onCpuChanged,
          ),

          HardwareDropdown<Gpu>(
            label: "GPU",
            value: selectedGpu,
            items: HardwareData.gpuData,
            itemLabel: (gpu) => gpu.name,
            onChanged: onGpuChanged,
          ),

          HardwareDropdown<Motherboard>(
            label: "Motherboard",
            value: selectedMotherboard,
            items: HardwareData.motherboards,
            itemLabel: (board) => board.name,
            onChanged: onMotherboardChanged,
          ),

          HardwareDropdown<Ram>(
            label: "RAM",
            value: selectedRam,
            items: HardwareData.ramOptions,
            itemLabel: (rams) => "${rams.size}GB ${rams.type}",
            onChanged: onRamChanged,
          ),

          const SizedBox(height: 15),

          ResultTile(
            accent: accent,
            title: "Estimated Wattage",
            value: "$estimatedWatts W",
          ),
          ResultTile(
            accent: accent,
            title: "Recommended Wattage",
            value: "$recommendedWatts W",
          ),
        ],
      ),
    );
  }
}