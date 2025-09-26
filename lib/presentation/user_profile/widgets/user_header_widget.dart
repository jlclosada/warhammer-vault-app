import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class UserHeaderWidget extends StatelessWidget {
  final Map<String, dynamic> userData;

  const UserHeaderWidget({
    super.key,
    required this.userData,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryObsidian,
            AppTheme.secondaryElevated,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildUserAvatar(),
              SizedBox(width: 4.w),
              Expanded(
                child: _buildUserInfo(theme),
              ),
              _buildReputationBadge(theme),
            ],
          ),
          SizedBox(height: 3.h),
          _buildFactionBadges(theme),
        ],
      ),
    );
  }

  Widget _buildUserAvatar() {
    return Container(
      width: 20.w,
      height: 20.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppTheme.accentImperialGold,
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accentImperialGold.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipOval(
        child: CustomImageWidget(
          imageUrl: userData["avatar"] as String,
          width: 20.w,
          height: 20.w,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildUserInfo(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          userData["username"] as String,
          style: theme.textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 1.h),
        Row(
          children: [
            CustomIconWidget(
              iconName: 'star',
              color: AppTheme.accentImperialGold,
              size: 16,
            ),
            SizedBox(width: 1.w),
            Text(
              'Level ${userData["level"]}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
        SizedBox(height: 0.5.h),
        Text(
          userData["title"] as String,
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppTheme.accentImperialGold,
            fontStyle: FontStyle.italic,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildReputationBadge(ThemeData theme) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.accentImperialGold,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accentImperialGold.withValues(alpha: 0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${userData["reputation"]}',
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppTheme.primaryObsidian,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'REP',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppTheme.primaryObsidian,
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFactionBadges(ThemeData theme) {
    final factions = userData["factions"] as List;

    return Wrap(
      spacing: 2.w,
      runSpacing: 1.h,
      alignment: WrapAlignment.center,
      children: factions.map((faction) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),
          decoration: BoxDecoration(
            color: AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.accentImperialGold.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIconWidget(
                iconName: _getFactionIcon(faction["name"] as String),
                color: AppTheme.accentImperialGold,
                size: 16,
              ),
              SizedBox(width: 1.w),
              Text(
                faction["name"] as String,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  String _getFactionIcon(String factionName) {
    switch (factionName.toLowerCase()) {
      case 'space marines':
        return 'shield';
      case 'chaos':
        return 'whatshot';
      case 'orks':
        return 'sports_martial_arts';
      case 'eldar':
        return 'auto_awesome';
      case 'tyranids':
        return 'bug_report';
      default:
        return 'military_tech';
    }
  }
}
