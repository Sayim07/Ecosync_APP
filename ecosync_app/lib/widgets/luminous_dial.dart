import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../theme/colors.dart';
import '../theme/text_theme.dart';

class LuminousDial extends StatelessWidget {
  const LuminousDial({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    // Determine target percentages
    double energyTarget = 0.0;
    if (appState.hvacActive && appState.evActive) {
      energyTarget = 0.75;
    } else if (appState.evActive) {
      energyTarget = 0.64;
    } else if (appState.hvacActive) {
      energyTarget = 0.36;
    }

    double waterTarget = appState.sprinklerActive ? 0.78 : 0.57;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: energyTarget),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
      builder: (context, energyVal, _) {
        return TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: waterTarget),
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutCubic,
          builder: (context, waterVal, _) {
            return CustomPaint(
              size: const Size(280, 280),
              painter: DialPainter(
                energyPercent: energyVal,
                waterPercent: waterVal,
              ),
              child: Container(
                width: 280,
                height: 280,
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      appState.totalPower.toStringAsFixed(1),
                      style: EcoSyncTextTheme.displayMedium(
                        color: EcoSyncColors.onSurface,
                      ).copyWith(fontSize: 56, height: 1.0),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'kW Live Draw',
                      style:
                          EcoSyncTextTheme.labelMedium(
                            color: EcoSyncColors.outline,
                          ).copyWith(
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2.0,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.water_drop_outlined,
                          color: EcoSyncColors.secondary,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${appState.waterToday}L Today',
                          style: EcoSyncTextTheme.titleMedium(
                            color: EcoSyncColors.secondary,
                          ).copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class DialPainter extends CustomPainter {
  final double energyPercent;
  final double waterPercent;

  DialPainter({required this.energyPercent, required this.waterPercent});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Ambient Outer Shadow Glow
    final glowPaint = Paint()
      ..color = EcoSyncColors.primary.withOpacity(0.04)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);
    canvas.drawCircle(center, size.width / 2 - 10, glowPaint);

    // Outer Ring: Energy (primary)
    final outerRadius = size.width / 2 - 15;
    final outerBgPaint = Paint()
      ..color = EcoSyncColors.surfaceContainer
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    final outerActivePaint = Paint()
      ..color = EcoSyncColors.primaryContainer
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    // Background track
    canvas.drawCircle(center, outerRadius, outerBgPaint);
    // Active track (-90 degrees is -pi/2)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      -pi / 2,
      2 * pi * energyPercent,
      false,
      outerActivePaint,
    );

    // Inner Ring: Water (secondary)
    final innerRadius = outerRadius - 20;
    final innerBgPaint = Paint()
      ..color = EcoSyncColors.surfaceContainerHigh
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    final innerActivePaint = Paint()
      ..color = EcoSyncColors.secondary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    // Background track
    canvas.drawCircle(center, innerRadius, innerBgPaint);
    // Active track
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: innerRadius),
      -pi / 2,
      2 * pi * waterPercent,
      false,
      innerActivePaint,
    );
  }

  @override
  bool shouldRepaint(covariant DialPainter oldDelegate) {
    return oldDelegate.energyPercent != energyPercent ||
        oldDelegate.waterPercent != waterPercent;
  }
}
