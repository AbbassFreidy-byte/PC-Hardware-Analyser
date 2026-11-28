class Cpu {
  final String name;
  final int score;
  final int watts;
  final String socket;
  final int cores;
  final int threads;
  final List<String> supportedChipsets;
  const Cpu({
    required this.name,
    required this.score,
    required this.watts,
    required this.socket,
    required this.cores,
    required this.threads,
    required this.supportedChipsets
  });
}