import 'package:flutter/material.dart';

import '../data/mock_reports.dart';
import '../models/body_report.dart';
import '../theme/app_theme.dart';
import '../widgets/goals_card.dart';
import '../widgets/profile_menu_card.dart';
import '../widgets/reports_entry_card.dart';
import 'reports_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<BodyReport> _reports = List<BodyReport>.of(initialReports);

  Future<void> _openReports() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ReportsScreen(
          reports: _reports,
          onReportAdded: (newReport) {
            setState(() => _reports.insert(0, newReport));
          },
        ),
      ),
    );
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      ProfileMenuItem(
        icon: Icons.account_balance_wallet_outlined,
        title: 'Оплата продлений',
        onTap: () => _showSnack('Раздел оплаты продлений'),
      ),
      ProfileMenuItem(
        icon: Icons.phone_outlined,
        title: 'Подтвердить номер телефона',
        onTap: () => _showSnack('Код подтверждения отправлен по SMS'),
      ),
      ProfileMenuItem(
        icon: Icons.help_outline_rounded,
        title: 'Помощь',
        showChevron: false,
        onTap: () => _showSnack('Чат с поддержкой и куратором'),
      ),
      ProfileMenuItem(
        icon: Icons.logout_rounded,
        title: 'Выйти из аккаунта',
        showChevron: false,
        onTap: () => _showSnack('Выход из аккаунта (демо)'),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xl,
              ),
              children: [
                const Text(
                  mockUserName,
                  style: AppText.profileName,
                ),
                const SizedBox(height: AppSpacing.xl),
                GoalsCard(
                  onSetGoalsTap: () =>
                      _showSnack('Запрос куратору на настройку КБЖУ отправлен'),
                ),
                const SizedBox(height: AppSpacing.md),
                ReportsEntryCard(
                  reportsCount: _reports.length,
                  onTap: _openReports,
                ),
                const SizedBox(height: AppSpacing.md),
                ProfileMenuCard(items: menuItems),
                const SizedBox(height: AppSpacing.xl),
                const Text(
                  mockAppVersion,
                  style: AppText.caption,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
