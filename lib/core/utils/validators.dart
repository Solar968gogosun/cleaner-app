import 'package:flutter/material.dart';

class Validators {
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return '請輸入手機號碼';
    }

    final phoneRegex = RegExp(r'^09\d{8}$');
    if (!phoneRegex.hasMatch(value)) {
      return '請輸入正確的手機號碼格式';
    }

    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    final emailRegex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );
    if (!emailRegex.hasMatch(value)) {
      return '請輸入正確的 Email 格式';
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return '請輸入密碼';
    }

    if (value.length < 8) {
      return '密碼長度至少 8 個字元';
    }

    if (!value.contains(RegExp(r'[A-Z]'))) {
      return '密碼必須包含至少一個大寫字母';
    }

    if (!value.contains(RegExp(r'[a-z]'))) {
      return '密碼必須包含至少一個小寫字母';
    }

    if (!value.contains(RegExp(r'[0-9]'))) {
      return '密碼必須包含至少一個數字';
    }

    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return '請輸入確認密碼';
    }

    if (value != password) {
      return '兩次輸入的密碼不相符';
    }

    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '請輸入$fieldName';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return '請輸入姓名';
    }

    if (value.length < 2) {
      return '姓名至少 2 個字元';
    }

    if (value.length > 20) {
      return '姓名最多 20 個字元';
    }

    return null;
  }

  static String? validateAddress(String? value) {
    if (value == null || value.isEmpty) {
      return '請輸入地址';
    }

    return null;
  }

  static String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return '請輸入金額';
    }

    final amount = double.tryParse(value);
    if (amount == null || amount <= 0) {
      return '請輸入有效的金額';
    }

    return null;
  }

  static String? validateHours(String? value) {
    if (value == null || value.isEmpty) {
      return '請輸入時數';
    }

    final hours = int.tryParse(value);
    if (hours == null || hours < 1) {
      return '時數至少為 1 小時';
    }

    if (hours > 12) {
      return '單次服務時數最長為 12 小時';
    }

    return null;
  }
}

class Formatters {
  static String formatPhone(String phone) {
    if (phone.length != 10) return phone;
    return '${phone.substring(0, 4)}-${phone.substring(4, 7)}-${phone.substring(7)}';
  }

  static String formatPrice(double price) {
    return 'NT\$ ${price.toStringAsFixed(0)}';
  }

  static String formatDate(DateTime date) {
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }

  static String formatTime(TimeOfDay time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  static String formatDateTime(DateTime dateTime) {
    return '${formatDate(dateTime)} ${formatTime(TimeOfDay.fromDateTime(dateTime))}';
  }

  static String formatDuration(int minutes) {
    if (minutes < 60) {
      return '$minutes 分鐘';
    }
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (mins == 0) {
      return '$hours 小時';
    }
    return '$hours 小時 $mins 分鐘';
  }
}

class Helpers {
  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && uri.hasAuthority;
    } catch (e) {
      return false;
    }
  }

  static String generateOrderNumber() {
    final now = DateTime.now();
    final dateStr =
        '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    final random = (1000 + (9999 - 1000) * (DateTime.now().millisecond / 1000))
        .toInt()
        .toString();
    return 'ORD-$dateStr-$random';
  }

  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadius = 6371.0;
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degToRad(lat1)) *
            cos(_degToRad(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  static double _degToRad(double deg) {
    return deg * (pi / 180);
  }
}
