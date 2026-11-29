import 'package:flutter/material.dart';

enum DiagnosticState {
  success,
  warning,
  error,
}

class BuildDiagnostic {
  final String title;
  final String message;
  final IconData icon;
  final DiagnosticState level;

  const BuildDiagnostic({
    required this.title,
    required this.message,
    required this.icon,
    required this.level,
  });
}