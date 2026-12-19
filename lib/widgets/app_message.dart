import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Shows a floating message (SnackBar) at the bottom of the screen.
void showAppMessage(BuildContext context, String message,
    {bool isError = false}) {
  final width = MediaQuery.sizeOf(context).width;
  final sideMargin = width > 600 ? (width - 420) / 2 : 16.0;

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError ? AppTheme.danger : AppTheme.navy,
        margin: EdgeInsets.fromLTRB(sideMargin, 0, sideMargin, 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 3),
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline_rounded : Icons.check_circle_rounded,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
}
