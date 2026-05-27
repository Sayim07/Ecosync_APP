import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../widgets/header.dart';
import '../widgets/navigation.dart';
import 'dashboard_screen.dart';
import 'usage_screen.dart';
import 'automations_screen.dart';
import '../theme/colors.dart';
import '../theme/text_theme.dart';

class MainNavigationLayout extends StatelessWidget {
  const MainNavigationLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final activeIndex = appState.currentTabIndex;

    final List<Widget> screens = const [
      DashboardScreen(),
      UsageScreen(),
      AutomationsScreen(),
    ];

    return Scaffold(
      backgroundColor: EcoSyncColors.background,
      appBar: const EcoSyncHeader(),
      bottomNavigationBar: const EcoSyncNavigation(),
      body: Stack(
        children: [
          // Screen content
          IndexedStack(index: activeIndex, children: screens),

          // Floating Notification Alert Banner
          if (appState.showNotification)
            Positioned(
              top: 16,
              left: 24,
              right: 24,
              child: _buildFloatingBanner(
                context,
                message: appState.notificationMessage,
                icon: Icons.check_circle_outline,
                bgColor: EcoSyncColors.primary,
                textColor: EcoSyncColors.onPrimary,
              ),
            ),

          // Floating Savings Alert Banner
          if (appState.savingsToast)
            Positioned(
              top: 16,
              left: 24,
              right: 24,
              child: _buildFloatingBanner(
                context,
                message: appState.savingsToastMessage,
                icon: Icons.savings_outlined,
                bgColor: EcoSyncColors.secondary,
                textColor: EcoSyncColors.onSecondary,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFloatingBanner(
    BuildContext context, {
    required String message,
    required IconData icon,
    required Color bgColor,
    required Color textColor,
  }) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(9999),
          boxShadow: [
            BoxShadow(
              color: bgColor.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: textColor, size: 16),
            const SizedBox(width: 8),
            Text(
              message,
              style: EcoSyncTextTheme.titleSmall(
                color: textColor,
              ).copyWith(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
