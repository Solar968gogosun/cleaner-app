import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../constants/app_config.dart';
import '../constants/theme_constants.dart';
import 'dio_client.dart';

class ApiResponse<T> {
  final bool success;
  final String? message;
  final T? data;
  final int? statusCode;

  ApiResponse({
    required this.success,
    this.message,
    this.data,
    this.statusCode,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] ?? false,
      message: json['message'],
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      statusCode: json['statusCode'],
    );
  }
}

class ApiError {
  final String code;
  final String message;
  final dynamic details;

  ApiError({
    required this.code,
    required this.message,
    this.details,
  });

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      code: json['code'] ?? 'UNKNOWN_ERROR',
      message: json['message'] ?? '發生未知錯誤',
      details: json['details'],
    );
  }

  static const Map<String, String> _errorMessages = {
    'VALIDATION_ERROR': '輸入資料驗證失敗',
    'AUTH_ERROR': '認證失敗，請重新登入',
    'TOKEN_EXPIRED': '登入已過期，請重新登入',
    'PERMISSION_DENIED': '權限不足',
    'NOT_FOUND': '找不到請求的資源',
    'CONFLICT': '資源衝突',
    'RATE_LIMIT': '請求太頻繁，請稍後再試',
    'SERVER_ERROR': '伺服器錯誤，請稍後再試',
    'NETWORK_ERROR': '網路連線失敗，請檢查網路',
    'UNKNOWN_ERROR': '發生未知錯誤',
  };

  String getLocalizedMessage() {
    return _errorMessages[code] ?? message;
  }
}

class NetworkService {
  final DioClient _dioClient;

  NetworkService(this._dioClient);

  Future<ApiResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic>)? fromJsonT,
    bool requiresAuth = true,
  }) async {
    try {
      if (requiresAuth) {
        await _addAuthHeader();
      }

      final response = await _dioClient.dio.get(
        path,
        queryParameters: queryParameters,
      );

      return _parseResponse<T>(response.data, fromJsonT);
    } on DioException catch (e) {
      return _handleDioError<T>(e);
    } catch (e) {
      return ApiResponse<T>(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<ApiResponse<T>> post<T>(
    String path, {
    dynamic data,
    T Function(Map<String, dynamic>)? fromJsonT,
    bool requiresAuth = true,
  }) async {
    try {
      if (requiresAuth) {
        await _addAuthHeader();
      }

      final response = await _dioClient.dio.post(
        path,
        data: data,
      );

      return _parseResponse<T>(response.data, fromJsonT);
    } on DioException catch (e) {
      return _handleDioError<T>(e);
    } catch (e) {
      return ApiResponse<T>(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<ApiResponse<T>> put<T>(
    String path, {
    dynamic data,
    T Function(Map<String, dynamic>)? fromJsonT,
    bool requiresAuth = true,
  }) async {
    try {
      if (requiresAuth) {
        await _addAuthHeader();
      }

      final response = await _dioClient.dio.put(
        path,
        data: data,
      );

      return _parseResponse<T>(response.data, fromJsonT);
    } on DioException catch (e) {
      return _handleDioError<T>(e);
    } catch (e) {
      return ApiResponse<T>(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<ApiResponse<T>> patch<T>(
    String path, {
    dynamic data,
    T Function(Map<String, dynamic>)? fromJsonT,
    bool requiresAuth = true,
  }) async {
    try {
      if (requiresAuth) {
        await _addAuthHeader();
      }

      final response = await _dioClient.dio.patch(
        path,
        data: data,
      );

      return _parseResponse<T>(response.data, fromJsonT);
    } on DioException catch (e) {
      return _handleDioError<T>(e);
    } catch (e) {
      return ApiResponse<T>(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<ApiResponse<T>> delete<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic>)? fromJsonT,
    bool requiresAuth = true,
  }) async {
    try {
      if (requiresAuth) {
        await _addAuthHeader();
      }

      final response = await _dioClient.dio.delete(
        path,
        queryParameters: queryParameters,
      );

      return _parseResponse<T>(response.data, fromJsonT);
    } on DioException catch (e) {
      return _handleDioError<T>(e);
    } catch (e) {
      return ApiResponse<T>(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<void> _addAuthHeader() async {
    final token = await _dioClient.getToken();
    if (token != null) {
      _dioClient.dio.options.headers['Authorization'] = 'Bearer $token';
    }
  }

  ApiResponse<T> _parseResponse<T>(
    Map<String, dynamic> responseData,
    T Function(Map<String, dynamic>)? fromJsonT,
  ) {
    if (fromJsonT == null) {
      return ApiResponse<T>(
        success: responseData['success'] ?? false,
        message: responseData['message'],
        statusCode: responseData['statusCode'],
      );
    }

    return ApiResponse.fromJson(responseData, fromJsonT);
  }

  ApiResponse<T> _handleDioError<T>(DioException e) {
    String message;
    int? statusCode;

    if (e.response != null) {
      statusCode = e.response!.statusCode;
      final errorData = e.response!.data;
      if (errorData is Map<String, dynamic>) {
        final apiError = ApiError.fromJson(errorData);
        message = apiError.getLocalizedMessage();
      } else {
        message = e.message ?? '發生錯誤';
      }
    } else if (e.type == DioExceptionType.connectionTimeout) {
      message = '連線超時，請檢查網路';
    } else if (e.type == DioExceptionType.receiveTimeout) {
      message = '接收資料超時，請稍後再試';
    } else if (e.type == DioExceptionType.badResponse) {
      message = '伺服器回應異常';
    } else if (e.type == DioExceptionType.cancel) {
      message = '請求已取消';
    } else {
      message = '網路連線失敗，請檢查網路';
    }

    return ApiResponse<T>(
      success: false,
      message: message,
      statusCode: statusCode,
    );
  }
}
