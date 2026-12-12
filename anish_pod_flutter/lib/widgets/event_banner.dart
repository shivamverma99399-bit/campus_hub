import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/campus_event.dart';
import '../theme/app_theme.dart';

/// Custom geometric artwork banner for campus events.
///
/// Renders crisp category-specific motifs, subtle architectural dot-grids,
/// mode badge, and an explicit "Sample" indicator when [isSampleData] is true.
class EventBanner extends StatelessWidget {
  const EventBanner({
    super.key,
    required this.category,
    required this.mode,
    required this.seed,
    required this.collegeLabel,
    this.height = 132,
    this.borderRadius = const BorderRadius.vertical(top: Radius.circular(15)),
    this.isSampleData = true,
    this.showOverlayBadges = true,
  });

  final EventCategory category;
  final EventMode mode;
  final int seed;
  final String collegeLabel;
  final double height;
  final BorderRadius borderRadius;
  final bool isSampleData;
  final bool showOverlayBadges;

  @override
  Widget build(BuildContext context) {
    final palette = _BannerPalette.forCategory(category);

    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [palette.base, palette.deep],
                ),
              ),
            ),
            CustomPaint(
              painter: _BannerArtPainter(
                accent: palette.highlight,
                seed: seed,
              ),
            ),
            // Subtle bottom contrast scrim for overlaid metadata
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.02),
                      Colors.black.withValues(alpha: 0.28),
                    ],
                  ),
                ),
              ),
            ),
            if (showOverlayBadges)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _OverlayPill(
                          icon: mode == EventMode.online
                              ? Icons.wifi_tethering_rounded
                              : Icons.location_on_outlined,
                          label: mode.label,
                          background: Colors.white.withValues(alpha: 0.94),
                          foreground: mode == EventMode.online
                              ? AppColors.onlineGreen
                              : AppColors.inkPrimary,
                        ),
                        if (isSampleData)
                          _OverlayPill(
                            label: 'SAMPLE',
                            background: Colors.black.withValues(alpha: 0.35),
                            foreground: Colors.white.withValues(alpha: 0.92),
                            borderColor: Colors.white.withValues(alpha: 0.25),
                          ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.28),
                            ),
                          ),
                          child: Icon(
                            category.icon,
                            color: Colors.white,
                            size: 17,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            collegeLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OverlayPill extends StatelessWidget {
  const _OverlayPill({
    this.icon,
    required this.label,
    required this.background,
    required this.foreground,
    this.borderColor,
  });

  final IconData? icon;
  final String label;
  final Color background;
  final Color foreground;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: foreground,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerPalette {
  const _BannerPalette({
    required this.base,
    required this.deep,
    required this.highlight,
  });

  final Color base;
  final Color deep;
  final Color highlight;

  static _BannerPalette forCategory(EventCategory category) {
    switch (category) {
      case EventCategory.hackathons:
        return const _BannerPalette(
          base: Color(0xFF3730A3),
          deep: Color(0xFF1E1B4B),
          highlight: Color(0xFF818CF8),
        );
      case EventCategory.collegeFests:
        return const _BannerPalette(
          base: Color(0xFF5B21B6),
          deep: Color(0xFF2E1065),
          highlight: Color(0xFFC4B5FD),
        );
      case EventCategory.codingCompetitions:
        return const _BannerPalette(
          base: Color(0xFF1D4ED8),
          deep: Color(0xFF0F172A),
          highlight: Color(0xFF60A5FA),
        );
      case EventCategory.workshops:
        return const _BannerPalette(
          base: Color(0xFF0F766E),
          deep: Color(0xFF134E4A),
          highlight: Color(0xFF5EEAD4),
        );
      case EventCategory.technicalEvents:
        return const _BannerPalette(
          base: Color(0xFF312E81),
          deep: Color(0xFF0F172A),
          highlight: Color(0xFFA5B4FC),
        );
      case EventCategory.culturalEvents:
        return const _BannerPalette(
          base: Color(0xFF9D174D),
          deep: Color(0xFF500724),
          highlight: Color(0xFFF472B6),
        );
      case EventCategory.sportsEvents:
        return const _BannerPalette(
          base: Color(0xFFB45309),
          deep: Color(0xFF451A03),
          highlight: Color(0xFFFCD34D),
        );
      case EventCategory.seminars:
        return const _BannerPalette(
          base: Color(0xFF0369A1),
          deep: Color(0xFF0C4A6E),
          highlight: Color(0xFF7DD3FC),
        );
    }
  }
}

class _BannerArtPainter extends CustomPainter {
  _BannerArtPainter({required this.accent, required this.seed});

  final Color accent;
  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final rng = math.Random(seed);

    // Subtle architectural dot grid
    final dotPaint = Paint()..color = Colors.white.withValues(alpha: 0.12);
    const spacing = 18.0;
    for (double x = 12; x < size.width; x += spacing) {
      for (double y = 12; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.0, dotPaint);
      }
    }

    // Layered orbital rings on the right edge
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = accent.withValues(alpha: 0.34);

    final centerX = size.width * (0.76 + rng.nextDouble() * 0.14);
    final centerY = size.height * (0.28 + rng.nextDouble() * 0.3);

    for (var i = 1; i <= 3; i++) {
      canvas.drawCircle(
        Offset(centerX, centerY),
        26.0 * i,
        ringPaint,
      );
    }

    // Soft glowing geometric shape
    final glowPaint = Paint()..color = accent.withValues(alpha: 0.2);
    canvas.drawCircle(
      Offset(centerX, centerY),
      32,
      glowPaint,
    );

    // Crisp diagonal editorial line
    final slashPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.12)
      ..strokeWidth = 1.5;
    canvas.drawLine(
      Offset(size.width * 0.55, size.height),
      Offset(size.width * 0.88, 0),
      slashPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BannerArtPainter oldDelegate) {
    return oldDelegate.seed != seed || oldDelegate.accent != accent;
  }
}
