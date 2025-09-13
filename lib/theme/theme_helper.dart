import 'package:flutter/material.dart';

CustomColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

/// Helper class for managing themes and colors.

// ignore_for_file: must_be_immutable
class ThemeHelper {
  // The current app theme
  var _appTheme = "lightCode";

  // A map of custom color themes supported by the app
  Map<String, CustomColors> _supportedCustomColor = {
    'lightCode': CustomColors()
  };

  // A map of color schemes supported by the app
  Map<String, ColorScheme> _supportedColorScheme = {
    'lightCode': ColorSchemes.lightCodeColorScheme
  };

  /// Returns the lightCode colors for the current theme.
  CustomColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? CustomColors();
  }

  /// Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
    );
  }

  /// Returns the lightCode colors for the current theme.
  CustomColors themeColor() => _getThemeColors();

  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();
}

class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light();
}

class CustomColors {
  // App Colors
  Color get black => Color(0xFF1E1E1E);
  Color get white => Color(0xFFFFFFFF);
  Color get gray100 => Color(0xFFF3F4F6);
  Color get gray400 => Color(0xFF9CA3AF);

  // Additional Colors
  Color get whiteCustom => Colors.white;
  Color get blackCustom => Colors.black;
  Color get transparentCustom => Colors.transparent;
  Color get greyCustom => Colors.grey;
  Color get redCustom => Colors.red;
  Color get greenCustom => Colors.green;
  Color get colorFFF5F5F5 => Color(0xFFF5F5F5);
  Color get colorFF3C0E79 => Color(0xFF3C0E79);
  Color get colorFF7600FD => Color(0xFF7600FD);
  Color get colorFF2C3E50 => Color(0xFF2C3E50);
  Color get colorFF3B0E79 => Color(0xFF3B0E79);
  Color get colorFF90A4AE => Color(0xFF90A4AE);
  Color get color336C757D => Color(0x336C757D);
  Color get colorFFFF5252 => Color(0xFFFF5252);
  Color get colorFFF6F6F6 => Color(0xFFF6F6F6);
  Color get colorFFFFD101 => Color(0xFFFFD101);
  Color get colorFF4B5563 => Color(0xFF4B5563);
  Color get colorFF000000 => Color(0xFF000000);

  // New Colors
  Color get colorFFF3E8FF => Color(0xFFF3E8FF);
  Color get colorFF6B7280 => Color(0xFF6B7280);
  Color get colorFF1F2937 => Color(0xFF1F2937);
  Color get colorFF581C87 => Color(0xFF581C87);
  Color get colorFFFBBF24 => Color(0xFFFBBF24);
  Color get colorFFE5E7EB => Color(0xFFE5E7EB);
  Color get colorFF7C3AED => Color(0xFF7C3AED);
  Color get colorFF747688 => Color(0xFF747688);
  Color get colorFF059669 => Color(0xFF059669);
  Color get colorFFF59E0B => Color(0xFFF59E0B);
  Color get colorFFFEF3C7 => Color(0xFFFEF3C7);
  Color get colorFFFAF5FF => Color(0xFFFAF5FF);
  Color get colorFF3C0071 => Color(0xFF3C0071);

  // Additional New Colors
  Color get colorFFD1D5DB => Color(0xFFD1D5DB);
  Color get colorFFF9FAFB => Color(0xFFF9FAFB);
  Color get colorFFFF3C01 => Color(0xFFFF3C01);
  Color get colorFFEF4444 => Color(0xFFEF4444);
  Color get colorFF374151 => Color(0xFF374151);
  Color get colorFF7C2D92 => Color(0xFF7C2D92);
  Color get colorFFFB923C => Color(0xFFFB923C);
  Color get colorFFFED7AA => Color(0xFFFED7AA);
  Color get colorFFDC2626 => Color(0xFFDC2626);
  Color get colorFFFF9D01 => Color(0xFFFF9D01);
  Color get colorFFF0FDF4 => Color(0xFFF0FDF4);
  Color get colorFFEDE7F6 => Color(0xFFEDE7F6);
  Color get colorFF4A148C => Color(0xFF4A148C);
  Color get colorFFB592D1 => Color(0xFFB592D1);
  Color get colorFF9E9E9E => Color(0xFF9E9E9E);
  Color get colorFF6B6B6B => Color(0xFF6B6B6B);
  Color get colorFFD0D0D0 => Color(0xFFD0D0D0);
  Color get colorFFF0F0F0 => Color(0xFFF0F0F0);
  Color get colorFFFCB900 => Color(0xFFFCB900);
  Color get colorFF57D163 => Color(0xFF57D163);
  Color get colorFF23B33A => Color(0xFF23B33A);
  Color get colorFF323639 => Color(0xFF323639);
  Color get colorFF525659 => Color(0xFF525659);

  // New Colors from Input
  Color get colorFF33415C => Color(0xFF33415C);

  // Color Shades - Each shade has its own dedicated constant
  Color get grey50 => Colors.grey.shade50;
  Color get grey100 => Colors.grey.shade100;
  Color get grey200 => Colors.grey.shade200;
  Color get grey300 => Colors.grey.shade300;
  Color get grey400 => Colors.grey.shade400;
  Color get grey500 => Colors.grey.shade500;
  Color get grey600 => Colors.grey.shade600;
  Color get grey700 => Colors.grey.shade700;
  Color get grey800 => Colors.grey.shade800;
  Color get grey900 => Colors.grey.shade900;
}
