import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SocialLoginButton extends StatefulWidget {
  final String provider;
  final IconData icon;
  final VoidCallback onPressed;
  final bool isLoading;

  const SocialLoginButton({
    super.key,
    required this.provider,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  State<SocialLoginButton> createState() => _SocialLoginButtonState();
}

class _SocialLoginButtonState extends State<SocialLoginButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: 25.w,
            height: 7.h,
            decoration: BoxDecoration(
              color: AppTheme.darkTheme.colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.darkTheme.colorScheme.outline
                    .withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTapDown: (_) {
                  _animationController.forward();
                  HapticFeedback.lightImpact();
                },
                onTapUp: (_) {
                  _animationController.reverse();
                  if (!widget.isLoading) {
                    widget.onPressed();
                  }
                },
                onTapCancel: () {
                  _animationController.reverse();
                },
                borderRadius: BorderRadius.circular(12),
                child: Center(
                  child: widget.isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.accentImperialGold,
                            ),
                          ),
                        )
                      : CustomIconWidget(
                          iconName: _getIconName(widget.icon),
                          color: AppTheme.accentImperialGold,
                          size: 24,
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _getIconName(IconData icon) {
    if (icon == Icons.g_mobiledata) return 'g_mobiledata';
    if (icon == Icons.apple) return 'apple';
    if (icon == Icons.facebook) return 'facebook';
    return 'login';
  }
}
