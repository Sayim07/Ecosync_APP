import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../theme/colors.dart';
import '../theme/text_theme.dart';

class AutomationsScreen extends StatefulWidget {
  const AutomationsScreen({super.key});

  @override
  State<AutomationsScreen> createState() => _AutomationsScreenState();
}

class _AutomationsScreenState extends State<AutomationsScreen> {
  bool _showNewFlowModal = false;
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _submitFlow(AppState appState) {
    if (_formKey.currentState!.validate()) {
      appState.addCustomFlow(
        _nameController.text.trim(),
        _descController.text.trim().isEmpty
            ? 'Custom user optimization rule'
            : _descController.text.trim(),
      );
      _nameController.clear();
      _descController.clear();
      setState(() {
        _showNewFlowModal = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Stack(
      children: [
        // Main Content
        SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Editorial Header Section
              Container(
                margin: const EdgeInsets.only(bottom: 32),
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
                        'OPTIMIZED',
                        style: EcoSyncTextTheme.labelSmall(
                          color: EcoSyncColors.primary,
                        ).copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Automations',
                      style: EcoSyncTextTheme.headlineLarge(
                        color: EcoSyncColors.onSurface,
                      ).copyWith(fontSize: 48, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'The Luminous Engine is currently managing ${appState.activeFlowsCount + 4} active flows to reduce your carbon footprint while maximizing grid efficiency.',
                      style:
                          EcoSyncTextTheme.bodyLarge(
                            color: EcoSyncColors.onSurfaceVariant,
                          ).copyWith(
                            fontSize: 16,
                            height: 1.5,
                            fontWeight: FontWeight.w300,
                          ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: EcoSyncColors.surfaceContainerHigh,
                            foregroundColor: EcoSyncColors.onSurface,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                          ),
                          onPressed: () {},
                          icon: const Icon(Icons.filter_list, size: 18),
                          label: const Text('Filter'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: EcoSyncColors.primary,
                            foregroundColor: EcoSyncColors.onPrimary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              _showNewFlowModal = true;
                            });
                          },
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('New Flow'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 650;

                  Widget ecoModeCard = Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: EcoSyncColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: EcoSyncColors.outlineVariant.withOpacity(0.1),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: appState.ecoMode
                                        ? EcoSyncColors.primary.withOpacity(0.1)
                                        : EcoSyncColors.surfaceContainer,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.eco_outlined,
                                    color: appState.ecoMode
                                        ? EcoSyncColors.primary
                                        : EcoSyncColors.outline,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Peak Hours Eco Mode',
                                  style: EcoSyncTextTheme.titleLarge(
                                    color: EcoSyncColors.onSurface,
                                  ),
                                ),
                              ],
                            ),
                            Switch.adaptive(
                              value: appState.ecoMode,
                              activeColor: EcoSyncColors.primary,
                              onChanged: appState.setEcoMode,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Automatically dims lights and adjusts HVAC when energy demand is highest.',
                          style: EcoSyncTextTheme.bodySmall(
                            color: EcoSyncColors.onSurfaceVariant,
                          ).copyWith(height: 1.4),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Row(
                              children: [
                                _buildDeviceIcon(Icons.lightbulb_outline),
                                const SizedBox(width: 4),
                                _buildDeviceIcon(Icons.thermostat_outlined),
                              ],
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Influences 12 devices',
                              style: EcoSyncTextTheme.bodySmall(
                                color: EcoSyncColors.outline,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              appState.ecoMode ? '-15% kWh' : '0% kWh',
                              style: EcoSyncTextTheme.titleMedium(
                                color: appState.ecoMode
                                    ? EcoSyncColors.primary
                                    : EcoSyncColors.outline,
                              ).copyWith(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );

                  Widget sprinklerCard = Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: EcoSyncColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: appState.sprinklerFlow
                                    ? EcoSyncColors.secondary.withOpacity(0.1)
                                    : EcoSyncColors.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.water_drop_outlined,
                                color: appState.sprinklerFlow
                                    ? EcoSyncColors.secondary
                                    : EcoSyncColors.outline,
                              ),
                            ),
                            Switch.adaptive(
                              value: appState.sprinklerFlow,
                              activeColor: EcoSyncColors.secondary,
                              onChanged: appState.setSprinklerFlow,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Smart Sprinkler',
                              style: EcoSyncTextTheme.titleLarge(
                                color: EcoSyncColors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Based on local rain forecast. Skips cycles when precipitation is predicted.',
                              style: EcoSyncTextTheme.bodySmall(
                                color: EcoSyncColors.onSurfaceVariant,
                              ).copyWith(height: 1.4),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.cloud_outlined,
                                  color: EcoSyncColors.secondary,
                                  size: 16,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  appState.sprinklerFlow
                                      ? '80% Rain'
                                      : '0% Rain',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              appState.sprinklerFlow
                                  ? 'Idle (Forecast)'
                                  : 'Inactive',
                              style: EcoSyncTextTheme.labelSmall(
                                color: appState.sprinklerFlow
                                    ? EcoSyncColors.secondary
                                    : EcoSyncColors.outline,
                              ).copyWith(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );

                  Widget flowLayout;
                  if (isWide) {
                    flowLayout = IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 2, child: ecoModeCard),
                          const SizedBox(width: 16),
                          Expanded(flex: 1, child: sprinklerCard),
                        ],
                      ),
                    );
                  } else {
                    flowLayout = Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ecoModeCard,
                        const SizedBox(height: 16),
                        sprinklerCard,
                      ],
                    );
                  }

                  return Column(
                    children: [
                      flowLayout,

                      // Custom Created Flows
                      if (appState.customFlows.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        GridView.count(
                          crossAxisCount: isWide ? 2 : 1,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          childAspectRatio: isWide ? 2.0 : 2.5,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          children: List.generate(appState.customFlows.length, (
                            index,
                          ) {
                            final flow = appState.customFlows[index];
                            return Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: EcoSyncColors.surfaceContainerLow,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: EcoSyncColors.outlineVariant
                                      .withOpacity(0.1),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              flow.name,
                                              style:
                                                  EcoSyncTextTheme.titleMedium(
                                                    color:
                                                        EcoSyncColors.onSurface,
                                                  ).copyWith(fontSize: 18),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              flow.desc,
                                              style: EcoSyncTextTheme.bodySmall(
                                                color: EcoSyncColors
                                                    .onSurfaceVariant,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Switch.adaptive(
                                        value: flow.active,
                                        activeColor: EcoSyncColors.primary,
                                        onChanged: (val) => appState
                                            .toggleCustomFlow(index, val),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Rule Activated',
                                        style: EcoSyncTextTheme.bodySmall(
                                          color: EcoSyncColors.outline,
                                        ),
                                      ),
                                      Text(
                                        flow.active ? 'Running' : 'Paused',
                                        style: TextStyle(
                                          color: flow.active
                                              ? EcoSyncColors.primary
                                              : EcoSyncColors.outline,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ],
                    ],
                  );
                },
              ),

              const SizedBox(height: 40),

              // Full Width Metric Modules Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 550;
                  return GridView.count(
                    crossAxisCount: isWide ? 4 : 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: isWide ? 1.4 : 1.3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    children: [
                      _buildMetricTile(
                        title: 'Daily Savings',
                        value: '\$${appState.totalSavings.toStringAsFixed(2)}',
                      ),
                      _buildMetricTile(
                        title: 'Carbon Offset',
                        value: '${appState.totalOffset.toStringAsFixed(1)}kg',
                      ),
                      _buildMetricTile(
                        title: 'Efficiency Score',
                        value: '${appState.efficiencyScore}',
                        valueColor: EcoSyncColors.primary,
                      ),
                      _buildMetricTile(title: 'Grid Health', value: 'Stable'),
                    ],
                  );
                },
              ),

              const SizedBox(height: 40),

              // EV Scheduled Charging Bottom Wide Banner
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: EcoSyncColors.inverseSurface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    // Simulated blurred Unsplash background
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Opacity(
                          opacity: 0.1,
                          child: Image.network(
                            'https://images.unsplash.com/photo-1563720223185-11003d516935?q=80&w=800',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(28),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final isWide = constraints.maxWidth > 500;
                          return Flex(
                            direction: isWide ? Axis.horizontal : Axis.vertical,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: isWide ? 2 : 0,
                                child: Row(
                                  children: [
                                    Container(
                                      width: 56,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: appState.evScheduled
                                            ? EcoSyncColors.primary
                                            : EcoSyncColors
                                                  .surfaceContainerHighest,
                                      ),
                                      child: Icon(
                                        Icons.ev_station,
                                        color: appState.evScheduled
                                            ? EcoSyncColors.onPrimary
                                            : EcoSyncColors.outline,
                                        size: 28,
                                      ),
                                    ),
                                    const SizedBox(width: 20),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'EV Scheduled Charging',
                                            style: EcoSyncTextTheme.titleLarge(
                                              color: EcoSyncColors
                                                  .inverseOnSurface,
                                            ).copyWith(fontSize: 22),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            'Charges during lowest tariff rates between 12:00 AM and 5:00 AM.',
                                            style: EcoSyncTextTheme.bodySmall(
                                              color: EcoSyncColors
                                                  .surfaceVariant
                                                  .withOpacity(0.8),
                                            ).copyWith(height: 1.4),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (!isWide) const SizedBox(height: 24),
                              Row(
                                children: [
                                  if (isWide) ...[
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'NEXT ACTIVE CYCLE',
                                          style: EcoSyncTextTheme.labelSmall(
                                            color: EcoSyncColors.surfaceVariant,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          appState.evScheduled
                                              ? 'Today, 11:45 PM'
                                              : 'Deactivated',
                                          style: TextStyle(
                                            color:
                                                EcoSyncColors.inverseOnSurface,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 24),
                                  ],
                                  Switch.adaptive(
                                    value: appState.evScheduled,
                                    activeColor: EcoSyncColors.primaryContainer,
                                    onChanged: appState.setEvScheduled,
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 60),

              // Footer Visual Section
              Center(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            EcoSyncColors.outlineVariant.withOpacity(0.3),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.verified_outlined,
                          color: EcoSyncColors.primary,
                          size: 16,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'System algorithms are optimized for Northern European Grid Standards',
                          style: TextStyle(
                            fontSize: 11,
                            color: EcoSyncColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Custom Flow Modal Sheet/Dialog
        if (_showNewFlowModal)
          Positioned.fill(
            child: Container(
              color: EcoSyncColors.onBackground.withOpacity(0.4),
              child: Center(
                child: Container(
                  margin: const EdgeInsets.all(24),
                  padding: const EdgeInsets.all(28),
                  constraints: const BoxConstraints(maxWidth: 400),
                  decoration: BoxDecoration(
                    color: EcoSyncColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 24,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Create New Flow',
                              style: EcoSyncTextTheme.headlineSmall(
                                color: EcoSyncColors.onSurface,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                setState(() {
                                  _showNewFlowModal = false;
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'FLOW NAME',
                          style: EcoSyncTextTheme.labelSmall(
                            color: EcoSyncColors.outline,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _nameController,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter a name';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: 'e.g. Smart Water Recycling',
                            filled: true,
                            fillColor: EcoSyncColors.surfaceContainerLow,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: EcoSyncColors.outlineVariant.withOpacity(
                                  0.3,
                                ),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: EcoSyncColors.primary,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'DESCRIPTION',
                          style: EcoSyncTextTheme.labelSmall(
                            color: EcoSyncColors.outline,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _descController,
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText:
                                'e.g. Delays washer until storage tanks exceed 50% capacity.',
                            filled: true,
                            fillColor: EcoSyncColors.surfaceContainerLow,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: EcoSyncColors.outlineVariant.withOpacity(
                                  0.3,
                                ),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: EcoSyncColors.primary,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: EcoSyncColors.onSurface,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  _showNewFlowModal = false;
                                });
                              },
                              child: const Text('Cancel'),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: EcoSyncColors.primary,
                                foregroundColor: EcoSyncColors.onPrimary,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                              ),
                              onPressed: () => _submitFlow(appState),
                              child: const Text(
                                'Create Flow',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDeviceIcon(IconData icon) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: EcoSyncColors.surfaceContainerHighest,
        shape: BoxShape.circle,
        border: Border.all(
          color: EcoSyncColors.surfaceContainerLowest,
          width: 1.5,
        ),
      ),
      child: Icon(icon, size: 14),
    );
  }

  Widget _buildMetricTile({
    required String title,
    required String value,
    Color? valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: EcoSyncColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title.toUpperCase(),
            style: EcoSyncTextTheme.labelSmall(
              color: EcoSyncColors.onSurfaceVariant,
            ).copyWith(fontSize: 10, letterSpacing: 1.0),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: EcoSyncTextTheme.titleLarge(
              color: valueColor ?? EcoSyncColors.onSurface,
            ).copyWith(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
