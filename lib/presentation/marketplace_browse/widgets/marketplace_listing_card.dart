import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class MarketplaceListingCard extends StatelessWidget {
  final Map<String, dynamic> listing;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onWatchlistTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onMessageTap;

  const MarketplaceListingCard({
    super.key,
    required this.listing,
    required this.onTap,
    this.onLongPress,
    this.onWatchlistTap,
    this.onShareTap,
    this.onMessageTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      onLongPress: () {
        HapticFeedback.mediumImpact();
        if (onLongPress != null) {
          onLongPress!();
        } else {
          _showQuickActions(context);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSection(context, theme),
            _buildContentSection(context, theme),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context, ThemeData theme) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          child: AspectRatio(
            aspectRatio: 1.0,
            child: CustomImageWidget(
              imageUrl: listing['imageUrl'] as String? ?? '',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 2.w,
          right: 2.w,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
            decoration: BoxDecoration(
              color:
                  _getConditionColor(listing['condition'] as String? ?? 'Good'),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              listing['condition'] as String? ?? 'Good',
              style: theme.textTheme.labelSmall?.copyWith(
                color: Colors.white,
                fontSize: 8.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        if (listing['isWatchlisted'] == true)
          Positioned(
            top: 2.w,
            left: 2.w,
            child: Container(
              padding: EdgeInsets.all(1.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: CustomIconWidget(
                iconName: 'favorite',
                size: 16,
                color: theme.colorScheme.onPrimary,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildContentSection(BuildContext context, ThemeData theme) {
    return Padding(
      padding: EdgeInsets.all(3.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            listing['title'] as String? ?? 'Miniature',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'star',
                size: 14,
                color: AppTheme.accentImperialGold,
              ),
              SizedBox(width: 1.w),
              Text(
                '${listing['rating'] ?? 4.5}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  fontSize: 10.sp,
                ),
              ),
              const Spacer(),
              Text(
                listing['price'] as String? ?? '\$0.00',
                style: AppTheme.dataTextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.accentImperialGold,
                ),
              ),
            ],
          ),
          SizedBox(height: 0.5.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'location_on',
                size: 12,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              SizedBox(width: 1.w),
              Expanded(
                child: Text(
                  '${listing['location'] ?? 'Unknown'} • ${listing['distance'] ?? '0 km'}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    fontSize: 9.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'new':
        return AppTheme.successForest;
      case 'excellent':
        return AppTheme.accentImperialGold;
      case 'good':
        return AppTheme.warningDarkGold;
      case 'fair':
        return Colors.orange;
      case 'poor':
        return AppTheme.errorCrimson;
      default:
        return AppTheme.warningDarkGold;
    }
  }

  void _showQuickActions(BuildContext context) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10.w,
              height: 0.5.h,
              margin: EdgeInsets.only(top: 2.h),
              decoration: BoxDecoration(
                color: theme.colorScheme.outline.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 3.h),
            _buildQuickActionItem(
              context,
              'Add to Watchlist',
              'favorite_border',
              onWatchlistTap ?? () {},
              theme,
            ),
            _buildQuickActionItem(
              context,
              'Share Listing',
              'share',
              onShareTap ?? () {},
              theme,
            ),
            _buildQuickActionItem(
              context,
              'Message Seller',
              'message',
              onMessageTap ?? () {},
              theme,
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionItem(
    BuildContext context,
    String title,
    String iconName,
    VoidCallback onTap,
    ThemeData theme,
  ) {
    return ListTile(
      leading: CustomIconWidget(
        iconName: iconName,
        size: 24,
        color: theme.colorScheme.primary,
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}
