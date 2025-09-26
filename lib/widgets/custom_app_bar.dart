import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom AppBar widget implementing Imperial Gothic Minimalism design
/// Provides contextual navigation and actions for Warhammer collection management
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final AppBarVariant variant;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? elevation;
  final bool automaticallyImplyLeading;

  const CustomAppBar({
    super.key,
    required this.title,
    this.variant = AppBarVariant.standard,
    this.actions,
    this.leading,
    this.centerTitle = true,
    this.showBackButton = true,
    this.onBackPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
    this.automaticallyImplyLeading = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppBar(
      title: _buildTitle(context),
      centerTitle: centerTitle,
      elevation: elevation ?? _getElevationForVariant(),
      backgroundColor:
          backgroundColor ?? _getBackgroundColorForVariant(colorScheme),
      foregroundColor:
          foregroundColor ?? _getForegroundColorForVariant(colorScheme),
      automaticallyImplyLeading: automaticallyImplyLeading && showBackButton,
      leading: _buildLeading(context),
      actions: _buildActions(context),
      systemOverlayStyle: _getSystemOverlayStyle(),
      toolbarHeight: _getToolbarHeight(),
      flexibleSpace:
          variant == AppBarVariant.camera ? _buildCameraOverlay() : null,
    );
  }

  Widget _buildTitle(BuildContext context) {
    final theme = Theme.of(context);

    switch (variant) {
      case AppBarVariant.standard:
        return Text(
          title,
          style: GoogleFonts.cinzel(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
            letterSpacing: 0.5,
          ),
        );

      case AppBarVariant.marketplace:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.store_outlined,
              color: theme.colorScheme.primary,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.cinzel(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
                letterSpacing: 0.5,
              ),
            ),
          ],
        );

      case AppBarVariant.collection:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.collections_outlined,
              color: theme.colorScheme.primary,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.cinzel(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
                letterSpacing: 0.5,
              ),
            ),
          ],
        );

      case AppBarVariant.camera:
        return Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        );

      case AppBarVariant.profile:
        return Text(
          title,
          style: GoogleFonts.cinzel(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
            letterSpacing: 0.5,
          ),
        );
    }
  }

  Widget? _buildLeading(BuildContext context) {
    if (leading != null) return leading;

    if (!automaticallyImplyLeading || !showBackButton) return null;

    final theme = Theme.of(context);

    return IconButton(
      onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
      icon: Icon(
        Icons.arrow_back_ios_new,
        color: variant == AppBarVariant.camera
            ? Colors.white
            : theme.colorScheme.primary,
        size: 20,
      ),
      tooltip: 'Back',
    );
  }

  List<Widget>? _buildActions(BuildContext context) {
    final theme = Theme.of(context);
    final defaultActions = _getDefaultActionsForVariant(context, theme);

    if (actions != null) {
      return [...defaultActions, ...actions!];
    }

    return defaultActions.isNotEmpty ? defaultActions : null;
  }

  List<Widget> _getDefaultActionsForVariant(
      BuildContext context, ThemeData theme) {
    switch (variant) {
      case AppBarVariant.marketplace:
        return [
          IconButton(
            onPressed: () => _showSearchBottomSheet(context),
            icon: Icon(
              Icons.search,
              color: theme.colorScheme.primary,
            ),
            tooltip: 'Search marketplace',
          ),
          IconButton(
            onPressed: () => _showFilterBottomSheet(context),
            icon: Icon(
              Icons.tune,
              color: theme.colorScheme.primary,
            ),
            tooltip: 'Filter results',
          ),
        ];

      case AppBarVariant.collection:
        return [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/add-miniature'),
            icon: Icon(
              Icons.add_a_photo_outlined,
              color: theme.colorScheme.primary,
            ),
            tooltip: 'Add miniature',
          ),
          IconButton(
            onPressed: () => _showSortBottomSheet(context),
            icon: Icon(
              Icons.sort,
              color: theme.colorScheme.primary,
            ),
            tooltip: 'Sort collection',
          ),
        ];

      case AppBarVariant.camera:
        return [
          IconButton(
            onPressed: () => _toggleFlash(context),
            icon: const Icon(
              Icons.flash_auto,
              color: Colors.white,
            ),
            tooltip: 'Toggle flash',
          ),
          IconButton(
            onPressed: () => _switchCamera(context),
            icon: const Icon(
              Icons.flip_camera_ios,
              color: Colors.white,
            ),
            tooltip: 'Switch camera',
          ),
        ];

      case AppBarVariant.profile:
        return [
          IconButton(
            onPressed: () => _showSettingsBottomSheet(context),
            icon: Icon(
              Icons.settings_outlined,
              color: theme.colorScheme.primary,
            ),
            tooltip: 'Settings',
          ),
        ];

      default:
        return [];
    }
  }

  Widget? _buildCameraOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withAlpha(179),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColorForVariant(ColorScheme colorScheme) {
    switch (variant) {
      case AppBarVariant.camera:
        return Colors.transparent;
      default:
        return colorScheme.surface;
    }
  }

  Color _getForegroundColorForVariant(ColorScheme colorScheme) {
    switch (variant) {
      case AppBarVariant.camera:
        return Colors.white;
      default:
        return colorScheme.onSurface;
    }
  }

  double _getElevationForVariant() {
    switch (variant) {
      case AppBarVariant.camera:
        return 0.0;
      case AppBarVariant.marketplace:
      case AppBarVariant.collection:
        return 2.0;
      default:
        return 1.0;
    }
  }

  double _getToolbarHeight() {
    switch (variant) {
      case AppBarVariant.camera:
        return 80.0;
      default:
        return kToolbarHeight;
    }
  }

  SystemUiOverlayStyle _getSystemOverlayStyle() {
    switch (variant) {
      case AppBarVariant.camera:
        return SystemUiOverlayStyle.light;
      default:
        return SystemUiOverlayStyle.dark;
    }
  }

  // Action handlers
  void _showSearchBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _SearchBottomSheet(),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _FilterBottomSheet(),
    );
  }

  void _showSortBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _SortBottomSheet(),
    );
  }

  void _showSettingsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _SettingsBottomSheet(),
    );
  }

  void _toggleFlash(BuildContext context) {
    // Flash toggle implementation
    HapticFeedback.lightImpact();
  }

  void _switchCamera(BuildContext context) {
    // Camera switch implementation
    HapticFeedback.lightImpact();
  }

  @override
  Size get preferredSize => Size.fromHeight(_getToolbarHeight());
}

/// AppBar variant enum for different screen contexts
enum AppBarVariant {
  standard,
  marketplace,
  collection,
  camera,
  profile,
}

// Bottom sheet widgets for contextual actions
class _SearchBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search miniatures, armies, factions...',
                prefixIcon: Icon(Icons.search),
              ),
              autofocus: true,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                _SearchChip(label: 'Space Marines'),
                _SearchChip(label: 'Chaos'),
                _SearchChip(label: 'Painted'),
                _SearchChip(label: 'Under £50'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Filter Results',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _FilterSection(
                title: 'Faction',
                options: ['Space Marines', 'Chaos', 'Orks', 'Eldar']),
            _FilterSection(
                title: 'Condition',
                options: ['New', 'Painted', 'Assembled', 'NIB']),
            _FilterSection(
                title: 'Price Range',
                options: ['Under £25', '£25-£50', '£50-£100', 'Over £100']),
          ],
        ),
      ),
    );
  }
}

class _SortBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Sort Collection',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _SortOption(title: 'Recently Added', isSelected: true),
            _SortOption(title: 'Alphabetical'),
            _SortOption(title: 'By Faction'),
            _SortOption(title: 'By Points Value'),
            _SortOption(title: 'Paint Status'),
          ],
        ),
      ),
    );
  }
}

class _SettingsBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('Edit Profile'),
              onTap: () => Navigator.pushNamed(context, '/user-profile'),
            ),
            ListTile(
              leading: Icon(Icons.notifications_outlined),
              title: Text('Notifications'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.security_outlined),
              title: Text('Privacy & Security'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.help_outline),
              title: Text('Help & Support'),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

// Helper widgets
class _SearchChip extends StatelessWidget {
  final String label;

  const _SearchChip({required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ActionChip(
      label: Text(label),
      onPressed: () {},
      backgroundColor: theme.colorScheme.primaryContainer,
      labelStyle: TextStyle(color: theme.colorScheme.onPrimaryContainer),
    );
  }
}

class _FilterSection extends StatelessWidget {
  final String title;
  final List<String> options;

  const _FilterSection({required this.title, required this.options});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: options
              .map((option) => FilterChip(
                    label: Text(option),
                    onSelected: (selected) {},
                  ))
              .toList(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _SortOption extends StatelessWidget {
  final String title;
  final bool isSelected;

  const _SortOption({required this.title, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      title: Text(title),
      trailing: isSelected
          ? Icon(
              Icons.check,
              color: theme.colorScheme.primary,
            )
          : null,
      onTap: () {},
    );
  }
}
