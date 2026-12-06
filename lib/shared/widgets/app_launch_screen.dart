import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_palette.dart';
import '../../core/theme/text_styles.dart';
import '../../l10n/app_localizations.dart';

/// Branded full-screen placeholder shown while the app paints its first route.
class AppLaunchScreen extends StatelessWidget {
  const AppLaunchScreen({super.key});

  static const _iconAsset = 'assets/icon/app_icon_foreground.png';

  @override
  Widget build(BuildContext context) {
    final palette = context.appPalette;
    final l10n = AppLocalizations.of(context)!;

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
                SizedBox(height: 8.h),
                Text(
                  l10n.appTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.displayMedium(context).copyWith(
                    color: palette.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.w),
                  child: Text(
                    l10n.launchSubtitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium(
                      context,
                    ).copyWith(color: palette.textSecondary, height: 1.4),
                  ),
                ),
                SizedBox(height: 22.h),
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

  /// Adaptive-icon foregrounds keep a large safe-zone; crop it so the
  /// visible glyph sits close to the title below.
  static const double _safeZoneCrop = 0.68;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Align(
        alignment: Alignment.center,
        widthFactor: _safeZoneCrop,
        heightFactor: _safeZoneCrop,
        child: Image.asset(
          AppLaunchScreen._iconAsset,
          width: 150.r,
          height: 150.r,
          fit: BoxFit.contain,
        ),
      ),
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
              ? [palette.emeraldLight, palette.emeraldDeep, palette.emeraldDeep]
              : [palette.emeraldLight, palette.emeraldMid, palette.emeraldDeep],
          stops: const [0.0, 0.48, 1.0],
        ),
      ),
    );
  }
}
