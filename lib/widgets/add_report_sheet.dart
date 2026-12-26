import 'package:flutter/material.dart';

import '../models/body_report.dart';
import '../theme/app_theme.dart';
import 'orange_button.dart';

class AddReportSheet extends StatefulWidget {
  const AddReportSheet({
    super.key,
    required this.lastReport,
  });

  final BodyReport lastReport;

  @override
  State<AddReportSheet> createState() => _AddReportSheetState();
}

class _AddReportSheetState extends State<AddReportSheet> {
  late final TextEditingController _dateController;
  late final TextEditingController _weightController;
  late final TextEditingController _waistController;
  late final TextEditingController _hipsController;
  late final TextEditingController _thighController;

  @override
  void initState() {
    super.initState();
    _dateController = TextEditingController(text: '27 мая');
    _weightController = TextEditingController(
      text: BodyReport.formatRuNumber(widget.lastReport.weightKg - 0.5),
    );
    _waistController = TextEditingController(
      text: widget.lastReport.formattedWaist,
    );
    _hipsController = TextEditingController(
      text: widget.lastReport.formattedHips,
    );
    _thighController = TextEditingController(
      text: widget.lastReport.formattedThigh,
    );
  }

  @override
  void dispose() {
    _dateController.dispose();
    _weightController.dispose();
    _waistController.dispose();
    _hipsController.dispose();
    _thighController.dispose();
    super.dispose();
  }

  double _parseDouble(TextEditingController c, double fallback) {
    final normalized = c.text.trim().replaceAll(',', '.');
    return double.tryParse(normalized) ?? fallback;
  }

  void _save() {
    final weight = _parseDouble(_weightController, widget.lastReport.weightKg);
    final waist = _parseDouble(_waistController, widget.lastReport.waistCm);
    final hips = _parseDouble(_hipsController, widget.lastReport.hipsCm);
    final thigh = _parseDouble(_thighController, widget.lastReport.thighCm);
    final date = _dateController.text.trim().isEmpty
        ? 'Сегодня'
        : _dateController.text.trim();

    final delta = double.parse(
      (weight - widget.lastReport.weightKg).toStringAsFixed(1),
    );

    final report = BodyReport(
      id: 'r-${DateTime.now().millisecondsSinceEpoch}',
      dateLabel: date,
      weightKg: weight,
      deltaKg: delta,
      waistCm: waist,
      hipsCm: hips,
      thighCm: thigh,
    );
    Navigator.of(context).pop(report);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Новый отчёт', style: AppText.screenTitle),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: _SheetInput(
                  label: 'Дата',
                  controller: _dateController,
                  isNumber: false,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _SheetInput(
                  label: 'Вес, кг',
                  controller: _weightController,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _SheetInput(
                  label: 'Талия (т)',
                  controller: _waistController,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _SheetInput(
                  label: 'Бёдра (б)',
                  controller: _hipsController,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _SheetInput(
                  label: 'Нога (н)',
                  controller: _thighController,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          OrangeButton(label: 'Сохранить отчёт', onPressed: _save),
        ],
      ),
    );
  }
}

class _SheetInput extends StatelessWidget {
  const _SheetInput({
    required this.label,
    required this.controller,
    this.isNumber = true,
  });

  final String label;
  final TextEditingController controller;
  final bool isNumber;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: isNumber
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      style: AppText.body,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppText.caption,
        isDense: true,
        filled: true,
        fillColor: AppColors.surfaceSubtle,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.control),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
