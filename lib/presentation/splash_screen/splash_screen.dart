import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoAnimationController;
  late AnimationController _loadingAnimationController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _loadingRotationAnimation;

  bool _isInitialized = false;
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  void _setupAnimations() {
    // Logo animation controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Loading animation controller
    _loadingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Logo scale animation
    _logoScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.elasticOut,
    ));

    // Logo fade animation
    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.easeInOut,
    ));

    // Loading rotation animation
    _loadingRotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _loadingAnimationController,
      curve: Curves.linear,
    ));

    // Start animations
    _logoAnimationController.forward();
    _loadingAnimationController.repeat();
  }

  Future<void> _initializeApp() async {
    try {
      // Simulate app initialization tasks
      await Future.wait([
        _checkAuthenticationStatus(),
        _loadUserCollectionData(),
        _fetchMarketplaceUpdates(),
        _prepareCachedPhotos(),
      ]);

      setState(() {
        _isInitialized = true;
      });

      // Wait for minimum splash duration
      await Future.delayed(const Duration(milliseconds: 500));

      if (mounted) {
        _navigateToNextScreen();
      }
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Failed to initialize app. Please try again.';
      });

      // Auto-retry after 5 seconds
      Future.delayed(const Duration(seconds: 5), () {
        if (mounted && _hasError) {
          _retryInitialization();
        }
      });
    }
  }

  Future<void> _checkAuthenticationStatus() async {
    // Simulate checking authentication
    await Future.delayed(const Duration(milliseconds: 800));
  }

  Future<void> _loadUserCollectionData() async {
    // Simulate loading user collection data
    await Future.delayed(const Duration(milliseconds: 600));
  }

  Future<void> _fetchMarketplaceUpdates() async {
    // Simulate fetching marketplace updates
    await Future.delayed(const Duration(milliseconds: 700));
  }

  Future<void> _prepareCachedPhotos() async {
    // Simulate preparing cached miniature photos
    await Future.delayed(const Duration(milliseconds: 500));
  }

  void _navigateToNextScreen() {
    // Determine navigation path based on user status
    String nextRoute = _determineNavigationRoute();

    Navigator.pushReplacementNamed(context, nextRoute);
  }

  String _determineNavigationRoute() {
    // Mock authentication check - in real app, check actual auth status
    bool isAuthenticated = false; // Replace with actual auth check
    bool isNewUser = true; // Replace with actual new user check

    if (isAuthenticated) {
      return '/collection-dashboard';
    } else if (isNewUser) {
      // In real app, this would go to onboarding
      return '/login-screen';
    } else {
      return '/login-screen';
    }
  }

  void _retryInitialization() {
    setState(() {
      _hasError = false;
      _errorMessage = '';
      _isInitialized = false;
    });
    _initializeApp();
  }

  @override
  void dispose() {
    _logoAnimationController.dispose();
    _loadingAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppTheme.primaryObsidian,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppTheme.primaryObsidian,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppTheme.primaryObsidian,
                AppTheme.secondaryElevated,
                AppTheme.primaryObsidian,
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Background texture overlay
              Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.1),
                ),
              ),

              // Main content
              SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(flex: 2),

                    // Logo section
                    _buildLogoSection(),

                    SizedBox(height: 8.h),

                    // Loading section
                    _buildLoadingSection(),

                    const Spacer(flex: 3),

                    // Error section or app info
                    _hasError ? _buildErrorSection() : _buildAppInfo(),

                    SizedBox(height: 4.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoSection() {
    return AnimatedBuilder(
      animation: _logoAnimationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _logoScaleAnimation.value,
          child: Opacity(
            opacity: _logoFadeAnimation.value,
            child: Column(
              children: [
                // Main logo container
                Container(
                  width: 32.w,
                  height: 32.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppTheme.accentImperialGold,
                        AppTheme.warningDarkGold,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:
                            AppTheme.accentImperialGold.withValues(alpha: 0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: CustomIconWidget(
                      iconName: 'shield',
                      color: AppTheme.primaryObsidian,
                      size: 18.w,
                    ),
                  ),
                ),

                SizedBox(height: 3.h),

                // App name
                Text(
                  'WARHAMMER',
                  style: AppTheme.gothicAccentStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 0.5.h),

                Text(
                  'VAULT',
                  style: AppTheme.gothicAccentStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadingSection() {
    return AnimatedBuilder(
      animation: _loadingAnimationController,
      builder: (context, child) {
        return Column(
          children: [
            // Loading spinner
            Transform.rotate(
              angle: _loadingRotationAnimation.value * 2 * 3.14159,
              child: Container(
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppTheme.accentImperialGold,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: CustomIconWidget(
                    iconName: 'settings',
                    color: AppTheme.accentImperialGold,
                    size: 4.w,
                  ),
                ),
              ),
            ),

            SizedBox(height: 2.h),

            // Loading text
            Text(
              _hasError
                  ? 'Initialization Failed'
                  : _isInitialized
                      ? 'Ready for Battle'
                      : 'Preparing Arsenal...',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: _hasError
                        ? AppTheme.errorCrimson
                        : AppTheme.textSecondary,
                    letterSpacing: 1.0,
                  ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildErrorSection() {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 8.w),
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: AppTheme.errorCrimson.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.errorCrimson.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              CustomIconWidget(
                iconName: 'error_outline',
                color: AppTheme.errorCrimson,
                size: 6.w,
              ),
              SizedBox(height: 2.h),
              Text(
                _errorMessage,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.errorCrimson,
                    ),
              ),
              SizedBox(height: 2.h),
              ElevatedButton(
                onPressed: _retryInitialization,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.errorCrimson,
                  foregroundColor: AppTheme.textPrimary,
                ),
                child: Text('Retry'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAppInfo() {
    return Column(
      children: [
        Text(
          'Your Digital Collection Awaits',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textTertiary,
                letterSpacing: 0.5,
              ),
        ),
        SizedBox(height: 1.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 1.w,
              height: 1.w,
              decoration: BoxDecoration(
                color: AppTheme.accentImperialGold,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 2.w),
            Text(
              'Version 1.0.0',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textTertiary,
                    fontSize: 10.sp,
                  ),
            ),
            SizedBox(width: 2.w),
            Container(
              width: 1.w,
              height: 1.w,
              decoration: BoxDecoration(
                color: AppTheme.accentImperialGold,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
