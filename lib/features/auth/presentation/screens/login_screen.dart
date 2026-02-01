import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/utils/validators.dart';
import '../../../features/auth/presentation/providers/auth_provider.dart';
import '../widgets/buttons.dart';
import '../widgets/input_fields.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.login(
      _phoneController.text.trim(),
      _passwordController.text,
    );

    if (success && mounted) {
      final userType = authProvider.currentUser?.userType.name;
      Navigator.pushReplacementNamed(
        context,
        userType == 'worker'
            ? AppConfig.workerHomeRoute
            : AppConfig.clientHomeRoute,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.spacingLg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppDimensions.spacingXl),
                _buildWelcomeText(),
                const SizedBox(height: AppDimensions.spacingXxl),
                _buildLoginForm(),
                const SizedBox(height: AppDimensions.spacingXl),
                _buildForgotPassword(),
                const Spacer(),
                _buildRegisterLink(),
                const SizedBox(height: AppDimensions.spacingLg),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '歡迎回來',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingXs),
        Text(
          '登入您的帳號',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    return Column(
      children: [
        PhoneInputField(
          controller: _phoneController,
          validator: Validators.validatePhone,
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        _buildPasswordField(),
        const SizedBox(height: AppDimensions.spacingLg),
        _buildLoginButton(),
      ],
    );
  }

  Widget _buildPasswordField() {
    return InputField(
      label: '密碼',
      hintText: '請輸入密碼',
      controller: _passwordController,
      keyboardType: TextInputType.visiblePassword,
      obscureText: _obscurePassword,
      validator: (value) => Validators.validateRequired(value, '密碼'),
      prefixIcon: const Icon(Icons.lock_outlined),
      suffixIcon: IconButton(
        icon: Icon(
          _obscurePassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
        ),
        onPressed: () {
          setState(() {
            _obscurePassword = !_obscurePassword;
          });
        },
      ),
    );
  }

  Widget _buildLoginButton() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return PrimaryButton(
          text: '登入',
          isLoading: authProvider.isLoading,
          onPressed: _handleLogin,
        );
      },
    );
  }

  Widget _buildForgotPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          Navigator.pushNamed(context, AppConfig.settingsRoute);
        },
        child: Text(
          '忘記密碼？',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.primary,
              ),
        ),
      ),
    );
  }

  Widget _buildRegisterLink() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: '還沒有帳號？',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
          children: [
            TextSpan(
              text: ' 立即註冊',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  Navigator.pushNamed(context, AppConfig.registerRoute);
                },
            ),
          ],
        ),
      ),
    );
  }
}
