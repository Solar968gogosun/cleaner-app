import 'package:flutter/material.dart';

import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/client/presentation/screens/client_home_screen.dart';
import '../../features/client/presentation/screens/create_order_screen.dart';
import '../../features/worker/presentation/screens/worker_home_screen.dart';
import '../../features/sos/presentation/screens/sos_screen.dart';
import '../../shared/theme/app_theme.dart';

class AppConfig {
  static const String appName = '潔力士';
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';

  static const String apiBaseUrl = 'https://api.cleanlishi.com/v1';
  static const String wsBaseUrl = 'wss://api.cleanlishi.com/ws';

  static const String firebaseProjectId = 'cleanlishi-app';

  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;

  static const int orderListPageSize = 20;
  static const int messageListPageSize = 50;

  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  static const String userTypeKey = 'user_type';

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static const String splashRoute = '/splash';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String homeRoute = '/home';
  static const String clientHomeRoute = '/client/home';
  static const String workerHomeRoute = '/worker/home';
  static const String orderDetailRoute = '/order/detail';
  static const String createOrderRoute = '/order/create';
  static const String profileRoute = '/profile';
  static const String settingsRoute = '/settings';
  static const String sosRoute = '/sos';
  static const String chatRoute = '/chat';
  static const String paymentRoute = '/payment';
  static const String walletRoute = '/wallet';
  static const String earningsRoute = '/earnings';
  static const String verificationRoute = '/verification';
  static const String scheduleRoute = '/schedule';
  static const String trainingRoute = '/training';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splashRoute:
        return _fadeRoute(const SplashScreen(), settings);
      case loginRoute:
        return _fadeRoute(const LoginScreen(), settings);
      case registerRoute:
        return _fadeRoute(const RegisterScreen(), settings);
      case homeRoute:
        return _fadeRoute(const ClientHomeScreen(), settings);
      case clientHomeRoute:
        return _fadeRoute(const ClientHomeScreen(), settings);
      case workerHomeRoute:
        return _fadeRoute(const WorkerHomeScreen(), settings);
      case orderDetailRoute:
        return _fadeRoute(const OrderDetailScreen(), settings);
      case createOrderRoute:
        return _fadeRoute(const CreateOrderScreen(), settings);
      case profileRoute:
        return _fadeRoute(const ProfileScreen(), settings);
      case settingsRoute:
        return _fadeRoute(const SettingsScreen(), settings);
      case sosRoute:
        return _fadeRoute(const SOSScreen(), settings);
      case chatRoute:
        return _fadeRoute(const ChatScreen(), settings);
      case paymentRoute:
        return _fadeRoute(const PaymentScreen(), settings);
      case walletRoute:
        return _fadeRoute(const WalletScreen(), settings);
      case earningsRoute:
        return _fadeRoute(const EarningsScreen(), settings);
      case verificationRoute:
        return _fadeRoute(const VerificationScreen(), settings);
      case scheduleRoute:
        return _fadeRoute(const ScheduleScreen(), settings);
      case trainingRoute:
        return _fadeRoute(const TrainingScreen(), settings);
      default:
        return _fadeRoute(const UnknownScreen(), settings);
    }
  }

  static PageRouteBuilder _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('訂單詳情')),
      body: const Center(child: Text('訂單詳情頁面')),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('個人檔案')),
      body: const Center(child: Text('個人檔案頁面')),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('設定')),
      body: const Center(child: Text('設定頁面')),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('對話')),
      body: const Center(child: Text('對話頁面')),
    );
  }
}

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('付款')),
      body: const Center(child: Text('付款頁面')),
    );
  }
}

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的錢包')),
      body: const Center(child: Text('錢包頁面')),
    );
  }
}

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('收益')),
      body: const Center(child: Text('收益頁面')),
    );
  }
}

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('身份認證')),
      body: const Center(child: Text('認證頁面')),
    );
  }
}

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('排程管理')),
      body: const Center(child: Text('排程頁面')),
    );
  }
}

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('培訓課程')),
      body: const Center(child: Text('培訓頁面')),
    );
  }
}

class UnknownScreen extends StatelessWidget {
  const UnknownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(child: Text('頁面未找到')),
    );
  }
}
