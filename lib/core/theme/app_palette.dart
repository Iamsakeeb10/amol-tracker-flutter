import 'package:flutter/material.dart';

/// Identifiers for the global app color themes.
enum AppColorThemeId {
  /// Cream / light Primary palette (default).
  primary,

  /// Legacy dark emerald / gold palette.
  greenish,

  /// Soft sage: green-grey light theme.
  sage,

  /// Cool mist: blue-grey light theme.
  mist,

  /// Muted lavender: soft violet light theme.
  lavender,

  /// Midnight: dark slate-teal with a soft amber accent.
  midnight,

  /// Paper: warm sepia / parchment reading theme.
  paper,

  /// Charcoal: neutral dark with a soft silver accent.
  charcoal,
}

extension AppColorThemeIdX on AppColorThemeId {
  String get storageValue => name;

  static AppColorThemeId fromStorage(String? raw) {
    return AppColorThemeId.values.firstWhere(
      (e) => e.name == raw,
      orElse: () => AppColorThemeId.primary,
    );
  }

  AppPalette get palette {
    switch (this) {
      case AppColorThemeId.primary:
        return AppPalette.primary;
      case AppColorThemeId.greenish:
        return AppPalette.greenish;
      case AppColorThemeId.sage:
        return AppPalette.sage;
      case AppColorThemeId.mist:
        return AppPalette.mist;
      case AppColorThemeId.lavender:
        return AppPalette.lavender;
      case AppColorThemeId.midnight:
        return AppPalette.midnight;
      case AppColorThemeId.paper:
        return AppPalette.paper;
      case AppColorThemeId.charcoal:
        return AppPalette.charcoal;
    }
  }

  /// Dark themes: [greenish], [midnight], and [charcoal].
  bool get isLight => switch (this) {
    AppColorThemeId.greenish ||
    AppColorThemeId.midnight ||
    AppColorThemeId.charcoal =>
      false,
    _ => true,
  };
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
    iconWell: Color(0xFFFAE9C9),
    heroSurface: Color(0xFF123D3B),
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

  /// Soft sage: green-grey light theme.
  static const sage = AppPalette(
    id: AppColorThemeId.sage,
    emeraldDeep: Color(0xFFF3F6F1),
    emeraldMid: Color(0xFFF3F6F1),
    emeraldLight: Color(0xFFE8EFE4),
    gold: Color(0xFF1F3D2B),
    goldLight: Color(0xFF2A4D39),
    goldPale: Color(0xFFD9E5D3),
    cream: Color(0xFFE8EFE4),
    creamDark: Color(0xFFD9E5D3),
    success: Color(0xFF2ECC71),
    successLight: Color(0x332ECC71),
    warning: Color(0xFFE67E22),
    warningLight: Color(0x33E67E22),
    danger: Color(0xFFE74C3C),
    dangerLight: Color(0x33E74C3C),
    ice: Color(0xFFB7DCD6),
    iceLight: Color(0x33B7DCD6),
    cardDark: Color(0xFFE8EFE4),
    cardBorder: Color(0x00000000),
    goldCard: Color(0xFFD9E5D3),
    goldBorder: Color(0x00000000),
    textPrimary: Color(0xFF16201A),
    textSecondary: Color(0xFF3B4A40),
    textMuted: Color(0xFF4F5F54),
    textHint: Color(0xFF4F5F54),
    accentSoft: Color(0xFFD9E5D3),
    iconWell: Color(0xFFDDE8D7),
    heroSurface: Color(0xFF2F4F3E),
    onHero: Color(0xFFF6F9F4),
    infoSurface: Color(0xFFB7DCD6),
    onAccentSoft: Color(0xFF16201A),
  );

  /// Cool mist: blue-grey light theme.
  static const mist = AppPalette(
    id: AppColorThemeId.mist,
    emeraldDeep: Color(0xFFF4F7F9),
    emeraldMid: Color(0xFFF4F7F9),
    emeraldLight: Color(0xFFE8EEF3),
    gold: Color(0xFF1E3A4C),
    goldLight: Color(0xFF274A60),
    goldPale: Color(0xFFD6E2EB),
    cream: Color(0xFFE8EEF3),
    creamDark: Color(0xFFD6E2EB),
    success: Color(0xFF2ECC71),
    successLight: Color(0x332ECC71),
    warning: Color(0xFFE67E22),
    warningLight: Color(0x33E67E22),
    danger: Color(0xFFE74C3C),
    dangerLight: Color(0x33E74C3C),
    ice: Color(0xFFBFDDE8),
    iceLight: Color(0x33BFDDE8),
    cardDark: Color(0xFFE8EEF3),
    cardBorder: Color(0x00000000),
    goldCard: Color(0xFFD6E2EB),
    goldBorder: Color(0x00000000),
    textPrimary: Color(0xFF141C22),
    textSecondary: Color(0xFF3A4852),
    textMuted: Color(0xFF4C5B66),
    textHint: Color(0xFF4C5B66),
    accentSoft: Color(0xFFD6E2EB),
    iconWell: Color(0xFFDCE7EF),
    heroSurface: Color(0xFF24465C),
    onHero: Color(0xFFF5F9FB),
    infoSurface: Color(0xFFBFDDE8),
    onAccentSoft: Color(0xFF141C22),
  );

  /// Muted lavender: soft violet light theme.
  static const lavender = AppPalette(
    id: AppColorThemeId.lavender,
    emeraldDeep: Color(0xFFF7F5FA),
    emeraldMid: Color(0xFFF7F5FA),
    emeraldLight: Color(0xFFEEEAF5),
    gold: Color(0xFF3B2F5C),
    goldLight: Color(0xFF4A3D70),
    goldPale: Color(0xFFE0D9EE),
    cream: Color(0xFFEEEAF5),
    creamDark: Color(0xFFE0D9EE),
    success: Color(0xFF2ECC71),
    successLight: Color(0x332ECC71),
    warning: Color(0xFFE67E22),
    warningLight: Color(0x33E67E22),
    danger: Color(0xFFE74C3C),
    dangerLight: Color(0x33E74C3C),
    ice: Color(0xFFCFE3EE),
    iceLight: Color(0x33CFE3EE),
    cardDark: Color(0xFFEEEAF5),
    cardBorder: Color(0x00000000),
    goldCard: Color(0xFFE0D9EE),
    goldBorder: Color(0x00000000),
    textPrimary: Color(0xFF1A1624),
    textSecondary: Color(0xFF433D52),
    textMuted: Color(0xFF574F69),
    textHint: Color(0xFF574F69),
    accentSoft: Color(0xFFE0D9EE),
    iconWell: Color(0xFFE5DFF1),
    heroSurface: Color(0xFF3A3160),
    onHero: Color(0xFFF8F6FB),
    infoSurface: Color(0xFFCFE3EE),
    onAccentSoft: Color(0xFF1A1624),
  );

  /// Midnight: dark slate-teal with a soft amber accent (night reading).
  static const midnight = AppPalette(
    id: AppColorThemeId.midnight,
    emeraldDeep: Color(0xFF111A1F),
    emeraldMid: Color(0xFF16222A),
    emeraldLight: Color(0xFF1D2C36),
    gold: Color(0xFFD9B77A),
    goldLight: Color(0xFFE6C98F),
    goldPale: Color(0xFFEFD9AE),
    cream: Color(0xFFE6EAEC),
    creamDark: Color(0xFFD3D9DC),
    success: Color(0xFF3DD68C),
    successLight: Color(0x333DD68C),
    warning: Color(0xFFE8964A),
    warningLight: Color(0x33E8964A),
    danger: Color(0xFFEC6A5C),
    dangerLight: Color(0x33EC6A5C),
    ice: Color(0xFF6FB7C9),
    iceLight: Color(0x336FB7C9),
    cardDark: Color(0xFF1A2730),
    cardBorder: Color(0x00000000),
    goldCard: Color(0x1FD9B77A),
    goldBorder: Color(0x00000000),
    textPrimary: Color(0xFFE6EAEC),
    textSecondary: Color(0xB3E6EAEC),
    textMuted: Color(0x80E6EAEC),
    textHint: Color(0x66E6EAEC),
    accentSoft: Color(0xFFD9B77A),
    iconWell: Color(0x1FD9B77A),
    heroSurface: Color(0xFF1F3A44),
    onHero: Color(0xFFF1F5F6),
    infoSurface: Color(0x336FB7C9),
    onAccentSoft: Color(0xFF111A1F),
  );

  /// Paper: warm sepia / parchment reading theme.
  ///
  /// Brown ink on parchment — distinct from Primary's teal-on-cream.
  static const paper = AppPalette(
    id: AppColorThemeId.paper,
    emeraldDeep: Color(0xFFF5EDDF),
    emeraldMid: Color(0xFFF5EDDF),
    emeraldLight: Color(0xFFEBE1CF),
    gold: Color(0xFF3F2A1D),
    goldLight: Color(0xFF523828),
    goldPale: Color(0xFFE0D2B8),
    cream: Color(0xFFEBE1CF),
    creamDark: Color(0xFFE0D2B8),
    success: Color(0xFF2ECC71),
    successLight: Color(0x332ECC71),
    warning: Color(0xFFE67E22),
    warningLight: Color(0x33E67E22),
    danger: Color(0xFFE74C3C),
    dangerLight: Color(0x33E74C3C),
    ice: Color(0xFFC9D8D0),
    iceLight: Color(0x33C9D8D0),
    cardDark: Color(0xFFEBE1CF),
    cardBorder: Color(0x00000000),
    goldCard: Color(0xFFE0D2B8),
    goldBorder: Color(0x00000000),
    textPrimary: Color(0xFF241912),
    textSecondary: Color(0xFF4A3B30),
    textMuted: Color(0xFF5C4B3E),
    textHint: Color(0xFF5C4B3E),
    accentSoft: Color(0xFFE0D2B8),
    iconWell: Color(0xFFE6D9C4),
    heroSurface: Color(0xFF3A281C),
    onHero: Color(0xFFF7F1E6),
    infoSurface: Color(0xFFC9D8D0),
    onAccentSoft: Color(0xFF241912),
  );

  /// Charcoal: neutral dark with a soft silver accent.
  ///
  /// No teal/amber cast — a clean night option beside Midnight.
  static const charcoal = AppPalette(
    id: AppColorThemeId.charcoal,
    emeraldDeep: Color(0xFF141618),
    emeraldMid: Color(0xFF1A1D21),
    emeraldLight: Color(0xFF23272D),
    gold: Color(0xFFB7C0CC),
    goldLight: Color(0xFFC8D0DA),
    goldPale: Color(0xFFD5DCE4),
    cream: Color(0xFFE8EAED),
    creamDark: Color(0xFFD0D4DA),
    success: Color(0xFF3DD68C),
    successLight: Color(0x333DD68C),
    warning: Color(0xFFE8964A),
    warningLight: Color(0x33E8964A),
    danger: Color(0xFFEC6A5C),
    dangerLight: Color(0x33EC6A5C),
    ice: Color(0xFF7A9BB0),
    iceLight: Color(0x337A9BB0),
    cardDark: Color(0xFF1E2228),
    cardBorder: Color(0x00000000),
    goldCard: Color(0x1FB7C0CC),
    goldBorder: Color(0x00000000),
    textPrimary: Color(0xFFE8EAED),
    textSecondary: Color(0xB3E8EAED),
    textMuted: Color(0x80E8EAED),
    textHint: Color(0x66E8EAED),
    accentSoft: Color(0xFFB7C0CC),
    iconWell: Color(0x1FB7C0CC),
    heroSurface: Color(0xFF252A32),
    onHero: Color(0xFFF0F2F5),
    infoSurface: Color(0x337A9BB0),
    onAccentSoft: Color(0xFF141618),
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
