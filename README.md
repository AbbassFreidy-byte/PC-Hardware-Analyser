PC Hardware Analyzer
A Flutter application that helps users analyze and validate custom PC builds. The app provides hardware compatibility checks, performance scoring, bottleneck analysis, cooling recommendations, and PSU estimations through an modern interface.

Features
🖥️ Hardware selection for:

CPU
GPU
Motherboard
RAM
📊 Performance Score Calculator

Estimates overall system performance based on component benchmarks.
⚡ Power Supply Recommendation

Calculates estimated power consumption.
Suggests an appropriate PSU wattage.
🔍 Compatibility Analyzer

Verifies CPU and motherboard socket compatibility.
Checks motherboard chipset support.
Validates RAM type compatibility.
🎮 Bottleneck Detection

Identifies CPU bottlenecks.
Identifies GPU bottlenecks.
Detects balanced configurations.
🌡️ Cooling Optimizer

Simulates CPU and GPU temperatures.
Generates cooling recommendations.
🎨 Dynamic Themes

Multiple color themes available.
Instantly switch themes from the application header.
Technologies Used
Flutter
Dart
Material Design
Project Structure
lib/
├── constants/
│   ├── hardware_data.dart
│
├── models/
│   ├── cpu.dart
│   ├── gpu.dart
│   ├── motherboard.dart
│   ├── ram.dart
│
├── services/
│   ├── hardware_calculator.dart
│   └── diagnostic_service.dart
│   └── build_diagnostic.dart
├── widgets/
│   ├── app_header.dart
│   ├── score_card.dart
|   ├── expension_section.dart
|   ├── hardware_dropdown.dart
│   ├── info_card.dart
|   ├── result_tile.dart
│   ├── recommendation_msg.dart
│   └── ToolsSections/
│       ├── hardware_analyzer_widget.dart
│       ├── bottleneck_widget.dart
│       └── cooling_widget.dart
│
└── main.dart
