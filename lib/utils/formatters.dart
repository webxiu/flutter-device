class Formatters {
  static String formatBytes(double bytes, int decimals) {
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB"];
    final i = (bytes.log / 1024.log).floor();
    return "${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}";
  }

  static String formatTemperature(double celsius) {
    return "${celsius.toStringAsFixed(1)}°C";
  }

  static String formatSpeed(double mbps) {
    return "${mbps.toStringAsFixed(1)} Mbps";
  }

  static String formatPercentage(double value) {
    return "${value.toStringAsFixed(0)}%";
  }
}

extension NumExtension on num {
  double get log => math.log(this);
}