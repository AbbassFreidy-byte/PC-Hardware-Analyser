import 'package:flutter/material.dart';

import '../models/cpu.dart';
import '../models/gpu.dart';
import '../models/motherboard.dart';
import '../models/ram.dart';
import './build_diagnostic.dart';

class DiagnosticService {

  static BuildDiagnostic getDiagnostic({
    required Cpu? cpu,
    required Motherboard? motherboard,
    required Ram? ram,
    required Gpu? gpu
  }) {
    if (cpu == null || motherboard == null || ram == null) {
      return const BuildDiagnostic(
        title: "Incomplete Build",
        message: "Select all components.",
        icon: Icons.info,
        level: DiagnosticState.warning,
      );
    }
    if (cpu.socket != motherboard.socket) {
      return const BuildDiagnostic(
        title: "CPU Compatibility Error",
        message: "Selected CPU is not compatible with this motherboard.",
        icon: Icons.error,
        level: DiagnosticState.error,
      );
    }

    if (!cpu.supportedChipsets.contains(motherboard.name)) {
      return const BuildDiagnostic(
        title: "Unsupported Chipset Error",
        message: "Selected CPU is not compatible with this motherboard chipset.",
        icon: Icons.error,
        level: DiagnosticState.error,
      );
    }

    if (motherboard.ramType != ram.type) {
      return const BuildDiagnostic(
        title: "RAM Compatibility Error",
        message: "Selected RAM type is not supported by the motherboard.",
        icon: Icons.memory,
        level: DiagnosticState.error,
      );
    }

    return const BuildDiagnostic(
      title: "Build Looks Good",
      message: "All selected components appear compatible.",
      icon: Icons.check_circle,
      level: DiagnosticState.success,
    );
  }
}
