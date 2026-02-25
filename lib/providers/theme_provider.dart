import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = true;
  bool _isNeonMode = true;
  double _glowIntensity = 1.0;
  String _selectedAccentColor = 'cyan';

  // Getters
  bool get isDarkMode => _isDarkMode;
  bool get isNeonMode => _isNeonMode;
  double get glowIntensity => _glowIntensity;
  String get selectedAccentColor => _selectedAccentColor;

  // Accent colors map
  static const Map<String, Color> accentColors = {
    'cyan': Color(0xFF00FFFF),
    'green': Color(0xFF00FF41),
    'purple': Color(0xFFBF00FF),
    'pink': Color(0xFFFF00FF),
    'blue': Color(0xFF0080FF),
    'orange': Color(0xFFFF8000),
    'red': Color(0xFFFF0040),
    'yellow': Color(0xFFFFFF00),
  };

  Color get accentColor => accentColors[_selectedAccentColor] ?? accentColors['cyan']!;

  // Setters
  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void toggleNeonMode() {
    _isNeonMode = !_isNeonMode;
    notifyListeners();
  }

  void setGlowIntensity(double value) {
    _glowIntensity = value.clamp(0.0, 2.0);
    notifyListeners();
  }

  void setAccentColor(String color) {
    if (accentColors.containsKey(color)) {
      _selectedAccentColor = color;
      notifyListeners();
    }
  }

  // Get glow effect based on current settings
  List<Shadow> getGlow(Color color, {double? customBlur}) {
    if (!_isNeonMode) return [];
    final blur = customBlur ?? (10 * _glowIntensity);
    return [
      Shadow(color: color.withValues(alpha: 0.8 * _glowIntensity), blurRadius: blur),
      Shadow(color: color.withValues(alpha: 0.4 * _glowIntensity), blurRadius: blur * 2),
    ];
  }

  BoxShadow getBoxShadow(Color color, {double? customBlur}) {
    if (!_isNeonMode) {
      return BoxShadow(
        color: color.withValues(alpha: 0.2),
        blurRadius: 4,
        spreadRadius: 0,
      );
    }
    final blur = customBlur ?? (15 * _glowIntensity);
    return BoxShadow(
      color: color.withValues(alpha: 0.5 * _glowIntensity),
      blurRadius: blur,
      spreadRadius: 2 * _glowIntensity,
    );
  }
}

