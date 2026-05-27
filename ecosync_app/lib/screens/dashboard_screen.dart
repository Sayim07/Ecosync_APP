import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../theme/colors.dart';
import '../theme/text_theme.dart';
import '../widgets/luminous_dial.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final activeCount = [
      appState.hvacActive,
      appState.evActive,
      appState.sprinklerActive,
    ].where((x) => x).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Centerpiece Dial
          Center(
            child: Column(
              children: [
                const LuminousDial(),
                const SizedBox(height: 24),
                // Stats Metadata Asymmetry
                SizedBox(
                  width: 320,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ENERGY EFFICIENCY',
                              style: EcoSyncTextTheme.labelSmall(
                                color: EcoSyncColors.outline,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  '88%',
                                  style: EcoSyncTextTheme.headlineMedium(
                                    color: EcoSyncColors.primary,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.trending_up,
                                  color: EcoSyncColors.primary,
                                  size: 18,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'RESOURCE HEALTH',
                              style: EcoSyncTextTheme.labelSmall(
                                color: EcoSyncColors.outline,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              (appState.hvacActive && appState.evActive)
                                  ? 'Optimal'
                                  : 'Conserving',
                              style: EcoSyncTextTheme.headlineMedium(
                                color: EcoSyncColors.onSurface,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // Active Appliances Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Active Appliances',
                    style: EcoSyncTextTheme.headlineSmall(
                      color: EcoSyncColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$activeCount systems drawing resources',
                    style: EcoSyncTextTheme.bodySmall(
                      color: EcoSyncColors.outline,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: appState.activateAll,
                child: Text(
                  'Activate All',
                  style: EcoSyncTextTheme.titleSmall(
                    color: EcoSyncColors.primary,
                  ).copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Horizontal Appliance Scroll List
          SizedBox(
            height: 180,
            child: ListView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              children: [
                // HVAC
                _buildApplianceCard(
                  context,
                  title: 'HVAC',
                  value: '${appState.hvacDraw} kW',
                  isActive: appState.hvacActive,
                  progress: appState.hvacActive ? 0.66 : 0.0,
                  onChanged: appState.setHvacActive,
                  icon: Icons.ac_unit_outlined,
                  activeColor: EcoSyncColors.primary,
                  isRotating: appState.hvacActive,
                ),
                const SizedBox(width: 16),
                // EV Charger
                _buildApplianceCard(
                  context,
                  title: 'EV Charger',
                  value: '${appState.evDraw} kW',
                  isActive: appState.evActive,
                  progress: appState.evActive ? 0.85 : 0.0,
                  onChanged: appState.setEvActive,
                  icon: Icons.ev_station_outlined,
                  activeColor: EcoSyncColors.primary,
                ),
                const SizedBox(width: 16),
                // Smart Sprinkler
                _buildApplianceCard(
                  context,
                  title: 'Smart Sprinkler',
                  value: appState.waterFlow,
                  isActive: appState.sprinklerActive,
                  progress: appState.sprinklerActive ? 0.80 : 0.0,
                  onChanged: appState.setSprinklerActive,
                  icon: Icons.shower_outlined,
                  activeColor: EcoSyncColors.secondary,
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Bento Grid Insights
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 600;

              Widget peakSavingCard = Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: EcoSyncColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: EcoSyncColors.outlineVariant.withOpacity(0.1),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: EcoSyncColors.onSurface.withOpacity(0.02),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      right: -32,
                      bottom: -32,
                      child: Icon(
                        Icons.bolt_outlined,
                        size: 160,
                        color: EcoSyncColors.primary.withOpacity(0.04),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Peak Saving Window',
                              style: EcoSyncTextTheme.titleMedium(
                                color: EcoSyncColors.onSurface,
                              ).copyWith(fontSize: 18),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: 240,
                              child: Text(
                                appState.isScheduled
                                    ? 'Charging scheduled for off-peak hours (11 PM - 5 AM). Dynamic saver active.'
                                    : 'Lower rates available between 11 PM and 5 AM. Schedule your EV charge now.',
                                style: EcoSyncTextTheme.bodySmall(
                                  color: EcoSyncColors.outline,
                                ).copyWith(height: 1.4),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: EcoSyncColors.primary,
                            foregroundColor: EcoSyncColors.onPrimary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          onPressed: appState.toggleSchedule,
                          child: Text(
                            appState.isScheduled
                                ? 'Cancel Schedule'
                                : 'Schedule Now',
                            style: EcoSyncTextTheme.titleSmall(
                              color: EcoSyncColors.onPrimary,
                            ).copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );

              Widget leakAlertCard = Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: EcoSyncColors.secondary,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: EcoSyncColors.secondary.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.water_drop_outlined,
                          color: EcoSyncColors.onSecondary,
                          size: 30,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Water Leak Alert',
                          style: EcoSyncTextTheme.titleMedium(
                            color: EcoSyncColors.onSecondary,
                          ).copyWith(fontSize: 18),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'No abnormal flow detected in the main line today.',
                          style: EcoSyncTextTheme.bodySmall(
                            color: EcoSyncColors.onSecondary.withOpacity(0.85),
                          ).copyWith(height: 1.4),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Secure',
                      style: EcoSyncTextTheme.headlineSmall(
                        color: EcoSyncColors.onSecondary,
                      ).copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              );

              if (isWide) {
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(flex: 2, child: peakSavingCard),
                      const SizedBox(width: 16),
                      Expanded(flex: 1, child: leakAlertCard),
                    ],
                  ),
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    peakSavingCard,
                    const SizedBox(height: 16),
                    leakAlertCard,
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildApplianceCard(
    BuildContext context, {
    required String title,
    required String value,
    required bool isActive,
    required double progress,
    required void Function(bool) onChanged,
    required IconData icon,
    required Color activeColor,
    bool isRotating = false,
  }) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: EcoSyncColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: EcoSyncColors.onSurface.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isActive
                      ? activeColor.withOpacity(0.1)
                      : EcoSyncColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: isRotating
                    ? RotatingIcon(
                        icon: icon,
                        isRotating: true,
                        color: activeColor,
                      )
                    : Icon(
                        icon,
                        color: isActive ? activeColor : EcoSyncColors.outline,
                        size: 24,
                      ),
              ),
              Switch.adaptive(
                value: isActive,
                activeColor: activeColor,
                activeTrackColor: activeColor.withOpacity(0.2),
                inactiveThumbColor: EcoSyncColors.outline,
                inactiveTrackColor: EcoSyncColors.surfaceContainerHighest,
                onChanged: onChanged,
              ),
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: EcoSyncTextTheme.titleMedium(color: EcoSyncColors.onSurface),
          ),
          const SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title == 'Smart Sprinkler'
                          ? 'Water Flow'
                          : 'Current Draw',
                      style: EcoSyncTextTheme.bodySmall(
                        color: EcoSyncColors.outline,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    value,
                    style: EcoSyncTextTheme.titleSmall(
                      color: EcoSyncColors.onSurface,
                    ).copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: EcoSyncColors.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(activeColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RotatingIcon extends StatefulWidget {
  final IconData icon;
  final bool isRotating;
  final Color color;
  final double size;

  const RotatingIcon({
    super.key,
    required this.icon,
    required this.isRotating,
    required this.color,
    this.size = 24,
  });

  @override
  State<RotatingIcon> createState() => _RotatingIconState();
}

class _RotatingIconState extends State<RotatingIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );
    if (widget.isRotating) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant RotatingIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRotating != oldWidget.isRotating) {
      if (widget.isRotating) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Icon(widget.icon, color: widget.color, size: widget.size),
    );
  }
}
