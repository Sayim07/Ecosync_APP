import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../theme/colors.dart';
import '../theme/text_theme.dart';

class UsageScreen extends StatelessWidget {
  const UsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final activeData = appState.activeDayData;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Summary Section (Responsive layout)
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 600;

              Widget heroInsightCard = Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: EcoSyncColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: EcoSyncColors.primaryFixed.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Weekly Insight',
                        style: EcoSyncTextTheme.labelSmall(
                          color: EcoSyncColors.primary,
                        ).copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 16),
                    RichText(
                      text: TextSpan(
                        style: EcoSyncTextTheme.headlineMedium(
                          color: EcoSyncColors.onSurface,
                        ).copyWith(fontSize: 28, height: 1.3),
                        children: const [
                          TextSpan(text: 'Your efficiency rose by '),
                          TextSpan(
                            text: '12%',
                            style: TextStyle(color: EcoSyncColors.primary),
                          ),
                          TextSpan(text: ' since last Monday.'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Avg. Daily Energy',
                              style: EcoSyncTextTheme.bodySmall(
                                color: EcoSyncColors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '14.2 kWh',
                              style: EcoSyncTextTheme.titleLarge(
                                color: EcoSyncColors.onSurface,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 40),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Avg. Daily Water',
                              style: EcoSyncTextTheme.bodySmall(
                                color: EcoSyncColors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '420 L',
                              style: EcoSyncTextTheme.titleLarge(
                                color: EcoSyncColors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );

              Widget savingsCard = Container(
                padding: const EdgeInsets.all(24),
                height: 200,
                decoration: BoxDecoration(
                  color: EcoSyncColors.primary,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: EcoSyncColors.primary.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Icon(
                          Icons.bolt,
                          color: EcoSyncColors.onPrimary,
                          size: 36,
                        ),
                        Icon(
                          Icons.arrow_outward,
                          color: EcoSyncColors.onPrimary,
                          size: 24,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '-\$42.00',
                          style: EcoSyncTextTheme.displayMedium(
                            color: EcoSyncColors.onPrimary,
                          ).copyWith(fontSize: 32, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Estimated Savings this month',
                          style: EcoSyncTextTheme.bodySmall(
                            color: EcoSyncColors.onPrimary.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );

              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: heroInsightCard),
                    const SizedBox(width: 16),
                    Expanded(flex: 1, child: savingsCard),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    heroInsightCard,
                    const SizedBox(height: 16),
                    savingsCard,
                  ],
                );
              }
            },
          ),

          const SizedBox(height: 40),

          // Trends Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Usage Trends',
                    style: EcoSyncTextTheme.headlineSmall(
                      color: EcoSyncColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '7-Day Resource Comparison',
                    style: EcoSyncTextTheme.bodySmall(
                      color: EcoSyncColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: EcoSyncColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'Energy (kWh)',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: EcoSyncColors.secondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'Water (L)',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Chart + Inspector Row
          LayoutBuilder(
            builder: (context, chartConstraints) {
              final isWide = chartConstraints.maxWidth > 700;

              Widget chartBox = Container(
                height: 280,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                decoration: BoxDecoration(
                  color: EcoSyncColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: EcoSyncColors.outlineVariant.withOpacity(0.1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: List.generate(appState.weeklyData.length, (index) {
                    final d = appState.weeklyData[index];
                    final isActive = appState.activeDayIndex == index;
                    final double energyHeight = (d.energy / 25).clamp(
                      0.05,
                      1.0,
                    );
                    final double waterHeight = (d.water / 600).clamp(0.05, 1.0);

                    return Expanded(
                      child: GestureDetector(
                        onTap: () => appState.setActiveDayIndex(index),
                        behavior: HitTestBehavior.opaque,
                        child: Column(
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  // Energy Bar
                                  FractionallySizedBox(
                                    heightFactor: energyHeight,
                                    child: Container(
                                      width: isWide ? 12 : 8,
                                      decoration: BoxDecoration(
                                        color: isActive
                                            ? EcoSyncColors.primary
                                            : EcoSyncColors.primary.withOpacity(
                                                0.2,
                                              ),
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(999),
                                            ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 2),
                                  // Water Bar
                                  FractionallySizedBox(
                                    heightFactor: waterHeight,
                                    child: Container(
                                      width: isWide ? 12 : 8,
                                      decoration: BoxDecoration(
                                        color: isActive
                                            ? EcoSyncColors.secondary
                                            : EcoSyncColors.secondary
                                                  .withOpacity(0.2),
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(999),
                                            ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              d.day,
                              style:
                                  EcoSyncTextTheme.labelSmall(
                                    color: isActive
                                        ? EcoSyncColors.onSurface
                                        : EcoSyncColors.onSurfaceVariant,
                                  ).copyWith(
                                    fontSize: 10,
                                    fontWeight: isActive
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              );

              Widget inspectorCard = Container(
                height: 280,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: EcoSyncColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${activeData.day} Details',
                      style: EcoSyncTextTheme.titleMedium(
                        color: EcoSyncColors.onSurface,
                      ).copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Resource Consumption Profile',
                      style: EcoSyncTextTheme.bodySmall(
                        color: EcoSyncColors.outline,
                      ),
                    ),
                    const Spacer(),
                    // Energy detail
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: EcoSyncColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: const [
                              Icon(
                                Icons.bolt,
                                color: EcoSyncColors.primary,
                                size: 18,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Energy',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          Text(
                            '${activeData.energy} kWh',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Water detail
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: EcoSyncColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: const [
                              Icon(
                                Icons.water_drop_outlined,
                                color: EcoSyncColors.secondary,
                                size: 18,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Water',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          Text(
                            '${activeData.water} L',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '* Click on another day in the chart to inspect its metrics.',
                      style: EcoSyncTextTheme.bodySmall(
                        color: EcoSyncColors.outline,
                      ).copyWith(fontSize: 10, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              );

              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: chartBox),
                    const SizedBox(width: 16),
                    Expanded(flex: 1, child: inspectorCard),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    chartBox,
                    const SizedBox(height: 16),
                    inspectorCard,
                  ],
                );
              }
            },
          ),

          const SizedBox(height: 40),

          // Top Consumers Header
          Text(
            'Top Consumers',
            style: EcoSyncTextTheme.headlineSmall(
              color: EcoSyncColors.onSurface,
            ),
          ),

          const SizedBox(height: 16),

          // Consumers Bento Box List
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 700;
              return GridView.count(
                crossAxisCount: isWide ? 3 : 1,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: isWide ? 1.3 : 2.5,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildConsumerCard(
                    title: 'HVAC System',
                    value: '84.2 kWh',
                    percent: 0.75,
                    status: '+4% vs LW',
                    statusColor: EcoSyncColors.error,
                    icon: Icons.hvac_outlined,
                    iconColor: EcoSyncColors.primary,
                  ),
                  _buildConsumerCard(
                    title: 'Dishwasher',
                    value: '156 Liters',
                    percent: 0.45,
                    status: '-12% vs LW',
                    statusColor: EcoSyncColors.primary,
                    icon: Icons.local_laundry_service_outlined,
                    iconColor: EcoSyncColors.secondary,
                  ),
                  _buildConsumerCard(
                    title: 'EV Charger',
                    value: '52.0 kWh',
                    percent: 0.60,
                    status: 'Stable',
                    statusColor: EcoSyncColors.outline,
                    icon: Icons.ev_station_outlined,
                    iconColor: EcoSyncColors.primary,
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 40),

          // Anomaly advice section
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: EcoSyncColors.secondaryFixed,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: EcoSyncColors.onSecondaryFixed.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lightbulb_outline,
                    color: EcoSyncColors.onSecondaryFixed,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Smart Optimization Tip',
                        style: EcoSyncTextTheme.titleMedium(
                          color: EcoSyncColors.onSecondaryFixed,
                        ).copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        appState.isAutomated
                            ? 'Optimization applied! Your dishwasher scheduling has been successfully set to run off-peak at 11:00 PM.'
                            : 'Your hot water usage peaks between 7 AM and 8 AM. Shifting your dishwasher cycle to 11 PM could save you \$14.50/month on off-peak rates.',
                        style: EcoSyncTextTheme.bodySmall(
                          color: EcoSyncColors.onSecondaryFixed.withOpacity(
                            0.85,
                          ),
                        ).copyWith(height: 1.4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: EcoSyncColors.onSecondaryFixed,
                    foregroundColor: EcoSyncColors.secondaryFixed,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                  onPressed: appState.toggleAutomation,
                  child: Text(
                    appState.isAutomated ? 'Undo' : 'Automate',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildConsumerCard({
    required String title,
    required String value,
    required double percent,
    required String status,
    required Color statusColor,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: EcoSyncColors.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: EcoSyncColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor),
              ),
              Text(
                status,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: EcoSyncTextTheme.titleSmall(
                  color: EcoSyncColors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    value.split(' ')[0],
                    style: EcoSyncTextTheme.headlineSmall(
                      color: EcoSyncColors.onSurface,
                    ).copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    value.split(' ')[1],
                    style: EcoSyncTextTheme.bodySmall(
                      color: EcoSyncColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: percent,
                  minHeight: 4,
                  backgroundColor: EcoSyncColors.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
