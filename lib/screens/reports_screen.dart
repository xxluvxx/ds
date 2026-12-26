import 'package:flutter/material.dart';

import '../data/mock_reports.dart';
import '../models/body_report.dart';
import '../theme/app_theme.dart';
import '../widgets/add_report_sheet.dart';
import '../widgets/orange_button.dart';
import '../widgets/report_row.dart';
import '../widgets/result_summary_card.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({
    super.key,
    required this.reports,
    required this.onReportAdded,
  });

  final List<BodyReport> reports;
  final ValueChanged<BodyReport> onReportAdded;

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  double get _totalDeltaKg {
    if (widget.reports.isEmpty) {
      return 0;
    }
    return widget.reports.first.weightKg - mockBaseWeightKg;
  }

  Future<void> _openAddReport() async {
    final lastReport = widget.reports.isNotEmpty
        ? widget.reports.first
        : const BodyReport(
            id: 'default',
            dateLabel: 'Сегодня',
            weightKg: mockBaseWeightKg,
            deltaKg: 0,
            waistCm: 80,
            hipsCm: 98,
            thighCm: 62,
          );

    final created = await showModalBottomSheet<BodyReport>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadii.card),
        ),
      ),
      builder: (_) => AddReportSheet(lastReport: lastReport),
    );

    if (created != null && mounted) {
      setState(() => widget.onReportAdded(created));
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('Добавлен отчёт за ${created.dateLabel}')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final reports = widget.reports;

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 64,
        leading: Center(
          child: Material(
            color: AppColors.surfaceSubtle,
            borderRadius: BorderRadius.circular(AppRadii.iconBox),
            child: InkWell(
              onTap: () => Navigator.of(context).pop(),
              borderRadius: BorderRadius.circular(AppRadii.iconBox),
              child: const SizedBox(
                width: 36,
                height: 36,
                child: Icon(
                  Icons.chevron_left_rounded,
                  size: 22,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ),
        title: const Text('Мои отчёты'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                    children: [
                      ResultSummaryCard(totalDeltaKg: _totalDeltaKg),
                      const SizedBox(height: AppSpacing.md),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(AppRadii.card),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            for (int i = 0; i < reports.length; i++) ...[
                              ReportRow(report: reports[i]),
                              if (i < reports.length - 1)
                                const Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: AppColors.border,
                                  indent: 62,
                                  endIndent: AppSpacing.lg,
                                ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: OrangeButton(
                    label: 'Добавить отчёт',
                    onPressed: _openAddReport,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
