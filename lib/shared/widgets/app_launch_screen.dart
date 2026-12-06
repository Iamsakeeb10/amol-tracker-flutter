import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_palette.dart';

/// Branded full-screen placeholder shown while the app paints its first route.
class AppLaunchScreen extends StatelessWidget {
  const AppLaunchScreen({super.key});

  static const _iconAsset = 'assets/icon/app_icon_foreground.png';

  @override
  Widget build(BuildContext context) {
    final palette = context.appPalette;

    return Material(
      color: palette.emeraldDeep,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _LaunchBackground(palette: palette),
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 3),
                const _LaunchLogo(),
                Container(
                  width: 56.w,
                  height: 1.5.r,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        palette.gold.withValues(alpha: 0),
                        palette.gold.withValues(alpha: 0.55),
                        palette.gold.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
                const Spacer(flex: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LaunchLogo extends StatelessWidget {
  const _LaunchLogo();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppLaunchScreen._iconAsset,
      width: 150.r,
      height: 150.r,
      fit: BoxFit.contain,
    );
  }
}

class _LaunchBackground extends StatelessWidget {
  const _LaunchBackground({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final isLight = palette.isLight;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -0.55),
          radius: 1.35,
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
          stops: const [0.0, 0.48, 1.0],
        ),
      ),
    );
  }
}
