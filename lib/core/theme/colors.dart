import 'package:flutter/material.dart';

import 'app_palette.dart';

/// Facade over the active [AppPalette]. Prefer reading these in `build`
/// methods so theme switches rebuild correctly.
class AppColors {
  AppColors._();

  static AppPalette _active = AppPalette.primary;

  /// Currently applied palette (also registered as a [ThemeExtension]).
  static AppPalette get active => _active;

  /// Updates the active palette. Call from app root whenever the theme
  /// preference changes so getters resolve the correct colors.
  static void apply(AppPalette palette) {
    _active = palette;
  }

  // Brand palette
  static Color get emeraldDeep => _active.emeraldDeep;
  static Color get emeraldMid => _active.emeraldMid;
  static Color get emeraldLight => _active.emeraldLight;

  static Color get gold => _active.gold;
  static Color get goldLight => _active.goldLight;
  static Color get goldPale => _active.goldPale;

  static Color get cream => _active.cream;
  static Color get creamDark => _active.creamDark;

  // Semantic
  static Color get success => _active.success;
  static Color get successLight => _active.successLight;
  static Color get warning => _active.warning;
  static Color get warningLight => _active.warningLight;
  static Color get danger => _active.danger;
  static Color get dangerLight => _active.dangerLight;
  static Color get ice => _active.ice;
  static Color get iceLight => _active.iceLight;

  // UI surface
  static Color get cardDark => _active.cardDark;
  static Color get cardBorder => _active.cardBorder;
  static Color get goldCard => _active.goldCard;
  static Color get goldBorder => _active.goldBorder;

  // Shimmer skeletons — higher contrast than the card surfaces so loading
  // placeholders stay clearly visible on both the light and dark palettes.
  static Color get shimmerBase =>
      _active.isLight ? _active.goldPale : _active.emeraldMid;
  static Color get shimmerHighlight => _active.isLight
      ? _active.emeraldDeep
      : _active.goldLight.withValues(alpha: 0.45);

  // Text
  static Color get textPrimary => _active.textPrimary;
  static Color get textSecondary => _active.textSecondary;
  static Color get textMuted => _active.textMuted;
  static Color get textHint => _active.textHint;

  // Screenshot-driven extras
  static Color get accentSoft => _active.accentSoft;
  static Color get iconWell => _active.iconWell;
  static Color get heroSurface => _active.heroSurface;
  static Color get onHero => _active.onHero;
  static Color get infoSurface => _active.infoSurface;
  static Color get onAccentSoft => _active.onAccentSoft;
}

class AppSpacing {
  AppSpacing._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

class AppRadius {
  AppRadius._();
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
}
