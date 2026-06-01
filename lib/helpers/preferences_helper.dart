import 'package:shared_preferences/shared_preferences.dart';

class PreferencesHelper {
  static const String _userIdKey = 'user_id';
  static const String _userNameKey = 'user_name';
  static const String _userEmailKey = 'user_email';
  static const String _userPhoneKey = 'user_phone';
  static const String _selectedPickupLocationIdKey = 'selected_pickup_location_id';
  static const String _defaultPickupTimeStartKey = 'default_pickup_time_start';
  static const String _defaultPickupTimeEndKey = 'default_pickup_time_end';
  static const String _notificationsEnabledKey = 'notifications_enabled';
  static const String _lastLoginKey = 'last_login';

  late SharedPreferences _preferences;

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  // User Information
  Future<bool> setUserId(String userId) async {
    return await _preferences.setString(_userIdKey, userId);
  }

  String? getUserId() {
    return _preferences.getString(_userIdKey);
  }

  Future<bool> setUserName(String name) async {
    return await _preferences.setString(_userNameKey, name);
  }

  String? getUserName() {
    return _preferences.getString(_userNameKey);
  }

  Future<bool> setUserEmail(String email) async {
    return await _preferences.setString(_userEmailKey, email);
  }

  String? getUserEmail() {
    return _preferences.getString(_userEmailKey);
  }

  Future<bool> setUserPhone(String phone) async {
    return await _preferences.setString(_userPhoneKey, phone);
  }

  String? getUserPhone() {
    return _preferences.getString(_userPhoneKey);
  }

  // Pickup Location Preferences
  Future<bool> setSelectedPickupLocationId(int locationId) async {
    return await _preferences.setInt(_selectedPickupLocationIdKey, locationId);
  }

  int? getSelectedPickupLocationId() {
    return _preferences.getInt(_selectedPickupLocationIdKey);
  }

  // Operational Time Preferences
  Future<bool> setDefaultPickupTimeStart(String time) async {
    return await _preferences.setString(_defaultPickupTimeStartKey, time);
  }

  String? getDefaultPickupTimeStart() {
    return _preferences.getString(_defaultPickupTimeStartKey) ?? '08:00';
  }

  Future<bool> setDefaultPickupTimeEnd(String time) async {
    return await _preferences.setString(_defaultPickupTimeEndKey, time);
  }

  String? getDefaultPickupTimeEnd() {
    return _preferences.getString(_defaultPickupTimeEndKey) ?? '17:00';
  }

  // Notification Settings
  Future<bool> setNotificationsEnabled(bool enabled) async {
    return await _preferences.setBool(_notificationsEnabledKey, enabled);
  }

  bool isNotificationsEnabled() {
    return _preferences.getBool(_notificationsEnabledKey) ?? true;
  }

  // Last Login
  Future<bool> setLastLogin(DateTime dateTime) async {
    return await _preferences.setString(_lastLoginKey, dateTime.toIso8601String());
  }

  DateTime? getLastLogin() {
    final String? dateString = _preferences.getString(_lastLoginKey);
    if (dateString != null) {
      return DateTime.parse(dateString);
    }
    return null;
  }

  // Clear all preferences (untuk logout)
  Future<bool> clearAllPreferences() async {
    return await _preferences.clear();
  }

  // Check if user is logged in
  bool isUserLoggedIn() {
    return getUserId() != null && getUserEmail() != null;
  }
}
