import 'package:flutter/material.dart';

import '../../../../core/error/app_error_handler.dart';
import '../../domain/entities/order_entity.dart';

class OrderProvider with ChangeNotifier {
  List<Order> _orders = [];
  List<Order> _availableOrders = [];
  Order? _currentOrder;
  bool _isLoading = false;
  String? _errorMessage;
  int _currentPage = 1;
  bool _hasMoreOrders = true;

  List<Order> get orders => _orders;
  List<Order> get availableOrders => _availableOrders;
  Order? get currentOrder => _currentOrder;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasMoreOrders => _hasMoreOrders;

  Future<bool> fetchOrders({
    OrderStatus? status,
    bool isWorker = false,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final response = isWorker
          ? await _fetchWorkerOrders(status)
          : await _fetchClientOrders(status);

      if (response.success && response.data != null) {
        if (_currentPage == 1) {
          _orders = response.data!;
        } else {
          _orders.addAll(response.data!);
        }
        _hasMoreOrders = response.data!.length >= 20;
        _setLoading(false);
        return true;
      } else {
        _setError(response.message ?? '取得訂單失敗');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('取得訂單發生錯誤');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> fetchAvailableOrders({
    double? latitude,
    double? longitude,
    ServiceType? serviceType,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _fetchAvailableOrders(
        latitude: latitude,
        longitude: longitude,
        serviceType: serviceType,
      );

      if (response.success && response.data != null) {
        _availableOrders = response.data!;
        _setLoading(false);
        return true;
      } else {
        _setError(response.message ?? '取得可接訂單失敗');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('取得可接訂單發生錯誤');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> fetchOrderDetail(String orderId) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _fetchOrderDetail(orderId);

      if (response.success && response.data != null) {
        _currentOrder = response.data;
        _setLoading(false);
        return true;
      } else {
        _setError(response.message ?? '取得訂單詳情失敗');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('取得訂單詳情發生錯誤');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> createOrder(CreateOrderRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _createOrder(request);

      if (response.success) {
        _setLoading(false);
        AppErrorHandler.showSuccess(
          AppConfig.navigatorKey.currentContext!,
          '訂單已發布',
        );
        return true;
      } else {
        _setError(response.message ?? '發布訂單失敗');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('發布訂單發生錯誤');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> acceptOrder(String orderId) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _acceptOrder(orderId);

      if (response.success) {
        await fetchOrderDetail(orderId);
        _setLoading(false);
        AppErrorHandler.showSuccess(
          AppConfig.navigatorKey.currentContext!,
          '接單成功',
        );
        return true;
      } else {
        _setError(response.message ?? '接單失敗');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('接單發生錯誤');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateOrderStatus(
    String orderId,
    OrderStatus newStatus,
  ) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _updateOrderStatus(orderId, newStatus);

      if (response.success) {
        await fetchOrderDetail(orderId);
        _setLoading(false);
        return true;
      } else {
        _setError(response.message ?? '更新訂單狀態失敗');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('更新訂單狀態發生錯誤');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> submitReview(
    String orderId,
    double rating,
    String comment,
  ) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _submitReview(orderId, rating, comment);

      if (response.success) {
        await fetchOrderDetail(orderId);
        _setLoading(false);
        AppErrorHandler.showSuccess(
          AppConfig.navigatorKey.currentContext!,
          '評價已提交',
        );
        return true;
      } else {
        _setError(response.message ?? '提交評價失敗');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('提交評價發生錯誤');
      _setLoading(false);
      return false;
    }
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

  void resetPagination() {
    _currentPage = 1;
    _hasMoreOrders = true;
    notifyListeners();
  }

  void loadMoreOrders() {
    if (_hasMoreOrders && !_isLoading) {
      _currentPage++;
      fetchOrders();
    }
  }

  Future<ApiResponse<List<Order>>> _fetchWorkerOrders(
    OrderStatus? status,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    return ApiResponse(
      success: true,
      data: [],
    );
  }

  Future<ApiResponse<List<Order>>> _fetchClientOrders(
    OrderStatus? status,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    return ApiResponse(
      success: true,
      data: [],
    );
  }

  Future<ApiResponse<List<Order>>> _fetchAvailableOrders({
    double? latitude,
    double? longitude,
    ServiceType? serviceType,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return ApiResponse(
      success: true,
      data: [],
    );
  }

  Future<ApiResponse<Order>> _fetchOrderDetail(String orderId) async {
    await Future.delayed(const Duration(seconds: 1));
    return ApiResponse(
      success: true,
      data: null,
    );
  }

  Future<ApiResponse<void>> _createOrder(CreateOrderRequest request) async {
    await Future.delayed(const Duration(seconds: 1));
    return ApiResponse(success: true);
  }

  Future<ApiResponse<void>> _acceptOrder(String orderId) async {
    await Future.delayed(const Duration(seconds: 1));
    return ApiResponse(success: true);
  }

  Future<ApiResponse<void>> _updateOrderStatus(
    String orderId,
    OrderStatus newStatus,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    return ApiResponse(success: true);
  }

  Future<ApiResponse<void>> _submitReview(
    String orderId,
    double rating,
    String comment,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    return ApiResponse(success: true);
  }
}

class CreateOrderRequest {
  final ServiceType serviceType;
  final String address;
  final double latitude;
  final double longitude;
  final DateTime scheduledDate;
  final String scheduledTime;
  final int estimatedHours;
  final String? specialInstructions;
  final List<String> extraOptions;

  CreateOrderRequest({
    required this.serviceType,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.scheduledDate,
    required this.scheduledTime,
    required this.estimatedHours,
    this.specialInstructions,
    this.extraOptions = const [],
  });

  Map<String, dynamic> toJson() => {
        'serviceType': serviceType.name,
        'address': address,
        'latitude': latitude,
        'longitude': longitude,
        'scheduledDate': scheduledDate.toIso8601String(),
        'scheduledTime': scheduledTime,
        'estimatedHours': estimatedHours,
        'specialInstructions': specialInstructions,
        'extraOptions': extraOptions,
      };
}
