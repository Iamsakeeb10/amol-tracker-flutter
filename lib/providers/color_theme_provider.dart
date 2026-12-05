import 'package:riverpod/legacy.dart';

import '../core/services/local_storage_service.dart';
import '../core/theme/app_palette.dart';
import '../core/theme/colors.dart';

class ColorThemeNotifier extends StateNotifier<AppColorThemeId> {
  ColorThemeNotifier() : super(_resolveInitial()) {
    // Ensure AppColors getters match persisted preference on first frame.
    AppColors.apply(state.palette);
  }

  static const _themeKey = 'app_color_theme';

  static AppColorThemeId _resolveInitial() {
    final saved = LocalStorageService.getPref<String>(_themeKey, 'primary');
    return AppColorThemeIdX.fromStorage(saved);
  }

  Future<void> setTheme(AppColorThemeId theme) async {
    if (theme == state) return;
    state = theme;
    AppColors.apply(theme.palette);
    await LocalStorageService.setPref(_themeKey, theme.storageValue);
  }
}

final colorThemeProvider =
    StateNotifierProvider<ColorThemeNotifier, AppColorThemeId>(
  (ref) => ColorThemeNotifier(),
);
