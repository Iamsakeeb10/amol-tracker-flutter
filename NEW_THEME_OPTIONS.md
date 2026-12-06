Your two themes use some inverted names. In primary, emeraldDeep is the scaffold background and gold is the dark accent. I kept that mapping so every new palette works with your existing widgets without any changes.

Suggested themes
Theme Mood Why it's easy on the eyes
sage Soft green-grey light Green sits in the middle of the visual spectrum, so it's the least tiring light tint
mist Cool blue-grey light Calm and clean, and it avoids the yellow glare of pure white
lavender Muted violet light Low saturation and gentle, a good contrast to the warm cream
midnight Dark teal-slate with a soft amber accent Avoids pure black and pure white, so there's less halation at night

1. Update the enum and extension
   dart
   enum AppColorThemeId {
   primary,
   greenish,
   sage,
   mist,
   lavender,
   midnight,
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
}
}

/// Only greenish and midnight are dark.
bool get isLight =>
this != AppColorThemeId.greenish && this != AppColorThemeId.midnight;
}

Your old isLight => this == primary would have treated every new light theme as dark, so this change matters. Also check that any ThemeData(brightness: ...) is driven by isLight and not by == primary.

2. Add the palettes inside AppPalette
   dart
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
Notes
Storage: fromStorage now matches by name, so adding more themes later needs no new case. Existing users with 'primary' or 'greenish' saved are unaffected.
Hero card: I kept heroSurface dark with light onHero in every light theme, matching your primary design, so the prayer slider stays the visual anchor.
Muted text: Sage, mist and lavender keep textMuted and textHint at roughly 5:1 contrast on their backgrounds. Your primary is similar, so readability stays consistent.
Picker UI: Show each theme as a small circle split into background, card and accent colors (emeraldDeep, cardDark, gold) so people can compare them at a glance.
Auto switching: If you later want midnight to switch on automatically at night, you could pair it with the primary theme through MediaQuery.platformBrightness.

If you'd like, tell me which of these you like best and I can tune the saturation, or add a warmer "paper/sepia" variant.
