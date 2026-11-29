import '../models/cpu.dart';
import '../models/gpu.dart';
import '../models/ram.dart';
import '../models/motherboard.dart';

class HardwareCalculator {
  static int calculateScore(Cpu? selectedCpu, Gpu? selectedGpu) {
    if (selectedCpu == null || selectedGpu == null) {
      return 0;
    }

    return ((selectedCpu.score + selectedGpu.score) / 2).round();
  }

  static double calculateBottleneck(Cpu? selectedCpu, Gpu? selectedGpu) {
    if (selectedCpu == null || selectedGpu == null) {
      return 0;
    }

    return (selectedCpu.score - selectedGpu.score).abs().toDouble();
  }

  static String calculateCoolingStatus(
      double cpuTemp,
      double gpuTemp,
      ) {

    if (cpuTemp >= 90) {
      return "CPU Overheating";
    }

    if (gpuTemp >= 90) {
      return "GPU Overheating";
    }

    if (cpuTemp >= 80 || gpuTemp >= 80) {
      return "Temperatures Elevated";
    }

    if (cpuTemp <= 65 && gpuTemp <= 65) {
      return "Excellent";
    }

    return "Good";
  }

  static int calculateWatts(Cpu? selectedCpu, Gpu? selectedGpu , Ram? selectedRam) {
    if (selectedCpu == null || selectedGpu == null || selectedRam == null) {
      return 0;
    }

    return selectedCpu.watts + selectedGpu.watts + selectedRam.watts;
  }

  static int recommendedPSU(int estimatedPower) {
    if (estimatedPower == 0) return 0;
    estimatedPower = (estimatedPower * 1.3).ceil();
    const psuSizes = [
      250,
      350,
      450,
      550,
      650,
      750,
      850,
      1000,
      1200,
      1600,
    ];
    for (final size in psuSizes) {
      if (estimatedPower <= size) {
        return size;
      }
    }
    return psuSizes.last;
  }
}
