import 'package:jaspr/jaspr.dart';

import 'app_theme.dart';

@Import.onWeb('dart:html', show: [#window])
import 'theme_controller.imports.dart';

abstract final class ThemeController {
  static const _storageKey = 'portfolio-theme';
  static const dark = AppTheme.defaultTheme;
  static const light = 'light';

  static String readTheme() {
    if (!kIsWeb) return dark;
    return window.localStorage[_storageKey] ?? dark;
  }

  static void applyTheme(String theme) {
    if (!kIsWeb) return;
    window.document.documentElement?.setAttribute(AppTheme.themeAttribute, theme);
    window.localStorage[_storageKey] = theme;
  }
}
