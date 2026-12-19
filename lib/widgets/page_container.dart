import 'package:flutter/material.dart';

/// Keeps page content in a centered column with a maximum width, so on a wide
/// browser window the content is not stretched across the whole screen.
class PageContainer extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const PageContainer({super.key, required this.child, this.maxWidth = 1000});

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.sizeOf(context).width < 600;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 16 : 28,
        isSmall ? 16 : 24,
        isSmall ? 16 : 28,
        0,
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      ),
    );
  }
}
