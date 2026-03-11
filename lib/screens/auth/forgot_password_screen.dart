import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/theme.dart';
import '../../providers/auth_provider.dart';
import '../../utils/extensions.dart';
import '../../utils/validators.dart';
import '../../widgets/custom_widgets.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late TextEditingController _emailController;
  final _formKey = GlobalKey<FormState>();
  bool _emailSent = false;

  late AuthProvider _authProvider;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _authProvider = Get.find<AuthProvider>();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleSendReset() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Call Firebase password reset method
    try {
      // await _authProvider.sendPasswordResetEmail(_emailController.text.trim());
      // For now, show success state
      setState(() {
        _emailSent = true;
      });

      Get.snackbar(
        'Success',
        'Password reset email sent to ${_emailController.text}',
        backgroundColor: AppColors.success,
        colorText: AppColors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to send reset email',
        backgroundColor: AppColors.error,
        colorText: AppColors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reset Password'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.xl),

              if (!_emailSent) ...[
                // Heading
                Text(
                  'Forgot Your Password?',
                  style: AppTypography.heading1.copyWith(
                    color: AppColors.textDark,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'No worries! Enter your email address and we\'ll send you a link to reset your password.',
                  style: AppTypography.body.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xl),

                // Email Field
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomTextInput(
                        controller: _emailController,
                        label: 'Email Address',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icons.email_outlined,
                        validator: (value) =>
                            Validators.validateEmail(value ?? ''),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // Send Reset Button
                      Obx(
                        () => CustomButton(
                          label: 'Send Reset Link',
                          isLoading: _authProvider.isLoading.value,
                          onPressed: _handleSendReset,
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                // Success State
                Center(
                  child: Column(
                    children: [
                      const SizedBox(height: AppSpacing.xxxl),
                      Icon(
                        Icons.check_circle_outline,
                        size: 80,
                        color: AppColors.success,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Check Your Email',
                        style: AppTypography.heading1.copyWith(
                          color: AppColors.textDark,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'We\'ve sent a password reset link to\n${_emailController.text}',
                        style: AppTypography.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        'Click the link in the email to reset your password. The link will expire in 1 hour.',
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.xxxl),
                      CustomButton(
                        label: 'Back to Login',
                        onPressed: () => Get.toNamed('/login'),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _emailSent = false;
                            _emailController.clear();
                          });
                        },
                        child: Text(
                          'Didn\'t receive email? Try again',
                          style: AppTypography.bodySemibold.copyWith(
                            color: AppColors.primaryOrange,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: AppSpacing.xl),

              // Back to Login Link
              if (!_emailSent)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => Get.toNamed('/login'),
                      child: Text(
                        '← Back to Login',
                        style: AppTypography.bodySemibold.copyWith(
                          color: AppColors.primaryOrange,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
