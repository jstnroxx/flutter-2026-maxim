import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  final SharedPreferencesAsync _prefs;
  bool _dark;
  String? _city;
  String? _hostOverride;

  static const String _hostKey = 'devApiHost';

  SettingsModel(this._prefs, {required this._dark, required this._city});

  bool get dark => _dark;
  String? get city => _city;
  String? get hostOverride => _hostOverride;

  Future<void> setDark(bool val) async {
    _dark = val;
    notifyListeners();

    await _prefs.setBool('darkMode', val);
  }

  Future<void> setCity(String? val) async {
    _city = val;
    notifyListeners();

    if (val != null) {
      await _prefs.setString('cityFilter', val);
    } else {
      await _prefs.remove('cityFilter');
    }
  }

  Future<void> loadHostOverride() async {
    _hostOverride = await _prefs.getString(_hostKey);
    notifyListeners();
  }

  Future<void> setHostOverride(String host) async {
    final String trimmed = host.trim();

    if (trimmed.isEmpty) {
      await _prefs.remove(_hostKey);
      _hostOverride = null;
    } else {
      await _prefs.setString(_hostKey, trimmed);
      _hostOverride = trimmed;
    }

    notifyListeners();
  }
}