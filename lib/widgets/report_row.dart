import 'package:flutter/material.dart';

import '../models/body_report.dart';
import '../theme/app_theme.dart';

class ReportRow extends StatelessWidget {
  const ReportRow({
    super.key,
    required this.report,
  });

  final BodyReport report;

  @override
  Widget build(BuildContext context) {
    final isProgress = report.isProgress;
    final badgeBg = isProgress ? AppColors.positiveSoft : AppColors.negativeSoft;
    final badgeFg = isProgress ? AppColors.positive : AppColors.negative;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: badgeBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isProgress
                  ? Icons.arrow_downward_rounded
                  : Icons.arrow_upward_rounded,
              size: 16,
              color: badgeFg,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(report.dateLabel, style: AppText.caption),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    Flexible(
                      flex: 3,
                      child: Wrap(
                        spacing: AppSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(report.formattedWeight, style: AppText.body),
                          Text(
                            report.formattedDelta,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: badgeFg,
                              fontFeatures: AppText.tabular,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      flex: 4,
                      child: Wrap(
                        spacing: AppSpacing.md,
                        runSpacing: 2,
                        alignment: WrapAlignment.end,
                        children: [
                          _MeasureChip(label: 'т', value: report.formattedWaist),
                          _MeasureChip(label: 'б', value: report.formattedHips),
                          _MeasureChip(label: 'н', value: report.formattedThigh),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MeasureChip extends StatelessWidget {
  const _MeasureChip({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: '$label ', style: AppText.bodyMuted),
          TextSpan(text: value, style: AppText.body),
        ],
      ),
      maxLines: 1,
    );
  }
}
