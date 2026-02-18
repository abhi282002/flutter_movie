// lib/services/storage_service.dart

import 'package:get_storage/get_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'dart:convert';
import '../models/user_model.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  final _storage = GetStorage();

  // Storage keys
  static const String _keyToken = 'auth_token';
  static const String _keyUser = 'user_data';
  static const String _keyRememberMe = 'remember_me';

  // Initialize storage (call this in main.dart before runApp)
  static Future<void> init() async {
    await GetStorage.init();
  }

  // Save authentication data
  Future<void> saveAuthData({
    required String token,
    required User user,
    bool rememberMe = false,
  }) async {
    await _storage.write(_keyToken, token);
    await _storage.write(_keyUser, jsonEncode(user.toJson()));
    await _storage.write(_keyRememberMe, rememberMe);
  }

  // Get token
  String? getToken() {
    return _storage.read(_keyToken);
  }

  bool isTokenExpired() {
    final token = getToken();

    if (token == null) return true;

    return JwtDecoder.isExpired(token);
  }

  // Get user data
  User? getUser() {
    final userJson = _storage.read(_keyUser);
    if (userJson == null) return null;

    try {
      return User.fromJson(jsonDecode(userJson));
    } catch (e) {
      return null;
    }
  }

  // Get remember me status
  bool getRememberMe() {
    return _storage.read(_keyRememberMe) ?? false;
  }

  // Update token
  Future<void> updateToken(String token) async {
    await _storage.write(_keyToken, token);
  }

  // Update user data
  Future<void> updateUser(User user) async {
    await _storage.write(_keyUser, jsonEncode(user.toJson()));
  }

  bool isLoggedIn() {
    final token = getToken();
    if (token == null || token.isEmpty) return false;

    if (JwtDecoder.isExpired(token)) {
      clearAuthData(); // auto logout
      return false;
    }

    return true;
  }

  // Clear all auth data (logout)
  Future<void> clearAuthData() async {
    await _storage.remove(_keyToken);
    await _storage.remove(_keyUser);
    await _storage.remove(_keyRememberMe);
  }

  // Clear all storage
  Future<void> clearAll() async {
    await _storage.erase();
  }

  // Save any custom data
  Future<void> write(String key, dynamic value) async {
    await _storage.write(key, value);
  }

  // Read any custom data
  T? read<T>(String key) {
    return _storage.read<T>(key);
  }

  // Remove any custom data
  Future<void> remove(String key) async {
    await _storage.remove(key);
  }

  // Listen to changes
  void listenKey(String key, Function(dynamic) callback) {
    _storage.listenKey(key, callback);
  }
}
