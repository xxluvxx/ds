import 'package:flutter/material.dart';

import '../models/body_report.dart';
import '../theme/app_theme.dart';

class ResultSummaryCard extends StatelessWidget {
  const ResultSummaryCard({
    super.key,
    required this.totalDeltaKg,
  });

  final double totalDeltaKg;

  @override
  Widget build(BuildContext context) {
    final isProgress = totalDeltaKg <= 0;
    final prefix = totalDeltaKg < 0
        ? '-'
        : totalDeltaKg > 0
            ? '+'
            : '';
    final formatted =
        '$prefix${BodyReport.formatRuNumber(totalDeltaKg.abs())} кг';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Результат за всё время',
                  style: AppText.summaryLabel,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  formatted,
                  style: AppText.summaryValue.copyWith(
                    color:
                        isProgress ? AppColors.positive : AppColors.negative,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.orangeSoft,
              borderRadius: BorderRadius.circular(AppRadii.control),
            ),
            child: Icon(
              isProgress
                  ? Icons.emoji_events_outlined
                  : Icons.trending_up_rounded,
              size: 22,
              color: AppColors.orangeEnd,
            ),
          ),
        ],
      ),
    );
  }
}
