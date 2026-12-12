// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Crisp geometric monogram + wordmark for CampusHub.
class CampusHubBrand extends StatelessWidget {
  const CampusHubBrand({
    super.key,
    this.showSampleTag = true,
  });

  final bool showSampleTag;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.inkPrimary,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.indigo.withValues(alpha: 0.35)),
            boxShadow: [
              BoxShadow(
                color: AppColors.indigo.withValues(alpha: 0.16),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: const Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.hub_rounded,
                color: Colors.white,
                size: 19,
              ),
              Positioned(
                right: 6,
                top: 6,
                child: SizedBox(
                  width: 6,
                  height: 6,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color(0xFF818CF8),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'CampusHub',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 18,
                    letterSpacing: -0.4,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (showSampleTag) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.indigoSoft,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: AppColors.indigoBorder),
                    ),
                    child: Text(
                      'MVP • Sample Feed',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.indigo,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ],
    );
  }
}
