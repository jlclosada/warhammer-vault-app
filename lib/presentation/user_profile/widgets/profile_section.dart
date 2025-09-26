import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ProfileSectionWidget extends StatelessWidget {
  final String title;
  final List<ProfileSectionItem> items;
  final String iconName;

  const ProfileSectionWidget({
    super.key,
    required this.title,
    required this.items,
    required this.iconName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 3.h),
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
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: iconName,
                  color: AppTheme.accentImperialGold,
                  size: 24,
                ),
                SizedBox(width: 3.w),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: AppTheme.dividerColor,
            height: 1,
          ),
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isLast = index == items.length - 1;

            return Column(
              children: [
                _buildSectionItem(context, theme, item),
                if (!isLast)
                  Divider(
                    color: AppTheme.dividerColor.withValues(alpha: 0.3),
                    height: 1,
                    indent: 4.w,
                    endIndent: 4.w,
                  ),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildSectionItem(
    BuildContext context,
    ThemeData theme,
    ProfileSectionItem item,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      leading: item.leadingIcon != null
          ? CustomIconWidget(
              iconName: item.leadingIcon!,
              color: AppTheme.textSecondary,
              size: 20,
            )
          : null,
      title: Text(
        item.title,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: AppTheme.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: item.subtitle != null
          ? Text(
              item.subtitle!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppTheme.textSecondary,
              ),
            )
          : null,
      trailing: _buildTrailing(theme, item),
      onTap: item.onTap,
    );
  }

  Widget? _buildTrailing(ThemeData theme, ProfileSectionItem item) {
    if (item.hasSwitch) {
      return Switch(
        value: item.switchValue ?? false,
        onChanged: item.onSwitchChanged,
        activeColor: AppTheme.accentImperialGold,
      );
    }

    if (item.trailingText != null) {
      return Text(
        item.trailingText!,
        style: theme.textTheme.bodySmall?.copyWith(
          color: AppTheme.textSecondary,
        ),
      );
    }

    if (item.showArrow) {
      return CustomIconWidget(
        iconName: 'chevron_right',
        color: AppTheme.textTertiary,
        size: 20,
      );
    }

    return null;
  }
}

class ProfileSectionItem {
  final String title;
  final String? subtitle;
  final String? leadingIcon;
  final String? trailingText;
  final bool showArrow;
  final bool hasSwitch;
  final bool? switchValue;
  final VoidCallback? onTap;
  final Function(bool)? onSwitchChanged;

  const ProfileSectionItem({
    required this.title,
    this.subtitle,
    this.leadingIcon,
    this.trailingText,
    this.showArrow = true,
    this.hasSwitch = false,
    this.switchValue,
    this.onTap,
    this.onSwitchChanged,
  });
}
