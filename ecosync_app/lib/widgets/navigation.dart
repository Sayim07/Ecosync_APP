import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../theme/colors.dart';
import '../theme/text_theme.dart';

class EcoSyncNavigation extends StatelessWidget {
  const EcoSyncNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final activeIndex = appState.currentTabIndex;

    final navItems = [
      {
        'name': 'Dashboard',
        'icon': Icons.dashboard_outlined,
        'filledIcon': Icons.dashboard,
      },
      {
        'name': 'Usage',
        'icon': Icons.bar_chart_outlined,
        'filledIcon': Icons.bar_chart,
      },
      {
        'name': 'Automations',
        'icon': Icons.settings_input_component_outlined,
        'filledIcon': Icons.settings_input_component,
      },
      {
        'name': 'Settings',
        'icon': Icons.settings_outlined,
        'filledIcon': Icons.settings,
      },
    ];

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.only(
            top: 12,
            bottom: MediaQuery.of(context).padding.bottom + 12,
            left: 24,
            right: 24,
          ),
          decoration: BoxDecoration(
            color: EcoSyncColors.surface.withOpacity(0.9),
            border: Border(
              top: BorderSide(
                color: EcoSyncColors.outlineVariant.withOpacity(0.1),
                width: 1,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(navItems.length, (index) {
              final item = navItems[index];
              final isActive = activeIndex == index;

              return InkWell(
                onTap: () {
                  if (index < 3) {
                    appState.setTabIndex(index);
                  }
                },
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                child: AnimatedScale(
                  scale: isActive ? 1.05 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isActive
                            ? item['filledIcon'] as IconData
                            : item['icon'] as IconData,
                        color: isActive
                            ? EcoSyncColors.primary
                            : EcoSyncColors.outline.withOpacity(0.75),
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        (item['name'] as String).toUpperCase(),
                        style:
                            EcoSyncTextTheme.labelSmall(
                              color: isActive
                                  ? EcoSyncColors.primary
                                  : EcoSyncColors.outline.withOpacity(0.75),
                            ).copyWith(
                              fontSize: 10,
                              fontWeight: isActive
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                      ),
                      const SizedBox(height: 2),
                      AnimatedOpacity(
                        opacity: isActive ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: EcoSyncColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
