import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/activity_feed_widget.dart';
import './widgets/army_card_widget.dart';
import './widgets/collection_header_widget.dart';
import './widgets/empty_collection_widget.dart';
import './widgets/stats_card_widget.dart';

class CollectionDashboard extends StatefulWidget {
  const CollectionDashboard({super.key});

  @override
  State<CollectionDashboard> createState() => _CollectionDashboardState();
}

class _CollectionDashboardState extends State<CollectionDashboard>
    with TickerProviderStateMixin {
  late AnimationController _refreshController;
  late Animation<double> _refreshAnimation;
  bool _isRefreshing = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  // Mock data for the collection dashboard
  final List<Map<String, dynamic>> _mockArmies = [
    {
      'id': 1,
      'name': 'Ultramarines 2nd Company',
      'faction': 'Space Marines',
      'miniatureCount': 47,
      'completionPercentage': 0.85,
      'lastActivity': 'Painted Tactical Squad - 2 hours ago',
      'imageUrl':
          'https://images.pexels.com/photos/163064/play-stone-network-networked-interactive-163064.jpeg',
    },
    {
      'id': 2,
      'name': 'Chaos Warband',
      'faction': 'Chaos',
      'miniatureCount': 23,
      'completionPercentage': 0.60,
      'lastActivity': 'Added Chaos Lord - 1 day ago',
      'imageUrl':
          'https://images.pexels.com/photos/1040881/pexels-photo-1040881.jpeg',
    },
    {
      'id': 3,
      'name': 'Ork WAAAGH!',
      'faction': 'Orks',
      'miniatureCount': 89,
      'completionPercentage': 0.35,
      'lastActivity': 'Assembled Boyz Squad - 3 days ago',
      'imageUrl':
          'https://images.pexels.com/photos/1040883/pexels-photo-1040883.jpeg',
    },
    {
      'id': 4,
      'name': 'Eldar Craftworld',
      'faction': 'Eldar',
      'miniatureCount': 31,
      'completionPercentage': 0.75,
      'lastActivity': 'Painted Aspect Warriors - 5 days ago',
      'imageUrl':
          'https://images.pexels.com/photos/163036/mario-luigi-yoschi-figures-163036.jpeg',
    },
  ];

  final List<Map<String, dynamic>> _mockActivities = [
    {
      'id': 1,
      'type': 'painting_completed',
      'title': 'Tactical Squad Painting Complete',
      'description':
          'Finished painting 10 Ultramarines Tactical Marines with battle damage effects',
      'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
      'imageUrl':
          'https://images.pexels.com/photos/163064/play-stone-network-networked-interactive-163064.jpeg',
    },
    {
      'id': 2,
      'type': 'miniature_added',
      'title': 'New Chaos Lord Added',
      'description':
          'Added Chaos Lord with Power Sword to Chaos Warband collection',
      'timestamp': DateTime.now().subtract(const Duration(days: 1)),
      'imageUrl':
          'https://images.pexels.com/photos/1040881/pexels-photo-1040881.jpeg',
    },
    {
      'id': 3,
      'type': 'army_created',
      'title': 'New Army Created',
      'description': 'Started building Tyranid Hive Fleet collection',
      'timestamp': DateTime.now().subtract(const Duration(days: 2)),
      'imageUrl': '',
    },
    {
      'id': 4,
      'type': 'achievement_unlocked',
      'title': 'Achievement Unlocked: Painter',
      'description': 'Completed painting 50 miniatures',
      'timestamp': DateTime.now().subtract(const Duration(days: 3)),
      'imageUrl': '',
    },
    {
      'id': 5,
      'type': 'progress_updated',
      'title': 'Army Progress Updated',
      'description': 'Ork WAAAGH! is now 35% complete',
      'timestamp': DateTime.now().subtract(const Duration(days: 5)),
      'imageUrl': '',
    },
  ];

  @override
  void initState() {
    super.initState();
    _refreshController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _refreshAnimation = CurvedAnimation(
      parent: _refreshController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    if (_isRefreshing) return;

    setState(() => _isRefreshing = true);
    _refreshController.forward();
    HapticFeedback.lightImpact();

    // Simulate cloud sync
    await Future.delayed(const Duration(seconds: 2));

    _refreshController.reverse();
    setState(() => _isRefreshing = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Collection synced successfully'),
          backgroundColor: AppTheme.successForest,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  List<Map<String, dynamic>> _getFilteredArmies() {
    if (_searchQuery.isEmpty) return _mockArmies;

    return _mockArmies.where((army) {
      final name = (army['name'] as String).toLowerCase();
      final faction = (army['faction'] as String).toLowerCase();
      final query = _searchQuery.toLowerCase();
      return name.contains(query) || faction.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredArmies = _getFilteredArmies();
    final hasArmies = _mockArmies.isNotEmpty;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.accentImperialGold,
        backgroundColor: theme.colorScheme.surface,
        child: CustomScrollView(
          slivers: [
            // Collection Header
            SliverToBoxAdapter(
              child: CollectionHeaderWidget(
                userName: 'Commander Marcus',
                totalValue: '\$2,847.50',
                backgroundImageUrl:
                    'https://images.pexels.com/photos/163064/play-stone-network-networked-interactive-163064.jpeg',
                onProfileTap: () =>
                    Navigator.pushNamed(context, '/user-profile'),
              ),
            ),

            if (hasArmies) ...[
              // Stats Cards
              SliverToBoxAdapter(
                child: Container(
                  height: 25.h,
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    children: [
                      StatsCardWidget(
                        title: 'Total Miniatures',
                        value: '190',
                        iconName: 'groups',
                        accentColor: const Color(0xFF1E3A8A),
                        onTap: () => _showStatsDetail('miniatures'),
                      ),
                      StatsCardWidget(
                        title: 'Armies Completed',
                        value: '2',
                        iconName: 'military_tech',
                        accentColor: AppTheme.successForest,
                        onTap: () => _showStatsDetail('armies'),
                      ),
                      StatsCardWidget(
                        title: 'Painting Progress',
                        value: '64%',
                        iconName: 'palette',
                        accentColor: AppTheme.warningDarkGold,
                        onTap: () => _showStatsDetail('painting'),
                      ),
                      StatsCardWidget(
                        title: 'Collection Value',
                        value: '\$2.8K',
                        iconName: 'account_balance_wallet',
                        accentColor: AppTheme.accentImperialGold,
                        onTap: () => _showStatsDetail('value'),
                      ),
                    ],
                  ),
                ),
              ),

              // Search Bar
              SliverToBoxAdapter(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    decoration: InputDecoration(
                      hintText: 'Search armies, factions, or units...',
                      prefixIcon: CustomIconWidget(
                        iconName: 'search',
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                        size: 5.w,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                              icon: CustomIconWidget(
                                iconName: 'clear',
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.6),
                                size: 5.w,
                              ),
                            )
                          : null,
                    ),
                  ),
                ),
              ),

              // Army Cards
              if (filteredArmies.isNotEmpty)
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final army = filteredArmies[index];
                      return ArmyCardWidget(
                        armyData: army,
                        onTap: () => _navigateToArmyDetail(army),
                        onAddUnit: () => _addUnitToArmy(army),
                        onViewArmy: () => _navigateToArmyDetail(army),
                        onShareProgress: () => _shareArmyProgress(army),
                        onEditArmy: () => _editArmy(army),
                        onGenerateReport: () => _generateArmyReport(army),
                        onArchive: () => _archiveArmy(army),
                      );
                    },
                    childCount: filteredArmies.length,
                  ),
                )
              else
                SliverToBoxAdapter(
                  child: Container(
                    margin: EdgeInsets.all(4.w),
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: theme.colorScheme.outline.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        CustomIconWidget(
                          iconName: 'search_off',
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.5),
                          size: 15.w,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'No armies found',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          'Try adjusting your search terms',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Activity Feed
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  child: ActivityFeedWidget(activities: _mockActivities),
                ),
              ),
            ] else ...[
              // Empty State
              SliverFillRemaining(
                child: EmptyCollectionWidget(
                  onStartCollection: () =>
                      Navigator.pushNamed(context, '/add-miniature'),
                ),
              ),
            ],

            // Bottom padding for FAB
            SliverToBoxAdapter(
              child: SizedBox(height: 10.h),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/add-miniature'),
        backgroundColor: AppTheme.accentImperialGold,
        foregroundColor: AppTheme.primaryObsidian,
        elevation: 4,
        icon: CustomIconWidget(
          iconName: 'add_a_photo',
          color: AppTheme.primaryObsidian,
          size: 6.w,
        ),
        label: Text(
          'Add Miniature',
          style: theme.textTheme.labelLarge?.copyWith(
            color: AppTheme.primaryObsidian,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: 0,
        onTap: _handleBottomNavigation,
        variant: BottomBarVariant.standard,
      ),
    );
  }

  void _handleBottomNavigation(int index) {
    switch (index) {
      case 0:
        // Already on Collection Dashboard
        break;
      case 1:
        Navigator.pushNamed(context, '/marketplace-browse');
        break;
      case 2:
        Navigator.pushNamed(context, '/add-miniature');
        break;
      case 3:
        Navigator.pushNamed(context, '/user-profile');
        break;
    }
  }

  void _showStatsDetail(String type) {
    String title = '';
    String content = '';

    switch (type) {
      case 'miniatures':
        title = 'Total Miniatures';
        content =
            'You have 190 miniatures across 4 armies. Keep building your collection!';
        break;
      case 'armies':
        title = 'Completed Armies';
        content = 'You have completed 2 out of 4 armies. Great progress!';
        break;
      case 'painting':
        title = 'Painting Progress';
        content =
            '64% of your collection is painted. Keep up the excellent work!';
        break;
      case 'value':
        title = 'Collection Value';
        content =
            'Your collection is valued at \$2,847.50 based on current market prices.';
        break;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _navigateToArmyDetail(Map<String, dynamic> army) {
    // Navigate to army detail screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening ${army['name']}...'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _addUnitToArmy(Map<String, dynamic> army) {
    Navigator.pushNamed(context, '/add-miniature');
  }

  void _shareArmyProgress(Map<String, dynamic> army) {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing ${army['name']} progress...'),
        backgroundColor: AppTheme.successForest,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _editArmy(Map<String, dynamic> army) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Editing ${army['name']}...'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _generateArmyReport(Map<String, dynamic> army) {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Generating report for ${army['name']}...'),
        backgroundColor: AppTheme.warningDarkGold,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _archiveArmy(Map<String, dynamic> army) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Archive Army'),
        content: Text('Are you sure you want to archive ${army['name']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              HapticFeedback.lightImpact();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${army['name']} archived'),
                  backgroundColor: AppTheme.errorCrimson,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Text(
              'Archive',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }
}
