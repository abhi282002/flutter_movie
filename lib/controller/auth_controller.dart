// lib/controllers/auth_controller.dart

import 'package:get/get.dart';
import 'package:mycard/services/Api_service.dart';
import 'package:mycard/storage/storage_services.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final _apiService = ApiService();
  final _storage = StorageService();

  // Observables
  final Rx<User?> _user = Rx<User?>(null);
  final RxBool _isLoading = false.obs;
  final RxBool _isAuthenticated = false.obs;
  final RxString _errorMessage = ''.obs;

  // Getters
  User? get user => _user.value;
  bool get isLoading => _isLoading.value;
  bool get isAuthenticated => _isAuthenticated.value;
  String get errorMessage => _errorMessage.value;

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
  }

  // Check if user is already logged in
  Future<void> _checkAuthStatus() async {
    try {
      final isLoggedIn = _storage.isLoggedIn();

      if (isLoggedIn) {
        _user.value = _storage.getUser();
        _isAuthenticated.value = true;
      }
    } catch (e) {
      _isAuthenticated.value = false;
    }
  }

  // Sign Up
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final authResponse = await _apiService.signUp(
        name: name,
        email: email,
        password: password,
      );

      await _saveAuthData(authResponse);

      _isAuthenticated.value = true;
      _isLoading.value = false;

      return true;
    } catch (e) {
      _isLoading.value = false;
      _errorMessage.value = e.toString();
      return false;
    }
  }

  // Sign In
  Future<bool> signIn({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final authResponse = await _apiService.signIn(
        email: email,
        password: password,
      );

      print('authResponse: $authResponse');

      await _saveAuthData(authResponse, rememberMe: rememberMe);

      _isAuthenticated.value = true;
      _isLoading.value = false;

      return true;
    } catch (e) {
      _isLoading.value = false;
      _errorMessage.value = e.toString();
      return false;
    }
  }

  // Forgot Password
  Future<bool> forgotPassword({required String email}) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      await _apiService.forgotPassword(email: email);

      _isLoading.value = false;
      return true;
    } catch (e) {
      _isLoading.value = false;
      _errorMessage.value = e.toString();
      return false;
    }
  }

  // Reset Password
  Future<bool> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      await _apiService.resetPassword(token: token, newPassword: newPassword);

      _isLoading.value = false;
      return true;
    } catch (e) {
      _isLoading.value = false;
      _errorMessage.value = e.toString();
      return false;
    }
  }

  // Get User Profile from API
  Future<void> fetchUserProfile() async {
    try {
      final profileData = await _apiService.getUserProfile();

      _user.value = profileData;
      await _storage.updateUser(profileData);
    } catch (e) {
      _errorMessage.value = e.toString();
    }
  }

  // Update User Profile
  Future<bool> updateProfile({
    String? firstName,
    String? lastName,
    String? profileImage,
  }) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final data = await _apiService.updateProfile(
        firstName: firstName,
        lastName: lastName,
        profileImage: profileImage,
      );

      final updatedUser = User.fromJson(data);
      _user.value = updatedUser;
      await _storage.updateUser(updatedUser);

      _isLoading.value = false;
      return true;
    } catch (e) {
      _isLoading.value = false;
      _errorMessage.value = e.toString();
      return false;
    }
  }

  // Sign Out
  Future<void> signOut() async {
    try {
      await _apiService.signOut();
    } finally {
      _user.value = null;
      _isAuthenticated.value = false;
      _errorMessage.value = '';
    }
  }

  // Save auth data to storage
  Future<void> _saveAuthData(
    AuthResponse authResponse, {
    bool rememberMe = false,
  }) async {
    _user.value = authResponse.user;

    await _storage.saveAuthData(
      token: authResponse.token,
      user: authResponse.user,
      rememberMe: rememberMe,
    );
  }

  // Clear error message
  void clearError() {
    _errorMessage.value = '';
  }
}
