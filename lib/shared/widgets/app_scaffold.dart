import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_palette.dart';
import 'exit_back_handler.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final bool showGeoBackground;
  final bool showGradientBackground;
  final EdgeInsetsGeometry? padding;
  final bool safeAreaBottom;
  final bool handleExitBack;
  final bool resizeToAvoidBottomInset;

  const AppScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.showGeoBackground = false,
    this.showGradientBackground = false,
    this.padding,
    this.safeAreaBottom = true,
    this.handleExitBack = true,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  Widget build(BuildContext context) {
    // Subscribe to Theme so scaffold chrome tracks palette switches even when
    // the parent screen only reads static AppColors getters.
    final palette = context.appPalette;
    final isLight = palette.isLight;
    final scaffold = Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: palette.emeraldDeep,
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      body: Stack(
        children: [
          if (showGradientBackground)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -0.6),
                    radius: 1.4,
                    colors: isLight
                        ? [
                            palette.emeraldLight,
                            palette.emeraldDeep,
                            palette.emeraldDeep,
                          ]
                        : [
                            palette.emeraldLight,
                            palette.emeraldMid,
                            palette.emeraldDeep,
                          ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),
          if (showGeoBackground)
            Positioned.fill(
              child: _GeoOverlay(
                accent: palette.gold,
                isLight: isLight,
              ),
            ),
          SafeArea(
            bottom: safeAreaBottom,
            child: Padding(
              padding: padding ??
                  EdgeInsets.symmetric(horizontal: 20.w, vertical: 4.h),
              child: body,
            ),
          ),
        ],
      ),
    );

    if (!handleExitBack) return scaffold;
    return ExitBackHandler(child: scaffold);
  }
}

class _GeoOverlay extends StatelessWidget {
  const _GeoOverlay({required this.accent, required this.isLight});

  final Color accent;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _GeoPainter(accent: accent, isLight: isLight),
        size: Size.infinite,
      ),
    );
  }
}

class _GeoPainter extends CustomPainter {
  _GeoPainter({required this.accent, required this.isLight});

  final Color accent;
  final bool isLight;

  @override
  void paint(Canvas canvas, Size size) {
    final baseAlpha = isLight ? 0.035 : 0.06;
    final paint = Paint()
      ..color = accent.withValues(alpha: baseAlpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.r;

    canvas.drawCircle(Offset(size.width * 0.85, 80.h), 60.r, paint);
    canvas.drawCircle(Offset(size.width * 0.85, 80.h), 40.r, paint);
    canvas.drawCircle(Offset(-30.w, size.height * 0.5), 90.r, paint);
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height - 60.h),
      120.r,
      paint..color = accent.withValues(alpha: isLight ? 0.025 : 0.04),
    );
  }

  @override
  bool shouldRepaint(covariant _GeoPainter oldDelegate) {
    return oldDelegate.accent != accent || oldDelegate.isLight != isLight;
  }
}
