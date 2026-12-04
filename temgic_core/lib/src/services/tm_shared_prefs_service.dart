import 'package:shared_preferences/shared_preferences.dart';

/// Thin wrapper around [SharedPreferences] for non-sensitive local data.
class TmSharedPrefsService {
  final SharedPreferences prefs;

  TmSharedPrefsService(this.prefs);
}
