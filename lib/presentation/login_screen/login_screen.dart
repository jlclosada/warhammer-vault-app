import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/biometric_prompt.dart';
import './widgets/login_form_field.dart';
import './widgets/login_header.dart';
import './widgets/social_login_button.dart';
import 'widgets/biometric_prompt.dart';
import 'widgets/login_form_field.dart';
import 'widgets/login_header.dart';
import 'widgets/social_login_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _showBiometricPrompt = false;
  bool _rememberMe = false;
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  // Mock credentials for testing
  final Map<String, String> _mockCredentials = {
    'admin@warhammer.vault': 'Imperial123!',
    'collector@warhammer.vault': 'Chaos456!',
    'trader@warhammer.vault': 'Ork789!',
  };

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _slideController.forward();
    _checkBiometricAvailability();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _checkBiometricAvailability() async {
    // Simulate checking biometric availability
    await Future.delayed(const Duration(milliseconds: 500));
    // Biometric check would be implemented here
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  bool _isFormValid() {
    return _emailController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty &&
        _validateEmail(_emailController.text) == null &&
        _validatePassword(_passwordController.text) == null;
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    HapticFeedback.lightImpact();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      final email = _emailController.text.trim();
      final password = _passwordController.text;

      // Check mock credentials
      if (_mockCredentials.containsKey(email) &&
          _mockCredentials[email] == password) {
        HapticFeedback.heavyImpact();

        Fluttertoast.showToast(
          msg: "Login successful! Welcome to Warhammer Vault",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppTheme.successForest,
          textColor: AppTheme.textPrimary,
        );

        // Check if biometric should be offered
        if (_rememberMe) {
          _showBiometricSetup();
        } else {
          _navigateToCollection();
        }
      } else {
        _showLoginError();
      }
    } catch (e) {
      _showLoginError();
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showLoginError() {
    HapticFeedback.heavyImpact();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.dialogBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'error_outline',
              color: AppTheme.errorCrimson,
              size: 24,
            ),
            SizedBox(width: 2.w),
            Text(
              'Authentication Failed',
              style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.textPrimary,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Invalid credentials. Please check your email and password.',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
            SizedBox(height: 2.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Test Credentials:',
                    style: AppTheme.darkTheme.textTheme.labelMedium?.copyWith(
                      color: AppTheme.accentImperialGold,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  ..._mockCredentials.entries.map((entry) => Padding(
                        padding: EdgeInsets.only(bottom: 0.5.h),
                        child: Text(
                          '${entry.key} / ${entry.value}',
                          style: AppTheme.dataTextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Try Again',
              style: TextStyle(color: AppTheme.accentImperialGold),
            ),
          ),
        ],
      ),
    );
  }

  void _showBiometricSetup() {
    setState(() {
      _showBiometricPrompt = true;
    });
  }

  void _navigateToCollection() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/collection-dashboard',
      (route) => false,
    );
  }

  Future<void> _handleSocialLogin(String provider) async {
    HapticFeedback.lightImpact();

    Fluttertoast.showToast(
      msg: "$provider login coming soon!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.warningDarkGold,
      textColor: AppTheme.textPrimary,
    );
  }

  void _handleForgotPassword() {
    HapticFeedback.lightImpact();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.dialogBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Password Recovery',
          style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
            color: AppTheme.textPrimary,
          ),
        ),
        content: Text(
          'Password recovery feature will be available soon. Please use the test credentials provided.',
          style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'OK',
              style: TextStyle(color: AppTheme.accentImperialGold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryObsidian,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // Header
                  const LoginHeader(),

                  // Form Content
                  SlideTransition(
                    position: _slideAnimation,
                    child: Padding(
                      padding: EdgeInsets.all(6.w),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 3.h),

                            // Welcome Text
                            Text(
                              'Welcome Back, Commander',
                              style: AppTheme.darkTheme.textTheme.headlineSmall
                                  ?.copyWith(
                                color: AppTheme.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              'Access your imperial collection and marketplace',
                              style: AppTheme.darkTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            SizedBox(height: 4.h),

                            // Email Field
                            LoginFormField(
                              label: 'Email Address',
                              hint: 'Enter your email',
                              prefixIcon: Icons.email_outlined,
                              controller: _emailController,
                              validator: _validateEmail,
                              keyboardType: TextInputType.emailAddress,
                              enabled: !_isLoading,
                            ),
                            SizedBox(height: 3.h),

                            // Password Field
                            LoginFormField(
                              label: 'Password',
                              hint: 'Enter your password',
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              controller: _passwordController,
                              validator: _validatePassword,
                              enabled: !_isLoading,
                            ),
                            SizedBox(height: 2.h),

                            // Remember Me & Forgot Password
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: Checkbox(
                                        value: _rememberMe,
                                        onChanged: _isLoading
                                            ? null
                                            : (value) {
                                                setState(() {
                                                  _rememberMe = value ?? false;
                                                });
                                                HapticFeedback.selectionClick();
                                              },
                                      ),
                                    ),
                                    SizedBox(width: 2.w),
                                    Text(
                                      'Remember me',
                                      style: AppTheme
                                          .darkTheme.textTheme.bodySmall
                                          ?.copyWith(
                                        color: AppTheme.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  onTap:
                                      _isLoading ? null : _handleForgotPassword,
                                  child: Text(
                                    'Forgot Password?',
                                    style: AppTheme
                                        .darkTheme.textTheme.bodySmall
                                        ?.copyWith(
                                      color: AppTheme.accentImperialGold,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4.h),

                            // Login Button
                            SizedBox(
                              width: double.infinity,
                              height: 7.h,
                              child: ElevatedButton(
                                onPressed: (_isFormValid() && !_isLoading)
                                    ? _handleLogin
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _isFormValid()
                                      ? AppTheme.accentImperialGold
                                      : AppTheme.textTertiary,
                                  foregroundColor: AppTheme.primaryObsidian,
                                  elevation: _isFormValid() ? 4 : 0,
                                  shadowColor: AppTheme.accentImperialGold
                                      .withValues(alpha: 0.3),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: _isLoading
                                    ? SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            AppTheme.primaryObsidian,
                                          ),
                                        ),
                                      )
                                    : Text(
                                        'LOGIN',
                                        style: AppTheme
                                            .darkTheme.textTheme.labelLarge
                                            ?.copyWith(
                                          color: AppTheme.primaryObsidian,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 1,
                                        ),
                                      ),
                              ),
                            ),
                            SizedBox(height: 4.h),

                            // Divider
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 1,
                                    color: AppTheme.dividerColor,
                                  ),
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 4.w),
                                  child: Text(
                                    'Or continue with',
                                    style: AppTheme
                                        .darkTheme.textTheme.bodySmall
                                        ?.copyWith(
                                      color: AppTheme.textTertiary,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 1,
                                    color: AppTheme.dividerColor,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3.h),

                            // Social Login Buttons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                SocialLoginButton(
                                  provider: 'Google',
                                  icon: Icons.g_mobiledata,
                                  onPressed: () => _handleSocialLogin('Google'),
                                  isLoading: false,
                                ),
                                SocialLoginButton(
                                  provider: 'Apple',
                                  icon: Icons.apple,
                                  onPressed: () => _handleSocialLogin('Apple'),
                                  isLoading: false,
                                ),
                                SocialLoginButton(
                                  provider: 'Facebook',
                                  icon: Icons.facebook,
                                  onPressed: () =>
                                      _handleSocialLogin('Facebook'),
                                  isLoading: false,
                                ),
                              ],
                            ),
                            SizedBox(height: 4.h),

                            // Sign Up Link
                            Center(
                              child: RichText(
                                text: TextSpan(
                                  text: 'New user? ',
                                  style: AppTheme.darkTheme.textTheme.bodyMedium
                                      ?.copyWith(
                                    color: AppTheme.textSecondary,
                                  ),
                                  children: [
                                    WidgetSpan(
                                      child: GestureDetector(
                                        onTap: () {
                                          HapticFeedback.lightImpact();
                                          Fluttertoast.showToast(
                                            msg: "Sign up feature coming soon!",
                                            toastLength: Toast.LENGTH_SHORT,
                                            gravity: ToastGravity.BOTTOM,
                                            backgroundColor:
                                                AppTheme.warningDarkGold,
                                            textColor: AppTheme.textPrimary,
                                          );
                                        },
                                        child: Text(
                                          'Sign Up',
                                          style: AppTheme
                                              .darkTheme.textTheme.bodyMedium
                                              ?.copyWith(
                                            color: AppTheme.accentImperialGold,
                                            fontWeight: FontWeight.w600,
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor:
                                                AppTheme.accentImperialGold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 3.h),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Biometric Prompt Overlay
          if (_showBiometricPrompt)
            BiometricPrompt(
              biometricType: 'Face ID',
              onSuccess: () {
                setState(() {
                  _showBiometricPrompt = false;
                });
                _navigateToCollection();
              },
              onCancel: () {
                setState(() {
                  _showBiometricPrompt = false;
                });
                _navigateToCollection();
              },
            ),
        ],
      ),
    );
  }
}
