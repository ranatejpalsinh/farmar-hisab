import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Convenience extensions for theme and spacing access.
extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => mediaQuery.size;

  /// Standard horizontal screen padding.
  EdgeInsets get screenPadding =>
      const EdgeInsets.symmetric(horizontal: AppSpacing.md);

  /// Primary brand color shortcut.
  Color get primaryColor => AppColors.primary;
}
