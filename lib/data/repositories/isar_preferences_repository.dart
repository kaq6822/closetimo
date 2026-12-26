import 'package:isar_plus/isar_plus.dart';

import '../models/user_preferences.dart';
import 'preferences_repository.dart';

class IsarPreferencesRepository implements PreferencesRepository {
  IsarPreferencesRepository({required Isar isar}) : _isar = isar;

  final Isar _isar;

  @override
  Stream<UserPreferences> watch() async* {
    final initial = _isar.userPreferences.get(UserPreferences.singletonId);
    yield initial ?? UserPreferences.defaults();
    await for (final _ in _isar.userPreferences.watchLazy()) {
      final p = _isar.userPreferences.get(UserPreferences.singletonId);
      yield p ?? UserPreferences.defaults();
    }
  }

  Future<void> _mutate(void Function(UserPreferences) edit) async {
    _isar.write((isar) {
      final cur =
          isar.userPreferences.get(UserPreferences.singletonId) ??
          UserPreferences.defaults();
      edit(cur);
      isar.userPreferences.put(cur);
    });
  }

  @override
  Future<void> setNotifWash(bool v) => _mutate((p) => p.notifWash = v);

  @override
  Future<void> setNotifWeekly(bool v) => _mutate((p) => p.notifWeekly = v);

  @override
  Future<void> setNotifUnworn(bool v) => _mutate((p) => p.notifUnworn = v);

  @override
  Future<void> setNotifMinutes(int minutes) async {
    RangeError.checkValueInInterval(minutes, 0, 24 * 60 - 1, 'minutes');
    await _mutate((p) => p.notifMinutes = minutes);
  }

  @override
  Future<void> setAccent(String accentKey) =>
      _mutate((p) => p.accent = accentKey);

  @override
  Future<void> setLastTab(String tab) => _mutate((p) => p.lastTab = tab);

  @override
  Future<void> setRemoveBackground(bool v) =>
      _mutate((p) => p.removeBackground = v);

  @override
  Future<void> setOnDeviceAi(bool v) => _mutate((p) => p.onDeviceAi = v);
}
