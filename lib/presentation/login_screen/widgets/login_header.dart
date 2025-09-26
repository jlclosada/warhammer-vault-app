import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.primaryObsidian,
            AppTheme.primaryObsidian.withValues(alpha: 0.9),
          ],
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 2.h),
          // App Logo
          Container(
            width: 20.w,
            height: 20.w,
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
                  color: AppTheme.accentImperialGold.withValues(alpha: 0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: 'shield',
                color: AppTheme.primaryObsidian,
                size: 8.w,
              ),
            ),
          ),
          SizedBox(height: 3.h),
          // App Title
          Text(
            'WARHAMMER VAULT',
            style: AppTheme.gothicAccentStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppTheme.accentImperialGold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 1.h),
          // Subtitle
          Text(
            'Your Imperial Collection Awaits',
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
              letterSpacing: 0.5,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
          // Decorative divider
          Container(
            width: 15.w,
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  AppTheme.accentImperialGold,
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
