import 'package:flutter/material.dart';

/// Identifiers for the two global app color themes.
enum AppColorThemeId {
  /// Cream / light Primary palette (default).
  primary,

  /// Legacy dark emerald / gold palette.
  greenish,
}

extension AppColorThemeIdX on AppColorThemeId {
  String get storageValue => name;

  static AppColorThemeId fromStorage(String? raw) {
    switch (raw) {
      case 'greenish':
        return AppColorThemeId.greenish;
      case 'primary':
      default:
        return AppColorThemeId.primary;
    }
  }

  AppPalette get palette {
    switch (this) {
      case AppColorThemeId.primary:
        return AppPalette.primary;
      case AppColorThemeId.greenish:
        return AppPalette.greenish;
    }
  }

  bool get isLight => this == AppColorThemeId.primary;
}

/// Source-of-truth color tokens for a single app theme.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.id,
    required this.emeraldDeep,
    required this.emeraldMid,
    required this.emeraldLight,
    required this.gold,
    required this.goldLight,
    required this.goldPale,
    required this.cream,
    required this.creamDark,
    required this.success,
    required this.successLight,
    required this.warning,
    required this.warningLight,
    required this.danger,
    required this.dangerLight,
    required this.ice,
    required this.iceLight,
    required this.cardDark,
    required this.cardBorder,
    required this.goldCard,
    required this.goldBorder,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textHint,
    required this.accentSoft,
    required this.iconWell,
    required this.heroSurface,
    required this.onHero,
    required this.infoSurface,
    required this.onAccentSoft,
  });

  final AppColorThemeId id;

  // Brand / scaffold
  final Color emeraldDeep;
  final Color emeraldMid;
  final Color emeraldLight;
  final Color gold;
  final Color goldLight;
  final Color goldPale;
  final Color cream;
  final Color creamDark;

  // Semantic
  final Color success;
  final Color successLight;
  final Color warning;
  final Color warningLight;
  final Color danger;
  final Color dangerLight;
  final Color ice;
  final Color iceLight;

  // Surfaces
  final Color cardDark;
  final Color cardBorder;
  final Color goldCard;
  final Color goldBorder;

  // Text
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textHint;

  // Screenshot-driven extras
  /// Soft CTA fill (Primary: tan `#F8E5C0`).
  final Color accentSoft;

  /// Bottom-sheet / list icon wells.
  final Color iconWell;

  /// Dark hero / prayer slider card.
  final Color heroSurface;

  /// Text on [heroSurface].
  final Color onHero;

  /// Soft teal info chip background.
  final Color infoSurface;

  /// Label color on [accentSoft] buttons (typically near-black).
  final Color onAccentSoft;

  bool get isLight => id.isLight;

  /// Cream / light Primary palette (pre-try ladder).
  ///
  /// Body `#FFF9F0` → cards `#FFF3DE` → wells/CTAs `#F8E5C0`.
  static const primary = AppPalette(
    id: AppColorThemeId.primary,
    emeraldDeep: Color(0xFFFFF9F0),
    emeraldMid: Color(0xFFFFF9F0),
    emeraldLight: Color(0xFFFFF3DE),
    gold: Color(0xFF093033),
    goldLight: Color(0xFF073231),
    goldPale: Color(0xFFF8E5C0),
    cream: Color(0xFFFFF3DE),
    creamDark: Color(0xFFF8E5C0),
    success: Color(0xFF2ECC71),
    successLight: Color(0x332ECC71),
    warning: Color(0xFFE67E22),
    warningLight: Color(0x33E67E22),
    danger: Color(0xFFE74C3C),
    dangerLight: Color(0x33E74C3C),
    ice: Color(0xFFAFDFDF),
    iceLight: Color(0x33AFDFDF),
    cardDark: Color(0xFFFFF3DE),
    cardBorder: Color(0x00000000),
    goldCard: Color(0xFFF8E5C0),
    goldBorder: Color(0x00000000),
    textPrimary: Color(0xFF121717),
    textSecondary: Color(0xFF3C4649),
    textMuted: Color(0xFF4A5558),
    textHint: Color(0xFF4A5558),
    accentSoft: Color(0xFFF8E5C0),
    iconWell: Color(0xFFF8E5C0),
    heroSurface: Color(0xFF16272C),
    onHero: Color(0xFFF9FBFA),
    infoSurface: Color(0xFFAFDFDF),
    onAccentSoft: Color(0xFF121717),
  );

  /// Legacy dark emerald / gold palette (fills unchanged; borders off).
  static const greenish = AppPalette(
    id: AppColorThemeId.greenish,
    emeraldDeep: Color(0xFF0D3D2E),
    emeraldMid: Color(0xFF1A5C42),
    emeraldLight: Color(0xFF256B4E),
    gold: Color(0xFFC9A84C),
    goldLight: Color(0xFFE8C96A),
    goldPale: Color(0xFFF5DFA0),
    cream: Color(0xFFFAF6EE),
    creamDark: Color(0xFFF2EBD9),
    success: Color(0xFF2ECC71),
    successLight: Color(0x332ECC71),
    warning: Color(0xFFE67E22),
    warningLight: Color(0x33E67E22),
    danger: Color(0xFFE74C3C),
    dangerLight: Color(0x33E74C3C),
    ice: Color(0xFF5DADE2),
    iceLight: Color(0x335DADE2),
    cardDark: Color(0x0FFFFFFF),
    cardBorder: Color(0x00000000),
    goldCard: Color(0x1AC9A84C),
    goldBorder: Color(0x00000000),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xB3FFFFFF),
    textMuted: Color(0x66FFFFFF),
    textHint: Color(0x4DFFFFFF),
    accentSoft: Color(0xFFC9A84C),
    iconWell: Color(0x1AC9A84C),
    heroSurface: Color(0xFF1A5C42),
    onHero: Color(0xFFFFFFFF),
    infoSurface: Color(0x335DADE2),
    onAccentSoft: Color(0xFF0D3D2E),
  );

  @override
  AppPalette copyWith({
    AppColorThemeId? id,
    Color? emeraldDeep,
    Color? emeraldMid,
    Color? emeraldLight,
    Color? gold,
    Color? goldLight,
    Color? goldPale,
    Color? cream,
    Color? creamDark,
    Color? success,
    Color? successLight,
    Color? warning,
    Color? warningLight,
    Color? danger,
    Color? dangerLight,
    Color? ice,
    Color? iceLight,
    Color? cardDark,
    Color? cardBorder,
    Color? goldCard,
    Color? goldBorder,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? textHint,
    Color? accentSoft,
    Color? iconWell,
    Color? heroSurface,
    Color? onHero,
    Color? infoSurface,
    Color? onAccentSoft,
  }) {
    return AppPalette(
      id: id ?? this.id,
      emeraldDeep: emeraldDeep ?? this.emeraldDeep,
      emeraldMid: emeraldMid ?? this.emeraldMid,
      emeraldLight: emeraldLight ?? this.emeraldLight,
      gold: gold ?? this.gold,
      goldLight: goldLight ?? this.goldLight,
      goldPale: goldPale ?? this.goldPale,
      cream: cream ?? this.cream,
      creamDark: creamDark ?? this.creamDark,
      success: success ?? this.success,
      successLight: successLight ?? this.successLight,
      warning: warning ?? this.warning,
      warningLight: warningLight ?? this.warningLight,
      danger: danger ?? this.danger,
      dangerLight: dangerLight ?? this.dangerLight,
      ice: ice ?? this.ice,
      iceLight: iceLight ?? this.iceLight,
      cardDark: cardDark ?? this.cardDark,
      cardBorder: cardBorder ?? this.cardBorder,
      goldCard: goldCard ?? this.goldCard,
      goldBorder: goldBorder ?? this.goldBorder,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      textHint: textHint ?? this.textHint,
      accentSoft: accentSoft ?? this.accentSoft,
      iconWell: iconWell ?? this.iconWell,
      heroSurface: heroSurface ?? this.heroSurface,
      onHero: onHero ?? this.onHero,
      infoSurface: infoSurface ?? this.infoSurface,
      onAccentSoft: onAccentSoft ?? this.onAccentSoft,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    if (t < 0.5) return this;
    return other;
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get appPalette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.primary;
}
