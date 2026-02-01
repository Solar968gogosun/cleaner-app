import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class InputField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int maxLines;
  final String? errorText;

  const InputField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.textPrimary,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingXs),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          validator: validator,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            errorText: errorText,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.spacingMd,
              vertical: AppDimensions.spacingMd,
            ),
          ),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class PhoneInputField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const PhoneInputField({
    super.key,
    required this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return InputField(
      label: '手機號碼',
      hintText: '0912345678',
      controller: controller,
      keyboardType: TextInputType.phone,
      validator: validator,
      prefixIcon: const Icon(Icons.phone_outlined),
    );
  }
}

class PasswordInputField extends StatefulWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String label;
  final String hintText;

  const PasswordInputField({
    super.key,
    required this.controller,
    this.validator,
    this.label = '密碼',
    this.hintText = '請輸入密碼',
  });

  @override
  State<PasswordInputField> createState() => _PasswordInputFieldState();
}

class _PasswordInputFieldState extends State<PasswordInputField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return InputField(
      label: widget.label,
      hintText: widget.hintText,
      controller: widget.controller,
      keyboardType: TextInputType.visiblePassword,
      obscureText: _obscureText,
      validator: widget.validator,
      prefixIcon: const Icon(Icons.lock_outlined),
      suffixIcon: IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        ),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
      ),
    );
  }
}

class VerificationCodeField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSendCode;
  final bool isCodeSent;
  final int? remainingSeconds;

  const VerificationCodeField({
    super.key,
    required this.controller,
    required this.onSendCode,
    this.isCodeSent = false,
    this.remainingSeconds,
  });

  @override
  Widget build(BuildContext context) {
    return InputField(
      label: '驗證碼',
      hintText: '請輸入驗證碼',
      controller: controller,
      keyboardType: TextInputType.number,
      suffixIcon: SizedBox(
        width: 120,
        child: TextButton(
          onPressed: isCodeSent && remainingSeconds != null && remainingSeconds! > 0
              ? null
              : onSendCode,
          child: Text(
            isCodeSent && remainingSeconds != null && remainingSeconds! > 0
                ? '$remainingSeconds 秒後重發'
                : '發送驗證碼',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.primary,
                ),
          ),
        ),
      ),
    );
  }
}
