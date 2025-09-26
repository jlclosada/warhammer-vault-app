import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AchievementWidget extends StatelessWidget {
  final List<Map<String, dynamic>> achievements;

  const AchievementWidget({
    super.key,
    required this.achievements,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.cardElevated,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowColor,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'emoji_events',
                color: AppTheme.accentImperialGold,
                size: 24,
              ),
              SizedBox(width: 3.w),
              Text(
                'Achievements',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                '${achievements.where((a) => a["unlocked"] == true).length}/${achievements.length}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 3.w,
              mainAxisSpacing: 2.h,
              childAspectRatio: 0.8,
            ),
            itemCount: achievements.length > 6 ? 6 : achievements.length,
            itemBuilder: (context, index) {
              final achievement = achievements[index];
              return _buildAchievementBadge(context, theme, achievement);
            },
          ),
          if (achievements.length > 6) ...[
            SizedBox(height: 2.h),
            Center(
              child: TextButton(
                onPressed: () => _showAllAchievements(context),
                child: Text(
                  'View All Achievements',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.accentImperialGold,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAchievementBadge(
    BuildContext context,
    ThemeData theme,
    Map<String, dynamic> achievement,
  ) {
    final isUnlocked = achievement["unlocked"] as bool;
    final progress = achievement["progress"] as double? ?? 0.0;

    return GestureDetector(
      onTap: () => _showAchievementDetails(context, achievement),
      child: Container(
        decoration: BoxDecoration(
          color: isUnlocked
              ? AppTheme.accentImperialGold.withValues(alpha: 0.1)
              : AppTheme.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isUnlocked
                ? AppTheme.accentImperialGold
                : AppTheme.dividerColor,
            width: isUnlocked ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                color: isUnlocked
                    ? AppTheme.accentImperialGold
                    : AppTheme.textTertiary,
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: achievement["icon"] as String,
                color: isUnlocked
                    ? AppTheme.primaryObsidian
                    : AppTheme.surfaceVariant,
                size: 20,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              achievement["name"] as String,
              style: theme.textTheme.bodySmall?.copyWith(
                color:
                    isUnlocked ? AppTheme.textPrimary : AppTheme.textTertiary,
                fontWeight: isUnlocked ? FontWeight.w600 : FontWeight.w400,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (!isUnlocked && progress > 0) ...[
              SizedBox(height: 0.5.h),
              Container(
                width: 15.w,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: progress,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.accentImperialGold,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showAchievementDetails(
      BuildContext context, Map<String, dynamic> achievement) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.dialogBackground,
        title: Row(
          children: [
            CustomIconWidget(
              iconName: achievement["icon"] as String,
              color: AppTheme.accentImperialGold,
              size: 24,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                achievement["name"] as String,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.textPrimary,
                    ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              achievement["description"] as String,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
            ),
            if (achievement["unlocked"] == true) ...[
              SizedBox(height: 2.h),
              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: AppTheme.successForest.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'check_circle',
                      color: AppTheme.successForest,
                      size: 16,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Unlocked on ${achievement["unlockedDate"]}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.successForest,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(color: AppTheme.accentImperialGold),
            ),
          ),
        ],
      ),
    );
  }

  void _showAllAchievements(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: 80.h,
        margin: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.dialogBackground,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: EdgeInsets.only(top: 2.h),
              decoration: BoxDecoration(
                color: AppTheme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(4.w),
              child: Text(
                'All Achievements',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.textPrimary,
                    ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                itemCount: achievements.length,
                itemBuilder: (context, index) {
                  final achievement = achievements[index];
                  return _buildAchievementListItem(context, achievement);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementListItem(
      BuildContext context, Map<String, dynamic> achievement) {
    final isUnlocked = achievement["unlocked"] as bool;
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.cardElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUnlocked
              ? AppTheme.accentImperialGold.withValues(alpha: 0.3)
              : AppTheme.dividerColor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 12.w,
            height: 12.w,
            decoration: BoxDecoration(
              color: isUnlocked
                  ? AppTheme.accentImperialGold
                  : AppTheme.textTertiary,
              shape: BoxShape.circle,
            ),
            child: CustomIconWidget(
              iconName: achievement["icon"] as String,
              color: isUnlocked
                  ? AppTheme.primaryObsidian
                  : AppTheme.surfaceVariant,
              size: 20,
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement["name"] as String,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  achievement["description"] as String,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (isUnlocked)
            CustomIconWidget(
              iconName: 'check_circle',
              color: AppTheme.successForest,
              size: 20,
            ),
        ],
      ),
    );
  }
}
