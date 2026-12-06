import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_palette.dart';
import 'colors.dart';
import 'text_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData build(
    BuildContext context, {
    Locale? locale,
    AppPalette palette = AppPalette.primary,
  }) {
    // Ensure getters resolve this palette during ThemeData construction.
    AppColors.apply(palette);

    final isLight = palette.isLight;
    final base = isLight
        ? ThemeData.light(useMaterial3: true)
        : ThemeData.dark(useMaterial3: true);
    final isBn = locale?.languageCode == 'bn';
    final baseTextTheme = isBn
        ? base.textTheme.apply(
            fontFamily: AppTextStyles.banglaFontFamily,
            fontFamilyFallback: const [
              AppTextStyles.banglaNumericFontFamily,
            ],
          )
        : base.textTheme.apply(fontFamily: AppTextStyles.latinFontFamily);

    final colorScheme = isLight
        ? ColorScheme.light(
            primary: palette.gold,
            onPrimary: palette.emeraldDeep,
            secondary: palette.goldLight,
            onSecondary: palette.emeraldDeep,
            surface: palette.emeraldMid,
            onSurface: palette.textPrimary,
            error: palette.danger,
            onError: palette.textPrimary,
          )
        : ColorScheme.dark(
            primary: palette.gold,
            onPrimary: palette.emeraldDeep,
            secondary: palette.goldLight,
            onSecondary: palette.emeraldDeep,
            surface: palette.emeraldMid,
            onSurface: palette.textPrimary,
            error: palette.danger,
            onError: palette.textPrimary,
          );

    // Hardware nav / back-gesture bar matches body + bottom tab (emeraldDeep).
    final overlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: isLight ? Brightness.dark : Brightness.light,
      statusBarBrightness: isLight ? Brightness.light : Brightness.dark,
      systemNavigationBarColor: palette.emeraldDeep,
      systemNavigationBarIconBrightness:
          isLight ? Brightness.dark : Brightness.light,
      systemNavigationBarDividerColor: palette.emeraldDeep,
    );

    return base.copyWith(
      scaffoldBackgroundColor: palette.emeraldDeep,
      colorScheme: colorScheme,
      extensions: <ThemeExtension<dynamic>>[palette],
      textTheme: baseTextTheme.copyWith(
        displayLarge: AppTextStyles.displayLarge(context, locale: locale),
        displayMedium: AppTextStyles.displayMedium(context, locale: locale),
        headlineLarge: AppTextStyles.headlineLarge(context, locale: locale),
        headlineMedium: AppTextStyles.headlineMedium(context, locale: locale),
        bodyLarge: AppTextStyles.bodyLarge(context, locale: locale),
        bodyMedium: AppTextStyles.bodyMedium(context, locale: locale),
        bodySmall: AppTextStyles.bodySmall(context, locale: locale),
        labelMedium: AppTextStyles.label(context, locale: locale),
        labelLarge: AppTextStyles.button(context, locale: locale),
      ),
      appBarTheme: AppBarTheme(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: palette.textPrimary),
        titleTextStyle: AppTextStyles.headlineMedium(context, locale: locale),
        systemOverlayStyle: overlayStyle,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: palette.gold,
        unselectedItemColor: palette.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: palette.emeraldMid.withValues(alpha: 0.65),
        indicatorColor: palette.goldCard,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: palette.gold);
          }
          return IconThemeData(color: palette.textMuted);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppTextStyles.navLabel(
            context,
            locale: locale,
            selected: selected,
          );
        }),
      ),
      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return palette.gold;
          }
          // Deeper yellow well on Primary; soft wash on Greenish.
          return isLight ? palette.iconWell : palette.cardDark;
        }),
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            // Cream thumb on Primary / deep emerald on Greenish — both contrast
            // against the dark/gold selected track.
            return palette.emeraldDeep;
          }
          return palette.textSecondary;
        }),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: palette.emeraldMid,
        hourMinuteColor: isLight ? palette.iconWell : palette.cardDark,
        hourMinuteTextColor: palette.textPrimary,
        dayPeriodColor: isLight ? palette.iconWell : palette.cardDark,
        dayPeriodTextColor: palette.textPrimary,
        dialBackgroundColor: palette.emeraldLight,
        dialHandColor: palette.gold,
        dialTextColor: palette.textPrimary,
        entryModeIconColor: palette.gold,
        helpTextStyle: AppTextStyles.label(
          context,
          locale: locale,
        ).copyWith(color: palette.gold),
        cancelButtonStyle: TextButton.styleFrom(
          foregroundColor: palette.textMuted,
        ),
        confirmButtonStyle: TextButton.styleFrom(
          foregroundColor: palette.gold,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: Colors.transparent,
        thickness: 0,
        space: 0,
      ),
      iconTheme: IconThemeData(color: palette.textPrimary, size: 20.r),
    );
  }
}
