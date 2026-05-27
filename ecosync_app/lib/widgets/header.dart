import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/text_theme.dart';

class EcoSyncHeader extends StatelessWidget implements PreferredSizeWidget {
  const EcoSyncHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          height: preferredSize.height + MediaQuery.of(context).padding.top,
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top,
            left: 24,
            right: 24,
          ),
          decoration: BoxDecoration(
            color: EcoSyncColors.surface.withOpacity(0.8),
            border: Border(
              bottom: BorderSide(
                color: EcoSyncColors.outlineVariant.withOpacity(0.1),
                width: 1,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: EcoSyncColors.surfaceContainer,
                      border: Border.all(
                        color: EcoSyncColors.outlineVariant.withOpacity(0.2),
                        width: 1,
                      ),
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuA8cq54f5W_Hc1G7J8KPwmxs2pA1MK3tSDEuLFc62_88b0qe2hlMRDGgCjoitJACUsvO8cU9G45NyvLIr5U3ihCAu4Jhtyg0IMaysoo0FNtDheNZJ6zoBotOSWAFZRVC87NAgyHN1oYiIUHUMWsSsvYRh_HtSxDyhDlnkc4n2I3EQAw4tNPkxx0RSdFteolYI-xfBVFcf51WpY8-e6BJhLjx-YOm2Ld_SabY43c78wbfhrrJD2KotZ6jLCKRrdw_grhT9JUxerEQW2S',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'EcoSync',
                    style: EcoSyncTextTheme.titleLarge(
                      color: EcoSyncColors.onSurface,
                    ),
                  ),
                ],
              ),
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.notifications_none_outlined,
                      color: EcoSyncColors.onSurface,
                    ),
                    onPressed: () {},
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: EcoSyncColors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64);
}
