import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'contour_painter.dart';

class GoalsCard extends StatelessWidget {
  const GoalsCard({
    super.key,
    required this.onSetGoalsTap,
  });

  final VoidCallback onSetGoalsTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.orangeStart, AppColors.orangeEnd],
          ),
        ),
        child: CustomPaint(
          painter: const ContourPainter(),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Цели',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.surface,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                const Text(
                  'Уточните свою суточную норму КБЖУ с куратором курса.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Color(0xF0FFFFFF),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton(
                  onPressed: onSetGoalsTap,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.orangeDark,
                    foregroundColor: AppColors.surface,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                      vertical: AppSpacing.md,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadii.control),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Задать цели'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
