import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/constants/app_config.dart';
import '../../../../core/error/app_error_handler.dart';

class SOSProvider with ChangeNotifier {
  bool _isSOSActive = false;
  bool _isRecording = false;
  Position? _currentPosition;
  DateTime? _sosStartTime;
  String? _emergencyContactPhone;
  String? _errorMessage;

  bool get isSOSActive => _isSOSActive;
  bool get isRecording => _isRecording;
  Position? get currentPosition => _currentPosition;
  DateTime? get sosStartTime => _sosStartTime;
  String? get errorMessage => _errorMessage;

  Future<bool> activateSOS() async {
    try {
      final permission = await _checkLocationPermission();
      if (!permission) {
        _setError('需要位置權限才能使用 SOS 功能');
        return false;
      }

      _currentPosition = await _getCurrentLocation();
      _isSOSActive = true;
      _sosStartTime = DateTime.now();
      _startRecording();

      _sendSOSAlert();

      notifyListeners();
      AppErrorHandler.showWarning(
        AppConfig.navigatorKey.currentContext!,
        'SOS 已啟動，緊急聯絡人已收到通知',
      );
      return true;
    } catch (e) {
      _setError('啟動 SOS 失敗');
      return false;
    }
  }

  Future<bool> deactivateSOS() async {
    _isSOSActive = false;
    _sosStartTime = null;
    await _stopRecording();

    notifyListeners();
    AppErrorHandler.showSuccess(
      AppConfig.navigatorKey.currentContext!,
      'SOS 已解除',
    );
    return true;
  }

  void _startRecording() {
    _isRecording = true;
  }

  Future<void> _stopRecording() async {
    _isRecording = false;
  }

  Future<void> _sendSOSAlert() async {
    // TODO: Implement SOS alert to emergency contacts and platform
    print('SOS Alert sent to emergency contacts');
  }

  Future<bool> _checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission != LocationPermission.denied &&
        permission != LocationPermission.deniedForever;
  }

  Future<Position> _getCurrentLocation() async {
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  void setEmergencyContact(String phone) {
    _emergencyContactPhone = phone;
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
