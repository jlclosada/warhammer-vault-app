import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom TabBar widget implementing gothic-inspired navigation
/// Provides contextual tabbed navigation for marketplace and collection views
class CustomTabBar extends StatefulWidget implements PreferredSizeWidget {
  final List<CustomTab> tabs;
  final int initialIndex;
  final Function(int) onTabChanged;
  final TabBarVariant variant;
  final bool isScrollable;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? indicatorColor;

  const CustomTabBar({
    super.key,
    required this.tabs,
    this.initialIndex = 0,
    required this.onTabChanged,
    this.variant = TabBarVariant.standard,
    this.isScrollable = false,
    this.padding,
    this.backgroundColor,
    this.indicatorColor,
  });

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();

  @override
  Size get preferredSize => Size.fromHeight(_getTabBarHeight());

  double _getTabBarHeight() {
    switch (variant) {
      case TabBarVariant.marketplace:
        return 56.0;
      case TabBarVariant.collection:
        return 52.0;
      case TabBarVariant.compact:
        return 48.0;
      default:
        return 50.0;
    }
  }
}

class _CustomTabBarState extends State<CustomTabBar>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _indicatorAnimationController;
  late Animation<double> _indicatorAnimation;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: widget.tabs.length,
      initialIndex: widget.initialIndex,
      vsync: this,
    );

    _indicatorAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _indicatorAnimation = CurvedAnimation(
      parent: _indicatorAnimationController,
      curve: Curves.easeInOut,
    );

    _tabController.addListener(_handleTabChange);
    _indicatorAnimationController.forward();
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    _indicatorAnimationController.dispose();
    super.dispose();
  }

  void _handleTabChange() {
    if (_tabController.indexIsChanging) {
      widget.onTabChanged(_tabController.index);
      HapticFeedback.selectionClick();
      _navigateToRoute(_tabController.index);
    }
  }

  void _navigateToRoute(int index) {
    final tab = widget.tabs[index];
    if (tab.route != null) {
      Navigator.pushNamed(context, tab.route!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? theme.colorScheme.surface,
        boxShadow: _getShadowForVariant(),
      ),
      child: SafeArea(
        bottom: false,
        child: Container(
          padding: widget.padding ?? _getPaddingForVariant(),
          child: TabBar(
            controller: _tabController,
            tabs: _buildTabs(theme),
            isScrollable: widget.isScrollable,
            labelColor: _getLabelColor(theme),
            unselectedLabelColor: _getUnselectedLabelColor(theme),
            labelStyle: _getLabelStyle(),
            unselectedLabelStyle: _getUnselectedLabelStyle(),
            indicator: _buildCustomIndicator(theme),
            indicatorSize: TabBarIndicatorSize.label,
            dividerColor: Colors.transparent,
            overlayColor: WidgetStateProperty.all(Colors.transparent),
            splashFactory: NoSplash.splashFactory,
            tabAlignment:
                widget.isScrollable ? TabAlignment.start : TabAlignment.fill,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildTabs(ThemeData theme) {
    return widget.tabs.map((tab) => _buildTab(tab, theme)).toList();
  }

  Widget _buildTab(CustomTab tab, ThemeData theme) {
    final isSelected = _tabController.index == widget.tabs.indexOf(tab);

    return AnimatedBuilder(
      animation: _indicatorAnimation,
      builder: (context, child) {
        return Container(
          padding: _getTabPadding(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (tab.icon != null) ...[
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    isSelected ? (tab.activeIcon ?? tab.icon) : tab.icon,
                    size: _getIconSize(),
                    color: isSelected
                        ? _getLabelColor(theme)
                        : _getUnselectedLabelColor(theme),
                  ),
                ),
                if (tab.label.isNotEmpty) const SizedBox(width: 8),
              ],
              if (tab.label.isNotEmpty)
                Flexible(
                  child: Text(
                    tab.label,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              if (tab.badge != null) ...[
                const SizedBox(width: 4),
                _buildBadge(tab.badge!, theme, isSelected),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildBadge(String badge, ThemeData theme, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color:
            isSelected ? theme.colorScheme.primary : theme.colorScheme.outline,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        badge,
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: isSelected
              ? theme.colorScheme.onPrimary
              : theme.colorScheme.onSurface,
        ),
      ),
    );
  }

  Widget _buildCustomIndicator(ThemeData theme) {
    return AnimatedBuilder(
      animation: _indicatorAnimation,
      builder: (context, child) {
        return Container(
          height: 3,
          decoration: BoxDecoration(
            color: widget.indicatorColor ?? theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(1.5),
            boxShadow: [
              BoxShadow(
                color: (widget.indicatorColor ?? theme.colorScheme.primary)
                    .withAlpha(77),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getLabelColor(ThemeData theme) {
    switch (widget.variant) {
      case TabBarVariant.marketplace:
        return theme.colorScheme.primary;
      case TabBarVariant.collection:
        return theme.colorScheme.primary;
      default:
        return theme.colorScheme.onSurface;
    }
  }

  Color _getUnselectedLabelColor(ThemeData theme) {
    return theme.colorScheme.onSurface.withAlpha(153);
  }

  TextStyle _getLabelStyle() {
    switch (widget.variant) {
      case TabBarVariant.marketplace:
        return GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        );
      case TabBarVariant.collection:
        return GoogleFonts.cinzel(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        );
      case TabBarVariant.compact:
        return GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        );
      default:
        return GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        );
    }
  }

  TextStyle _getUnselectedLabelStyle() {
    final labelStyle = _getLabelStyle();
    return labelStyle.copyWith(
      fontWeight: FontWeight.w400,
    );
  }

  EdgeInsetsGeometry _getPaddingForVariant() {
    switch (widget.variant) {
      case TabBarVariant.marketplace:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case TabBarVariant.collection:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
      case TabBarVariant.compact:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
      default:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    }
  }

  EdgeInsetsGeometry _getTabPadding() {
    switch (widget.variant) {
      case TabBarVariant.compact:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
      default:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
    }
  }

  double _getIconSize() {
    switch (widget.variant) {
      case TabBarVariant.compact:
        return 18.0;
      default:
        return 20.0;
    }
  }

  List<BoxShadow> _getShadowForVariant() {
    switch (widget.variant) {
      case TabBarVariant.marketplace:
        return [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ];
      default:
        return [];
    }
  }
}

/// Tab bar variant enum for different contexts
enum TabBarVariant {
  standard,
  marketplace,
  collection,
  compact,
}

/// Custom tab model with enhanced functionality
class CustomTab {
  final String label;
  final IconData? icon;
  final IconData? activeIcon;
  final String? badge;
  final String? route;
  final VoidCallback? onTap;

  const CustomTab({
    required this.label,
    this.icon,
    this.activeIcon,
    this.badge,
    this.route,
    this.onTap,
  });
}

/// Marketplace-specific tab bar with predefined tabs
class MarketplaceTabBar extends StatelessWidget implements PreferredSizeWidget {
  final int currentIndex;
  final Function(int) onTabChanged;

  const MarketplaceTabBar({
    super.key,
    required this.currentIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTabBar(
      variant: TabBarVariant.marketplace,
      initialIndex: currentIndex,
      onTabChanged: onTabChanged,
      isScrollable: true,
      tabs: [
        CustomTab(
          label: 'All',
          icon: Icons.grid_view_outlined,
          activeIcon: Icons.grid_view,
          route: '/marketplace-browse',
        ),
        CustomTab(
          label: 'Space Marines',
          icon: Icons.shield_outlined,
          activeIcon: Icons.shield,
          route: '/marketplace-browse',
        ),
        CustomTab(
          label: 'Chaos',
          icon: Icons.whatshot_outlined,
          activeIcon: Icons.whatshot,
          route: '/marketplace-browse',
        ),
        CustomTab(
          label: 'Orks',
          icon: Icons.sports_martial_arts_outlined,
          activeIcon: Icons.sports_martial_arts,
          route: '/marketplace-browse',
        ),
        CustomTab(
          label: 'Eldar',
          icon: Icons.auto_awesome_outlined,
          activeIcon: Icons.auto_awesome,
          route: '/marketplace-browse',
        ),
        CustomTab(
          label: 'Tyranids',
          icon: Icons.bug_report_outlined,
          activeIcon: Icons.bug_report,
          route: '/marketplace-browse',
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56.0);
}

/// Collection-specific tab bar with predefined tabs
class CollectionTabBar extends StatelessWidget implements PreferredSizeWidget {
  final int currentIndex;
  final Function(int) onTabChanged;

  const CollectionTabBar({
    super.key,
    required this.currentIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTabBar(
      variant: TabBarVariant.collection,
      initialIndex: currentIndex,
      onTabChanged: onTabChanged,
      tabs: [
        CustomTab(
          label: 'All Models',
          icon: Icons.collections_outlined,
          activeIcon: Icons.collections,
          route: '/collection-dashboard',
        ),
        CustomTab(
          label: 'Painted',
          icon: Icons.palette_outlined,
          activeIcon: Icons.palette,
          badge: '12',
          route: '/collection-dashboard',
        ),
        CustomTab(
          label: 'In Progress',
          icon: Icons.build_outlined,
          activeIcon: Icons.build,
          badge: '5',
          route: '/collection-dashboard',
        ),
        CustomTab(
          label: 'Wishlist',
          icon: Icons.favorite_outline,
          activeIcon: Icons.favorite,
          badge: '8',
          route: '/collection-dashboard',
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(52.0);
}

/// Segmented control style tab bar for compact spaces
class SegmentedTabBar extends StatelessWidget {
  final List<String> segments;
  final int selectedIndex;
  final Function(int) onSelectionChanged;
  final EdgeInsetsGeometry? padding;

  const SegmentedTabBar({
    super.key,
    required this.segments,
    required this.selectedIndex,
    required this.onSelectionChanged,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: padding ?? const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: segments.asMap().entries.map((entry) {
          final index = entry.key;
          final segment = entry.value;
          final isSelected = selectedIndex == index;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                onSelectionChanged(index);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  segment,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                    color: isSelected
                        ? theme.colorScheme.onPrimary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
