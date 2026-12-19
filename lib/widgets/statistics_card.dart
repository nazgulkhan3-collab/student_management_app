import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'fade_slide_in.dart';

/// One statistics tile on the dashboard (e.g. "Total Students: 7").
class StatisticsCard extends StatelessWidget {
  final String title;
  final int value;
  final IconData icon;
  final bool isPrimary; // the main card uses a dark gradient
  final int index; // used to stagger the appear animation

  const StatisticsCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.isPrimary = false,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    final valueColor = isPrimary ? Colors.white : AppTheme.navy;
    final titleColor = isPrimary ? Colors.white70 : AppTheme.greyText;

    return FadeSlideIn(
      duration: Duration(milliseconds: 400 + index * 150),
      offset: const Offset(0, 30),
      child: Container(
        height: 140,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: isPrimary ? AppTheme.headerGradient : null,
          color: isPrimary ? null : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: AppTheme.softShadow,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isPrimary
                    ? Colors.white.withValues(alpha: 0.18)
                    : AppTheme.lightBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 22,
                color: isPrimary ? Colors.white : AppTheme.blue,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // The number animates when it changes (add / delete).
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  layoutBuilder: (current, previous) => Stack(
                    alignment: Alignment.centerLeft,
                    children: [...previous, if (current != null) current],
                  ),
                  child: Text(
                    '$value',
                    key: ValueKey<int>(value),
                    style: TextStyle(
                      fontSize: 32,
                      height: 1.1,
                      fontWeight: FontWeight.w800,
                      color: valueColor,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: titleColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
