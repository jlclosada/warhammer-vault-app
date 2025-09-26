import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmptyCollectionWidget extends StatelessWidget {
  final VoidCallback? onStartCollection;

  const EmptyCollectionWidget({
    super.key,
    this.onStartCollection,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.all(4.w),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.accentImperialGold.withValues(alpha: 0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Parchment-styled illustration
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  AppTheme.accentImperialGold.withValues(alpha: 0.1),
                  AppTheme.accentImperialGold.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.accentImperialGold.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background pattern
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.transparent,
                          AppTheme.accentImperialGold.withValues(alpha: 0.05),
                        ],
                      ),
                    ),
                  ),
                ),
                // Main icon
                CustomIconWidget(
                  iconName: 'collections_bookmark',
                  color: AppTheme.accentImperialGold,
                  size: 15.w,
                ),
                // Decorative elements
                Positioned(
                  top: 4.w,
                  right: 4.w,
                  child: CustomIconWidget(
                    iconName: 'auto_awesome',
                    color: AppTheme.accentImperialGold.withValues(alpha: 0.6),
                    size: 4.w,
                  ),
                ),
                Positioned(
                  bottom: 4.w,
                  left: 4.w,
                  child: CustomIconWidget(
                    iconName: 'shield',
                    color: AppTheme.accentImperialGold.withValues(alpha: 0.6),
                    size: 4.w,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 4.h),

          // Title with gothic styling
          Text(
            'Begin Your Conquest',
            style: AppTheme.gothicAccentStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: AppTheme.accentImperialGold,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 2.h),

          // Description
          Text(
            'Your collection awaits. Start building your first army and track your miniatures with the power of the Imperium.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 4.h),

          // CTA Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onStartCollection ??
                  () => Navigator.pushNamed(context, '/add-miniature'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accentImperialGold,
                foregroundColor: AppTheme.primaryObsidian,
                padding: EdgeInsets.symmetric(vertical: 3.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                shadowColor: AppTheme.accentImperialGold.withValues(alpha: 0.3),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: 'add_a_photo',
                    color: AppTheme.primaryObsidian,
                    size: 5.w,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'Start Your First Army',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.primaryObsidian,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 3.h),

          // Secondary actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, '/marketplace-browse'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.accentImperialGold,
                    side: BorderSide(
                      color: AppTheme.accentImperialGold.withValues(alpha: 0.6),
                      width: 1.5,
                    ),
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'store',
                        color: AppTheme.accentImperialGold,
                        size: 4.w,
                      ),
                      SizedBox(width: 2.w),
                      Flexible(
                        child: Text(
                          'Browse Marketplace',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppTheme.accentImperialGold,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Inspirational quote
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: AppTheme.secondaryElevated.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.accentImperialGold.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'format_quote',
                  color: AppTheme.accentImperialGold.withValues(alpha: 0.7),
                  size: 4.w,
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    '"In the grim darkness of the far future, there is only war... and perfectly organized miniature collections."',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
