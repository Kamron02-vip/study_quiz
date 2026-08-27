import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/services/notification_service.dart';
import '../../providers/auth_provider.dart';
import '../../providers/locale_provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final bool _obscurePassword = true;
  final bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final authProvider = context.read<AuthProvider>();

    final success = await authProvider.signUp(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      NotificationService.showMessage(
        context,
        "Ro'yxatdan muvaffaqiyatli o'tdingiz!",
      );

      Navigator.pushReplacementNamed(
        context,
        AppRoutes.mainNav,
      );
    } else {
      NotificationService.showMessage(
        context,
        authProvider.errorMessage ??
            "Ro'yxatdan o'tishda xatolik yuz berdi",
        isError: true,
      );
    }
  }

  Widget _buildPasswordStrengthBadge(BuildContext context, String password) {
    if (password.isEmpty) {
      return const SizedBox.shrink();
    }

    String text;
    Color color;
    IconData icon;

    if (password.length < 6) {
      text = LocalizationHelper.of(context, 'password_weak');
      color = Colors.red;
      icon = Icons.warning_amber_rounded;
    } else if (password.length < 10) {
      text = LocalizationHelper.of(context, 'password_medium');
      color = Colors.orange;
      icon = Icons.info_outline_rounded;
    } else {
      text = LocalizationHelper.of(context, 'password_strong');
      color = Colors.green;
      icon = Icons.check_circle_outline_rounded;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.30),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: color,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(LocalizationHelper.of(context, 'sign_up')),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocalizationHelper.of(context, 'sign_up'),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  LocalizationHelper.of(context, 'sign_up_welcome'),
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 28),

                CustomTextField(
                  controller: _nameController,
                  label: LocalizationHelper.of(context, 'full_name'),
                  hint: 'Kamronbek',
                  prefixIcon: Icons.person_outline,
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return "Ismingizni kiriting";
                    }

                    if (val.trim().length < 3) {
                      return "Ism kamida 3 ta belgidan iborat bo'lsin";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                CustomTextField(
                  controller: _emailController,
                  label: LocalizationHelper.of(context, 'email'),
                  hint: 'example@gmail.com',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.validateEmail,
                ),

                const SizedBox(height: 16),

                CustomTextField(
                  controller: _passwordController,
                  label: LocalizationHelper.of(context, 'password'),
                  hint: '••••••••',
                  prefixIcon: Icons.lock_outline,
                  obscureText: _obscurePassword,
                  onChanged: (val) {
                    setState(() {});
                  },
                  validator: Validators.validatePassword,
                ),

                const SizedBox(height: 8),

                _buildPasswordStrengthBadge(context, _passwordController.text),

                const SizedBox(height: 16),

                CustomTextField(
                  controller: _confirmPasswordController,
                  label: LocalizationHelper.of(context, 'confirm_password'),
                  hint: '••••••••',
                  prefixIcon: Icons.lock_reset_outlined,
                  obscureText: _obscureConfirmPassword,
                  validator: (val) {
                    return Validators.validateConfirmPassword(
                      val,
                      _passwordController.text,
                    );
                  },
                ),

                const SizedBox(height: 32),

                CustomButton(
                  text: LocalizationHelper.of(context, 'register_button'),
                  isLoading: authProvider.isLoading,
                  onPressed: _handleSignUp,
                ),

                const SizedBox(height: 16),

                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      LocalizationHelper.of(context, 'has_account'),
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}