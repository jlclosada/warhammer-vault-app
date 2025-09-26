import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ArmyCardWidget extends StatelessWidget {
  final Map<String, dynamic> armyData;
  final VoidCallback? onTap;
  final VoidCallback? onAddUnit;
  final VoidCallback? onViewArmy;
  final VoidCallback? onShareProgress;
  final VoidCallback? onEditArmy;
  final VoidCallback? onGenerateReport;
  final VoidCallback? onArchive;

  const ArmyCardWidget({
    super.key,
    required this.armyData,
    this.onTap,
    this.onAddUnit,
    this.onViewArmy,
    this.onShareProgress,
    this.onEditArmy,
    this.onGenerateReport,
    this.onArchive,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final armyName = (armyData['name'] as String?) ?? 'Unknown Army';
    final faction = (armyData['faction'] as String?) ?? 'Unknown Faction';
    final miniatureCount = (armyData['miniatureCount'] as int?) ?? 0;
    final completionPercentage =
        (armyData['completionPercentage'] as double?) ?? 0.0;
    final factionColor = _getFactionColor(faction);
    final lastActivity =
        (armyData['lastActivity'] as String?) ?? 'No recent activity';
    final imageUrl = (armyData['imageUrl'] as String?) ?? '';

    return Slidable(
      key: ValueKey(armyData['id']),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) => onAddUnit?.call(),
            backgroundColor: AppTheme.accentImperialGold,
            foregroundColor: AppTheme.primaryObsidian,
            icon: Icons.add_a_photo,
            label: 'Add Unit',
            borderRadius: BorderRadius.circular(12),
          ),
          SlidableAction(
            onPressed: (_) => onViewArmy?.call(),
            backgroundColor: AppTheme.successForest,
            foregroundColor: AppTheme.textPrimary,
            icon: Icons.visibility,
            label: 'View',
            borderRadius: BorderRadius.circular(12),
          ),
          SlidableAction(
            onPressed: (_) => onShareProgress?.call(),
            backgroundColor: AppTheme.warningDarkGold,
            foregroundColor: AppTheme.textPrimary,
            icon: Icons.share,
            label: 'Share',
            borderRadius: BorderRadius.circular(12),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: onTap,
        onLongPress: () => _showContextMenu(context),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: factionColor.withValues(alpha: 0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with faction symbol and army image
              Container(
                height: 20.h,
                decoration: BoxDecoration(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      factionColor.withValues(alpha: 0.8),
                      factionColor.withValues(alpha: 0.4),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    if (imageUrl.isNotEmpty)
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16)),
                          child: CustomImageWidget(
                            imageUrl: imageUrl,
                            width: double.infinity,
                            height: 20.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16)),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.7),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 3.w,
                      right: 3.w,
                      child: Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: _getFactionIcon(faction),
                          color: factionColor,
                          size: 6.w,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 3.w,
                      left: 3.w,
                      right: 3.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            armyName,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.w700,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(alpha: 0.8),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            faction,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(alpha: 0.8),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Content section
              Padding(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Stats row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatItem(
                          context,
                          'Miniatures',
                          miniatureCount.toString(),
                          'groups',
                          theme,
                        ),
                        _buildStatItem(
                          context,
                          'Progress',
                          '${(completionPercentage * 100).toInt()}%',
                          'trending_up',
                          theme,
                        ),
                      ],
                    ),

                    SizedBox(height: 3.h),

                    // Progress indicator
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Painting Progress',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.7),
                                ),
                              ),
                              SizedBox(height: 1.h),
                              LinearPercentIndicator(
                                width: 60.w,
                                lineHeight: 8.0,
                                percent: completionPercentage,
                                backgroundColor: theme.colorScheme.outline
                                    .withValues(alpha: 0.2),
                                progressColor: factionColor,
                                barRadius: const Radius.circular(4),
                                animation: true,
                                animationDuration: 1000,
                              ),
                            ],
                          ),
                        ),
                        CircularPercentIndicator(
                          radius: 8.w,
                          lineWidth: 3.0,
                          percent: completionPercentage,
                          center: Text(
                            '${(completionPercentage * 100).toInt()}%',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          progressColor: factionColor,
                          backgroundColor:
                              theme.colorScheme.outline.withValues(alpha: 0.2),
                          circularStrokeCap: CircularStrokeCap.round,
                          animation: true,
                          animationDuration: 1000,
                        ),
                      ],
                    ),

                    SizedBox(height: 2.h),

                    // Last activity
                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'schedule',
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.5),
                          size: 4.w,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            lastActivity,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.7),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String label,
    String value,
    String iconName,
    ThemeData theme,
  ) {
    return Row(
      children: [
        CustomIconWidget(
          iconName: iconName,
          color: theme.colorScheme.primary,
          size: 4.w,
        ),
        SizedBox(width: 2.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showContextMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10.w,
              height: 4,
              margin: EdgeInsets.only(top: 3.w),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'edit',
                color: Theme.of(context).colorScheme.primary,
                size: 6.w,
              ),
              title: const Text('Edit Army'),
              onTap: () {
                Navigator.pop(context);
                onEditArmy?.call();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'assessment',
                color: Theme.of(context).colorScheme.primary,
                size: 6.w,
              ),
              title: const Text('Generate Report'),
              onTap: () {
                Navigator.pop(context);
                onGenerateReport?.call();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'archive',
                color: Theme.of(context).colorScheme.error,
                size: 6.w,
              ),
              title: Text(
                'Archive',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              onTap: () {
                Navigator.pop(context);
                onArchive?.call();
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  Color _getFactionColor(String faction) {
    switch (faction.toLowerCase()) {
      case 'space marines':
        return const Color(0xFF1E3A8A);
      case 'chaos':
        return const Color(0xFF7C2D12);
      case 'orks':
        return const Color(0xFF15803D);
      case 'eldar':
        return const Color(0xFF7C3AED);
      case 'tyranids':
        return const Color(0xFF9333EA);
      case 'tau':
        return const Color(0xFF0891B2);
      case 'necrons':
        return const Color(0xFF374151);
      case 'imperial guard':
        return const Color(0xFF92400E);
      default:
        return AppTheme.accentImperialGold;
    }
  }

  String _getFactionIcon(String faction) {
    switch (faction.toLowerCase()) {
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
      case 'tau':
        return 'precision_manufacturing';
      case 'necrons':
        return 'memory';
      case 'imperial guard':
        return 'military_tech';
      default:
        return 'groups';
    }
  }
}
