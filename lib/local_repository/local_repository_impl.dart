part of 'local_repository.dart';

class LocalRepositoryImpl extends LocalRepository {
  final SharedPreferences _prefs;

  LocalRepositoryImpl(this._prefs);

  @override
  Future<bool> setData(LocalStorageKey key, dynamic value) async {
    // Save data based on type
    switch (value.runtimeType) {
      case const (String):
        return _prefs.setString(key.name, value as String);
      case const (int):
        return _prefs.setInt(key.name, value as int);
      case const (double):
        return _prefs.setDouble(key.name, value as double);
      case const (bool):
        return _prefs.setBool(key.name, value as bool);
      default:
        return _prefs.setString(key.name, value.toString());
    }
  }

  @override
  Future<dynamic> getData(LocalStorageKey key) async {
    return _prefs.get(key.name);
  }

  @override
  Future<bool> clearSpecificKey(LocalStorageKey key) async {
    return _prefs.remove(key.name);
  }

  @override
  Future<bool> setMapData(
    LocalStorageKey key,
    Map<String, dynamic> value,
  ) async {
    String jsonString = jsonEncode(value);
    return await _prefs.setString(key.name, jsonString);
  }

  @override
  Future<Map<String, dynamic>?> getMapData(LocalStorageKey key) async {
    String? jsonString = _prefs.getString(key.name);

    if (jsonString == null) return null;

    try {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearLoginData() async {
    await clearSpecificKey(LocalStorageKey.bearerToken);
    await clearSpecificKey(LocalStorageKey.userData);
  }
}
