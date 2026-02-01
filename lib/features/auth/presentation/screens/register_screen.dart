import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/utils/validators.dart';
import '../../../features/auth/domain/entities/user_entity.dart';
import '../../../features/auth/presentation/providers/auth_provider.dart';
import '../widgets/buttons.dart';
import '../widgets/input_fields.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _phoneController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  UserType _userType = UserType.client;

  @override
  void dispose() {
    _phoneController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final request = RegisterRequest(
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
      confirmPassword: _confirmPasswordController.text,
      name: _nameController.text.trim(),
      userType: _userType,
    );

    final success = await authProvider.register(request);

    if (success && mounted) {
      Navigator.pushReplacementNamed(
        context,
        AppConfig.verificationRoute,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('註冊'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.spacingLg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTitle(),
                const SizedBox(height: AppDimensions.spacingXl),
                _buildUserTypeSelector(),
                const SizedBox(height: AppDimensions.spacingLg),
                _buildRegisterForm(),
                const SizedBox(height: AppDimensions.spacingLg),
                _buildTermsCheckbox(),
                const SizedBox(height: AppDimensions.spacingLg),
                _buildRegisterButton(),
                const SizedBox(height: AppDimensions.spacingXl),
                _buildLoginLink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '建立帳號',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingXs),
        Text(
          '填寫以下資料完成註冊',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
      ],
    );
  }

  Widget _buildUserTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '註冊身份',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.textPrimary,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingSm),
        Row(
          children: [
            Expanded(
              child: _buildUserTypeCard(
                icon: Icons.person_outline,
                title: '我是客戶',
                subtitle: '預約清潔服務',
                isSelected: _userType == UserType.client,
                onTap: () => setState(() => _userType = UserType.client),
              ),
            ),
            const SizedBox(width: AppDimensions.spacingMd),
            Expanded(
              child: _buildUserTypeCard(
                icon: Icons.cleaning_services,
                title: '我是清潔工',
                subtitle: '接單賺取收入',
                isSelected: _userType == UserType.worker,
                onTap: () => setState(() => _userType = UserType.worker),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUserTypeCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spacingMd),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.background,
          borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
            ),
            const SizedBox(height: AppDimensions.spacingXs),
            Text(
              title,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: isSelected ? AppColors.primary : AppColors.textPrimary,
                  ),
            ),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRegisterForm() {
    return Column(
      children: [
        PhoneInputField(
          controller: _phoneController,
          validator: Validators.validatePhone,
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        InputField(
          label: '姓名',
          hintText: '請輸入您的姓名',
          controller: _nameController,
          validator: Validators.validateName,
          prefixIcon: const Icon(Icons.person_outlined),
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        _buildPasswordField(),
        const SizedBox(height: AppDimensions.spacingMd),
        _buildConfirmPasswordField(),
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
      validator: Validators.validatePassword,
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

  Widget _buildConfirmPasswordField() {
    return InputField(
      label: '確認密碼',
      hintText: '請再次輸入密碼',
      controller: _confirmPasswordController,
      keyboardType: TextInputType.visiblePassword,
      obscureText: _obscurePassword,
      validator: (value) =>
          Validators.validateConfirmPassword(value, _passwordController.text),
      prefixIcon: const Icon(Icons.lock_outlined),
    );
  }

  Widget _buildTermsCheckbox() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: true,
          onChanged: (value) {},
          activeColor: AppColors.primary,
        ),
        Expanded(
          child: RichText(
            text: TextSpan(
              text: '我已閱讀並同意',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
              children: [
                TextSpan(
                  text: ' 服務條款',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.primary,
                      ),
                ),
                TextSpan(
                  text: ' 與',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                TextSpan(
                  text: ' 隱私政策',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.primary,
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterButton() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return PrimaryButton(
          text: '註冊',
          isLoading: authProvider.isLoading,
          onPressed: _handleRegister,
        );
      },
    );
  }

  Widget _buildLoginLink() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: '已經有帳號？',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
          children: [
            TextSpan(
              text: ' 立即登入',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  Navigator.pop(context);
                },
            ),
          ],
        ),
      ),
    );
  }
}
