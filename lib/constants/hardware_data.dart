import '../models/cpu.dart';
import '../models/gpu.dart';
import '../models/motherboard.dart';
import '../models/ram.dart';

class HardwareData {
  static const cpus = [
    Cpu(
      name: "i3-10100F",
      score: 25,
      watts: 65,
      socket: "LGA1200",
      cores: 4,
      threads: 8,
      supportedChipsets: ['H410', 'B460', 'H470', 'Z490', 'H510', 'B560', 'H570', 'Z590'],
    ),

    Cpu(
      name: "Ryzen 5 5600X",
      score: 25,
      watts: 65,
      socket: "AM4",
      cores: 6,
      threads: 12,
      supportedChipsets: ['B450', 'A520', 'B550', 'X570'],
    ),

    Cpu(
      name: "Ryzen 7 7800X3D",
      score: 85,
      watts: 120,
      socket: "AM5",
      cores: 8,
      threads: 16,
      supportedChipsets: [
        'A620',
        'B650',
        'B650E',
        'X670',
        'X670E',
        'X870',
        'X870E',
      ],
    ),

    Cpu(
      name: "Intel i5-13600K",
      score: 75,
      watts: 125,
      socket: "LGA1700",
      cores: 14,
      threads: 20,
      supportedChipsets: ['B660', 'B760', 'Z690', 'Z790'],
    ),
  ];

  static const gpuData = [
    Gpu(name: "RTX 5090", score: 100, watts: 575, vram: 32),
    Gpu(name: "RX 9070 XT", score: 95, watts: 300, vram: 16),
    Gpu(name: "RTX 2060", score: 70, watts: 180, vram: 12),
    Gpu(name: "GTX 1030", score: 35, watts: 30, vram: 2),
    Gpu(name: "GT 730", score: 15, watts: 49, vram: 2),
  ];

  static const motherboards = [
    Motherboard(name: "H410", socket: "LGA1200", ramType: "DDR4", maxRam: 64),

    Motherboard(name: "B550", socket: "AM4", ramType: "DDR4", maxRam: 128),

    Motherboard(name: "B650", socket: "AM5", ramType: "DDR5", maxRam: 192),

    Motherboard(name: "Z790", socket: "LGA1700", ramType: "DDR5", maxRam: 192),
  ];

  static const ramOptions = [
    Ram(type: "DDR3", size: 16, maxSpeed: 2133, watts: 5),

    Ram(type: "DDR4", size: 64, maxSpeed: 3200, watts: 4),

    Ram(type: "DDR5", size: 512, maxSpeed: 8000, watts: 3),
  ];
}
