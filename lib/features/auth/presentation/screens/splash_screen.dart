import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../features/auth/presentation/providers/auth_provider.dart';
import '../widgets/buttons.dart';
import '../widgets/input_fields.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));

    final authProvider = context.read<AuthProvider>();
    final isLoggedIn = await authProvider.checkLoginStatus();

    if (mounted) {
      if (isLoggedIn) {
        final userType = authProvider.currentUser?.userType.name;
        if (userType == 'worker') {
          Navigator.pushReplacementNamed(
            context,
            AppConfig.workerHomeRoute,
          );
        } else {
          Navigator.pushReplacementNamed(
            context,
            AppConfig.clientHomeRoute,
          );
        }
      } else {
        Navigator.pushReplacementNamed(
          context,
          AppConfig.loginRoute,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.gradientPrimary,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(factor: 0.3),
            _buildLogo(),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildAppName(),
            const Spacer(),
            _buildVersion(),
            const SizedBox(height: AppDimensions.spacingXl),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusXxl),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Icon(
        Icons.cleaning_services,
        size: 60,
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildAppName() {
    return Column(
      children: [
        const Text(
          '潔力士',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: AppDimensions.spacingXs),
        Text(
          'CleanLishi',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white.withOpacity(0.9),
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        Text(
          '專業清潔，安心到家',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildVersion() {
    return Text(
      'v${AppConfig.appVersion}',
      style: TextStyle(
        fontSize: 12,
        color: Colors.white.withOpacity(0.6),
      ),
    );
  }
}
