import 'package:flutter/material.dart';
import 'package:pc_analyser/services/diagnostic_service.dart';

import './widgets/app_header.dart';
import './widgets/info_card.dart';
import './widgets/score_card.dart';
import 'services/hardware_calculator.dart';
import './widgets/ToolsSections/hardware_analyzer_widget.dart';
import './widgets/ToolsSections/bottleneck_widget.dart';
import './widgets/ToolsSections/cooling_widget.dart';
import './constants/hardware_data.dart';
import './theme/app_themes.dart';
import './models/cpu.dart';
import './models/gpu.dart';
import './models/ram.dart';
import './models/motherboard.dart';
import './widgets/recommendation_msg.dart';
import './services/build_diagnostic.dart';

void main() {
  runApp(const HardwareAnalyserApp());
}

class HardwareAnalyserApp extends StatelessWidget {
  const HardwareAnalyserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PC Hardware Analyser',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF030B10),
        fontFamily: "Roboto",
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentThemeIndex = 0;

  Color get accent => ThemeManager.getTheme(currentThemeIndex).accent;
  Color get card => ThemeManager.getTheme(currentThemeIndex).card;
  Color get background => ThemeManager.getTheme(currentThemeIndex).background;

  void changeTheme() {
    setState(() {
      currentThemeIndex = (currentThemeIndex + 1) % ThemeManager.themeSize();
    });
  }

  Cpu? selectedCpu;
  Gpu? selectedGpu;
  Motherboard? selectedMotherboard;
  Ram? selectedRam;

  double cpuTemp = 60;
  double gpuTemp = 60;

  int get score => HardwareCalculator.calculateScore(selectedCpu, selectedGpu);

  double get bottleneck =>
      HardwareCalculator.calculateBottleneck(selectedCpu, selectedGpu);

  String get coolingStatus =>
      HardwareCalculator.calculateCoolingStatus(cpuTemp, gpuTemp);

  int get estimatedWatts =>
      HardwareCalculator.calculateWatts(selectedCpu, selectedGpu, selectedRam);

  int get recommendedPSU => HardwareCalculator.recommendedPSU(estimatedWatts);

  BuildDiagnostic get diagnostic => DiagnosticService.getDiagnostic(
    cpu: selectedCpu,
    gpu: selectedGpu,
    motherboard: selectedMotherboard,
    ram: selectedRam,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              AppHeader(accent: accent, onThemeChanged: changeTheme),

              const SizedBox(height: 35),
              const Text(
                "System overview",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              /// SCORE CARD
              ScoreCard(card: card, score: score, accent: accent),

              const SizedBox(height: 20),

              /// CPU/GPU
              Row(
                children: [
                  Expanded(
                    child: InfoCard(
                      card: card,
                      accent: accent,
                      icon: Icons.memory,
                      title: "CPU",
                      subtitle: selectedCpu?.name ?? "Choose Your CPU",
                    ),
                  ),

                  const SizedBox(width: 15),
                  Expanded(
                    child: InfoCard(
                      card: card,
                      accent: accent,
                      icon: Icons.developer_board,
                      title: "Motherboard",
                      subtitle:
                          selectedMotherboard?.name ??
                          "Choose Your Motherboard",
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: InfoCard(
                      card: card,
                      accent: accent,
                      icon: Icons.developer_board,
                      title: "RAM",
                      subtitle: selectedRam?.type ?? "Choose Your Ram Type",
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: InfoCard(
                      card: card,
                      accent: accent,
                      icon: Icons.videogame_asset,
                      title: "GPU",
                      subtitle: selectedGpu?.name ?? "Choose Your GPU",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              RecommendationMsg(
                card: card,
                icon: diagnostic.icon,
                title: diagnostic.title,
                subtitle: diagnostic.message,
                level: diagnostic.level
              ),
              const SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Tune your performance",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
                  ),
                  Text("3 TOOLS", style: TextStyle(color: Colors.grey)),
                ],
              ),

              const SizedBox(height: 20),

              /// HARDWARE ANALYZER
              HardwareAnalyzerWidget(
                card: card,
                accent: accent,

                selectedCpu: selectedCpu,
                selectedGpu: selectedGpu,
                selectedMotherboard: selectedMotherboard,
                selectedRam: selectedRam,

                cpuOptions: HardwareData.cpus,
                gpuOptions: HardwareData.gpuData,
                motherboards: HardwareData.motherboards,
                ramOptions: HardwareData.ramOptions,

                estimatedWatts: estimatedWatts,
                recommendedWatts: recommendedPSU,

                onCpuChanged: (cpu) {
                  setState(() {
                    selectedCpu = cpu;
                  });
                },

                onGpuChanged: (gpu) {
                  setState(() {
                    selectedGpu = gpu;
                  });
                },

                onMotherboardChanged: (board) {
                  setState(() {
                    selectedMotherboard = board;
                  });
                },

                onRamChanged: (ram) {
                  setState(() {
                    selectedRam = ram;
                  });
                },
              ),

              const SizedBox(height: 15),

              /// BOTTLENECK
              BottleneckWidget(
                card: card,
                accent: accent,
                bottleneck: bottleneck,
              ),

              const SizedBox(height: 15),

              /// COOLING
              CoolingOptimizerWidget(
                card: card,
                accent: accent,
                cpuTemp: cpuTemp,
                gpuTemp: gpuTemp,
                coolingStatus: coolingStatus,
                onCpuTempChanged: (v) {
                  setState(() {
                    cpuTemp = v;
                  });
                },
                onGpuTempChanged: (v) {
                  setState(() {
                    gpuTemp = v;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
