import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom Bottom Navigation Bar implementing adaptive navigation patterns
/// Provides contextual actions and gesture-based marketplace navigation
class CustomBottomBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final BottomBarVariant variant;
  final bool showLabels;
  final List<CustomBottomBarItem>? customItems;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.variant = BottomBarVariant.standard,
    this.showLabels = true,
    this.customItems,
  });

  @override
  State<CustomBottomBar> createState() => _CustomBottomBarState();
}

class _CustomBottomBarState extends State<CustomBottomBar>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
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
    final theme = Theme.of(context);
    final items = widget.customItems ?? _getDefaultItems();

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: _getBottomBarHeight(),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isSelected = widget.currentIndex == index;

              return _buildNavigationItem(
                context,
                item,
                index,
                isSelected,
                theme,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationItem(
    BuildContext context,
    CustomBottomBarItem item,
    int index,
    bool isSelected,
    ThemeData theme,
  ) {
    return Expanded(
      child: GestureDetector(
        onTapDown: (_) {
          _animationController.forward();
          HapticFeedback.lightImpact();
        },
        onTapUp: (_) {
          _animationController.reverse();
          widget.onTap(index);
          _navigateToRoute(context, item.route);
        },
        onTapCancel: () {
          _animationController.reverse();
        },
        child: AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: isSelected ? 1.0 : _scaleAnimation.value,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildIcon(item, isSelected, theme),
                    if (widget.showLabels) ...[
                      const SizedBox(height: 4),
                      _buildLabel(item, isSelected, theme),
                    ],
                    if (isSelected) _buildSelectedIndicator(theme),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildIcon(
      CustomBottomBarItem item, bool isSelected, ThemeData theme) {
    final iconColor = isSelected
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurface.withAlpha(153);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isSelected
            ? theme.colorScheme.primary.withAlpha(26)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        isSelected ? item.activeIcon : item.icon,
        color: iconColor,
        size: 24,
      ),
    );
  }

  Widget _buildLabel(
      CustomBottomBarItem item, bool isSelected, ThemeData theme) {
    return AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 200),
      style: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
        color: isSelected
            ? theme.colorScheme.primary
            : theme.colorScheme.onSurface.withAlpha(153),
      ),
      child: Text(
        item.label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildSelectedIndicator(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      width: 4,
      height: 4,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        shape: BoxShape.circle,
      ),
    );
  }

  List<CustomBottomBarItem> _getDefaultItems() {
    switch (widget.variant) {
      case BottomBarVariant.standard:
        return [
          CustomBottomBarItem(
            icon: Icons.collections_outlined,
            activeIcon: Icons.collections,
            label: 'Collection',
            route: '/collection-dashboard',
          ),
          CustomBottomBarItem(
            icon: Icons.store_outlined,
            activeIcon: Icons.store,
            label: 'Marketplace',
            route: '/marketplace-browse',
          ),
          CustomBottomBarItem(
            icon: Icons.add_a_photo_outlined,
            activeIcon: Icons.add_a_photo,
            label: 'Add',
            route: '/add-miniature',
          ),
          CustomBottomBarItem(
            icon: Icons.person_outline,
            activeIcon: Icons.person,
            label: 'Profile',
            route: '/user-profile',
          ),
        ];

      case BottomBarVariant.marketplace:
        return [
          CustomBottomBarItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
            label: 'Browse',
            route: '/marketplace-browse',
          ),
          CustomBottomBarItem(
            icon: Icons.favorite_outline,
            activeIcon: Icons.favorite,
            label: 'Favorites',
            route: '/marketplace-browse',
          ),
          CustomBottomBarItem(
            icon: Icons.shopping_cart_outlined,
            activeIcon: Icons.shopping_cart,
            label: 'Cart',
            route: '/marketplace-browse',
          ),
          CustomBottomBarItem(
            icon: Icons.receipt_outlined,
            activeIcon: Icons.receipt,
            label: 'Orders',
            route: '/marketplace-browse',
          ),
        ];

      case BottomBarVariant.camera:
        return [
          CustomBottomBarItem(
            icon: Icons.photo_library_outlined,
            activeIcon: Icons.photo_library,
            label: 'Gallery',
            route: '/collection-dashboard',
          ),
          CustomBottomBarItem(
            icon: Icons.camera_alt_outlined,
            activeIcon: Icons.camera_alt,
            label: 'Camera',
            route: '/add-miniature',
          ),
          CustomBottomBarItem(
            icon: Icons.compare_outlined,
            activeIcon: Icons.compare,
            label: 'Compare',
            route: '/collection-dashboard',
          ),
        ];
    }
  }

  double _getBottomBarHeight() {
    switch (widget.variant) {
      case BottomBarVariant.camera:
        return 80.0;
      default:
        return widget.showLabels ? 70.0 : 60.0;
    }
  }

  void _navigateToRoute(BuildContext context, String route) {
    // Prevent navigation to the same route
    final currentRoute = ModalRoute.of(context)?.settings.name;
    if (currentRoute != route) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        route,
        (route) => false,
      );
    }
  }
}

/// Bottom bar variant enum for different contexts
enum BottomBarVariant {
  standard,
  marketplace,
  camera,
}

/// Custom bottom bar item model
class CustomBottomBarItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String route;
  final VoidCallback? onTap;

  const CustomBottomBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.route,
    this.onTap,
  });
}

/// Floating Action Button overlay for camera functionality
class CustomCameraFAB extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isRecording;

  const CustomCameraFAB({
    super.key,
    this.onPressed,
    this.isRecording = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: theme.colorScheme.primary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(77),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.mediumImpact();
            onPressed?.call();
          },
          borderRadius: BorderRadius.circular(36),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: isRecording ? 4 : 2,
              ),
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  isRecording ? Icons.stop : Icons.camera_alt,
                  key: ValueKey(isRecording),
                  color: theme.colorScheme.onPrimary,
                  size: isRecording ? 32 : 28,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Contextual action sheet for quick actions
class CustomActionSheet extends StatelessWidget {
  final List<ActionSheetItem> items;
  final String? title;

  const CustomActionSheet({
    super.key,
    required this.items,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null) ...[
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                title!,
                style: theme.textTheme.titleMedium,
              ),
            ),
            Divider(height: 1),
          ],
          ...items.map((item) => _buildActionItem(context, item, theme)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildActionItem(
      BuildContext context, ActionSheetItem item, ThemeData theme) {
    return ListTile(
      leading: Icon(
        item.icon,
        color: item.isDestructive
            ? theme.colorScheme.error
            : theme.colorScheme.onSurface,
      ),
      title: Text(
        item.title,
        style: TextStyle(
          color: item.isDestructive
              ? theme.colorScheme.error
              : theme.colorScheme.onSurface,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        item.onTap?.call();
      },
    );
  }

  static void show(
    BuildContext context, {
    required List<ActionSheetItem> items,
    String? title,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => CustomActionSheet(
        items: items,
        title: title,
      ),
    );
  }
}

/// Action sheet item model
class ActionSheetItem {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final bool isDestructive;

  const ActionSheetItem({
    required this.icon,
    required this.title,
    this.onTap,
    this.isDestructive = false,
  });
}
