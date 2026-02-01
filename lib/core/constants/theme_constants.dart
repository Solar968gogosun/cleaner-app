import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF00C896);
  static const Color primaryDark = Color(0xFF009F75);
  static const Color primaryLight = Color(0xFF4DDAB8);

  static const Color secondary = Color(0xFF5C6BC0);
  static const Color secondaryDark = Color(0xFF3F51B5);
  static const Color secondaryLight = Color(0xFF7986CB);

  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFFFF);

  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  static const Color divider = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFE0E0E0);

  static const Color workerBadge = Color(0xFF00C896);
  static const Color clientBadge = Color(0xFF5C6BC0);
  static const Color sosRed = Color(0xFFE53935);
  static const Color onlineGreen = Color(0xFF43A047);

  static const List<Color> gradientPrimary = [
    Color(0xFF00C896),
    Color(0xFF00E5B0),
  ];
}

class AppTextStyles {
  static const TextStyle displayLarge = TextStyle(
    fontSize: 57,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.25,
  );

  static const TextStyle displayMedium = TextStyle(
    fontSize: 45,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle displaySmall = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle headlineLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle titleLarge = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
  );
}

class AppDimensions {
  static const double spacingXxs = 4.0;
  static const double spacingXs = 8.0;
  static const double spacingSm = 12.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;

  static const double cornerRadiusSm = 4.0;
  static const double cornerRadiusMd = 8.0;
  static const double cornerRadiusLg = 12.0;
  static const double cornerRadiusXl = 16.0;
  static const double cornerRadiusXxl = 24.0;

  static const double buttonHeightSm = 36.0;
  static const double buttonHeightMd = 48.0;
  static const double buttonHeightLg = 56.0;

  static const double iconSizeSm = 16.0;
  static const double iconSizeMd = 24.0;
  static const double iconSizeLg = 32.0;
  static const double iconSizeXl = 48.0;

  static const double avatarSizeSm = 32.0;
  static const double avatarSizeMd = 48.0;
  static const double avatarSizeLg = 64.0;
  static const double avatarSizeXl = 96.0;

  static const double cardElevation = 2.0;
  static const double bottomNavHeight = 80.0;
  static const double appBarHeight = 60.0;
}

class AppStrings {
  static const String appName = '潔力士';
  static const String tagline = '專業清潔，安心到家';

  static const String welcomeTitle = '歡迎使用潔力士';
  static const String welcomeSubtitle = '專業清潔服務，讓家煥然一新';

  static const String loginTitle = '登入';
  static const String loginSubtitle = '輸入您的帳號密碼';

  static const String registerTitle = '註冊';
  static const String registerSubtitle = '建立您的帳號';

  static const String phonePlaceholder = '手機號碼';
  static const String passwordPlaceholder = '密碼';
  static const String confirmPasswordPlaceholder = '確認密碼';
  static const String verificationCodePlaceholder = '驗證碼';

  static const String loginButton = '登入';
  static const String registerButton = '註冊';
  static const String sendCodeButton = '發送驗證碼';
  static const String nextButton = '下一步';
  static const String submitButton = '提交';
  static const String cancelButton = '取消';
  static const String confirmButton = '確認';

  static const String forgotPassword = '忘記密碼？';
  static const String noAccount = '還沒有帳號？';
  static const String hasAccount = '已經有帳號？';

  static const String registerNow = '立即註冊';
  static const String loginNow = '立即登入';

  static const String serviceTypes = '服務類型';
  static const String selectService = '選擇服務';
  static const String selectDate = '選擇日期';
  static const String selectTime = '選擇時間';
  static const String selectAddress = '選擇地址';

  static const String hourlyClean = '鐘點清潔';
  static const String deepClean = '深度清潔';
  static const String maintenance = '定期保養';
  static const String annualClean = '大掃除';
  static const String organizing = '收納整理';

  static const String sosTitle = 'SOS 求救';
  static const String sosSubtitle = '緊急情況，一鍵求救';

  static const String myOrders = '我的訂單';
  static const String myWallet = '我的錢包';
  static const String myProfile = '個人檔案';
  static const String settings = '設定';

  static const String workerMode = '清潔工模式';
  static const String clientMode = '客戶模式';
}
