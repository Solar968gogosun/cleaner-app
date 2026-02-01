import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_config.dart';
import '../../../../core/error/app_error_handler.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/logger.dart';
import '../../data/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';

class AuthProvider with ChangeNotifier {
  final AuthRepository _repository;

  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  AuthProvider(this._repository);

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;
  bool get isVerified => _currentUser?.isVerified ?? false;
  bool get isWorker => _currentUser?.isWorker ?? false;
  bool get isClient => _currentUser?.isClient ?? false;
  String? get errorMessage => _errorMessage;

  Future<bool> login(String phone, String password) async {
    _setLoading(true);
    _clearError();

    Logger.d('Attempting login for phone: $phone');

    final response = await _repository.login(phone, password);

    if (response.success && response.data != null) {
      await _saveTokens(response.data!);
      await fetchCurrentUser();
      _setLoading(false);
      Logger.i('Login successful for user: ${_currentUser?.id}');
      return true;
    } else {
      _setError(response.message ?? '登入失敗');
      _setLoading(false);
      Logger.e('Login failed: ${response.message}');
      return false;
    }
  }

  Future<bool> register(RegisterRequest request) async {
    _setLoading(true);
    _clearError();

    Logger.d('Attempting registration for phone: ${request.phone}');

    final response = await _repository.register(request);

    if (response.success && response.data != null) {
      await _saveTokens(response.data!);
      await fetchCurrentUser();
      _setLoading(false);
      Logger.i('Registration successful for user: ${_currentUser?.id}');
      return true;
    } else {
      _setError(response.message ?? '註冊失敗');
      _setLoading(false);
      Logger.e('Registration failed: ${response.message}');
      return false;
    }
  }

  Future<bool> logout() async {
    _setLoading(true);

    Logger.d('Attempting logout');

    await _repository.logout();
    await _clearTokens();
    _currentUser = null;

    _setLoading(false);
    Logger.i('Logout successful');
    return true;
  }

  Future<bool> fetchCurrentUser() async {
    if (!await _hasToken()) {
      _currentUser = null;
      return false;
    }

    _setLoading(true);

    final response = await _repository.getCurrentUser();

    if (response.success && response.data != null) {
      _currentUser = response.data;
      _setLoading(false);
      return true;
    } else {
      _currentUser = null;
      await _clearTokens();
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateProfile(UserProfile profile) async {
    _setLoading(true);
    _clearError();

    final response = await _repository.updateProfile(profile);

    if (response.success) {
      await fetchCurrentUser();
      _setLoading(false);
      AppErrorHandler.showSuccess(
        AppConfig.navigatorKey.currentContext!,
        '個人檔案更新成功',
      );
      return true;
    } else {
      _setError(response.message ?? '更新失敗');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> submitVerification(VerificationRequest request) async {
    _setLoading(true);
    _clearError();

    final response = await _repository.submitVerification(request);

    if (response.success) {
      await fetchCurrentUser();
      _setLoading(false);
      AppErrorHandler.showSuccess(
        AppConfig.navigatorKey.currentContext!,
        '認證資料已提交，審核中',
      );
      return true;
    } else {
      _setError(response.message ?? '提交失敗');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> sendVerificationCode(String phone) async {
    _setLoading(true);
    _clearError();

    final response = await _repository.sendVerificationCode(phone);

    if (response.success) {
      _setLoading(false);
      AppErrorHandler.showSuccess(
        AppConfig.navigatorKey.currentContext!,
        '驗證碼已發送',
      );
      return true;
    } else {
      _setError(response.message ?? '發送失敗');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> checkPhoneExists(String phone) async {
    final response = await _repository.checkPhoneExists(phone);
    return response.data ?? false;
  }

  Future<bool> checkLoginStatus() async {
    if (!await _hasToken()) {
      return false;
    }
    return await fetchCurrentUser();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> _saveTokens(AuthTokens tokens) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConfig.accessTokenKey, tokens.accessToken);
    await prefs.setString(AppConfig.refreshTokenKey, tokens.refreshToken);
    await prefs.setString(AppConfig.userIdKey, _currentUser?.id ?? '');
    await prefs.setString(AppConfig.userTypeKey, _currentUser?.userType.name ?? '');
  }

  Future<void> _clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConfig.accessTokenKey);
    await prefs.remove(AppConfig.refreshTokenKey);
    await prefs.remove(AppConfig.userIdKey);
    await prefs.remove(AppConfig.userTypeKey);
  }

  Future<bool> _hasToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppConfig.accessTokenKey);
    return token != null && token.isNotEmpty;
  }
}
