class BodyReport {
  const BodyReport({
    required this.id,
    required this.dateLabel,
    required this.weightKg,
    required this.deltaKg,
    required this.waistCm,
    required this.hipsCm,
    required this.thighCm,
  });

  final String id;
  final String dateLabel;
  final double weightKg;
  final double deltaKg;
  final double waistCm;
  final double hipsCm;
  final double thighCm;

  bool get isProgress => deltaKg <= 0;

  String get formattedWeight => formatRuNumber(weightKg);

  String get formattedDelta {
    final absVal = formatRuNumber(deltaKg.abs());
    if (deltaKg < 0) {
      return '-$absVal';
    }
    if (deltaKg > 0) {
      return '+$absVal';
    }
    return '0';
  }

  String get formattedWaist => formatRuNumber(waistCm);

  String get formattedHips => formatRuNumber(hipsCm);

  String get formattedThigh => formatRuNumber(thighCm);

  static String formatRuNumber(double value) {
    final text = value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(1);
    return text.replaceAll('.', ',');
  }

  static String formatReportsCount(int count) {
    final mod10 = count % 10;
    final mod100 = count % 100;
    if (mod10 == 1 && mod100 != 11) {
      return '$count отчёт';
    }
    if (mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14)) {
      return '$count отчёта';
    }
    return '$count отчётов';
  }
}
