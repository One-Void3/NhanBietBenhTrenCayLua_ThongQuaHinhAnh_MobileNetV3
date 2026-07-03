import 'package:flutter/material.dart';

/// Simple in-memory locale state manager.
///
/// Default language: Vietnamese (vi).
/// No persistence — state resets on app restart.
class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('vi');

  Locale get locale => _locale;

  /// Returns a display name for the current locale.
  String get displayName {
    switch (_locale.languageCode) {
      case 'vi':
        return 'Tiếng Việt';
      case 'en':
        return 'English';
      default:
        return _locale.languageCode;
    }
  }

  void setLocale(Locale newLocale) {
    if (_locale == newLocale) return;
    _locale = newLocale;
    notifyListeners();
  }
}
