import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/achievement_widget.dart';
import './widgets/profile_section_widget.dart';
import './widgets/showcase_gallery_widget.dart';
import './widgets/stats_overview_widget.dart';
import './widgets/user_header_widget.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  int _currentBottomIndex = 3; // Profile tab active
  bool _isDarkMode = true;
  bool _biometricEnabled = false;
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _marketplaceNotifications = true;

  // Mock user data
  final Map<String, dynamic> _userData = {
    "username": "ImperialCommander",
    "avatar":
        "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=400",
    "level": 42,
    "title": "Master of the Forge",
    "reputation": 2847,
    "factions": [
      {"name": "Space Marines", "color": "#1E3A8A"},
      {"name": "Chaos", "color": "#7C2D12"},
      {"name": "Orks", "color": "#166534"},
    ],
  };

  final Map<String, dynamic> _statsData = {
    "totalValue": "3,247",
    "itemsSold": 127,
    "communityRank": 156,
    "achievementPoints": 1840,
  };

  final List<Map<String, dynamic>> _showcaseItems = [
    {
      "id": 1,
      "name": "Primaris Captain",
      "faction": "Ultramarines",
      "image":
          "https://images.pexels.com/photos/163064/play-stone-network-networked-interactive-163064.jpeg?auto=compress&cs=tinysrgb&w=400",
      "rating": 4.8,
      "description":
          "Masterfully painted Primaris Captain with custom base and weathering effects.",
    },
    {
      "id": 2,
      "name": "Chaos Lord",
      "faction": "Black Legion",
      "image":
          "https://images.pexels.com/photos/1040157/pexels-photo-1040157.jpeg?auto=compress&cs=tinysrgb&w=400",
      "rating": 4.9,
      "description":
          "Dark and menacing Chaos Lord with glowing power weapon and detailed armor.",
    },
    {
      "id": 3,
      "name": "Ork Warboss",
      "faction": "Bad Moons",
      "image":
          "https://images.pexels.com/photos/1040157/pexels-photo-1040157.jpeg?auto=compress&cs=tinysrgb&w=400",
      "rating": 4.7,
      "description":
          "Brutal Ork Warboss with custom conversions and battle damage effects.",
    },
  ];

  final List<Map<String, dynamic>> _achievements = [
    {
      "id": 1,
      "name": "First Paint",
      "description": "Complete your first miniature painting",
      "icon": "palette",
      "unlocked": true,
      "unlockedDate": "Jan 15, 2024",
      "progress": 1.0,
    },
    {
      "id": 2,
      "name": "Army Builder",
      "description": "Collect 50 miniatures in a single army",
      "icon": "groups",
      "unlocked": true,
      "unlockedDate": "Feb 28, 2024",
      "progress": 1.0,
    },
    {
      "id": 3,
      "name": "Master Trader",
      "description": "Complete 100 marketplace transactions",
      "icon": "handshake",
      "unlocked": true,
      "unlockedDate": "Mar 10, 2024",
      "progress": 1.0,
    },
    {
      "id": 4,
      "name": "Community Hero",
      "description": "Reach 5000 reputation points",
      "icon": "star",
      "unlocked": false,
      "progress": 0.57,
    },
    {
      "id": 5,
      "name": "Golden Daemon",
      "description": "Win a painting competition",
      "icon": "emoji_events",
      "unlocked": false,
      "progress": 0.0,
    },
    {
      "id": 6,
      "name": "Veteran Collector",
      "description": "Maintain collection for 2+ years",
      "icon": "schedule",
      "unlocked": false,
      "progress": 0.83,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Profile',
          style: theme.textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
          ),
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _showSettingsBottomSheet,
            icon: CustomIconWidget(
              iconName: 'settings',
              color: AppTheme.accentImperialGold,
              size: 24,
            ),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Header
            UserHeaderWidget(userData: _userData),

            SizedBox(height: 4.h),

            // Stats Overview
            StatsOverviewWidget(statsData: _statsData),

            SizedBox(height: 4.h),

            // Showcase Gallery
            ShowcaseGalleryWidget(showcaseItems: _showcaseItems),

            SizedBox(height: 4.h),

            // Account Settings Section
            ProfileSectionWidget(
              title: 'Account Settings',
              iconName: 'account_circle',
              items: [
                ProfileSectionItem(
                  title: 'Edit Profile',
                  subtitle: 'Update your personal information',
                  leadingIcon: 'edit',
                  onTap: () => _navigateToEditProfile(),
                ),
                ProfileSectionItem(
                  title: 'Payment Methods',
                  subtitle: '2 cards on file',
                  leadingIcon: 'payment',
                  onTap: () => _showPaymentMethods(),
                ),
                ProfileSectionItem(
                  title: 'Shipping Addresses',
                  subtitle: '1 address saved',
                  leadingIcon: 'local_shipping',
                  onTap: () => _showShippingAddresses(),
                ),
                ProfileSectionItem(
                  title: 'Push Notifications',
                  leadingIcon: 'notifications',
                  hasSwitch: true,
                  switchValue: _pushNotifications,
                  showArrow: false,
                  onSwitchChanged: (value) {
                    setState(() => _pushNotifications = value);
                  },
                ),
                ProfileSectionItem(
                  title: 'Email Notifications',
                  leadingIcon: 'email',
                  hasSwitch: true,
                  switchValue: _emailNotifications,
                  showArrow: false,
                  onSwitchChanged: (value) {
                    setState(() => _emailNotifications = value);
                  },
                ),
              ],
            ),

            // Collection Preferences Section
            ProfileSectionWidget(
              title: 'Collection Preferences',
              iconName: 'collections',
              items: [
                ProfileSectionItem(
                  title: 'Favorite Factions',
                  subtitle: 'Space Marines, Chaos, Orks',
                  leadingIcon: 'favorite',
                  onTap: () => _showFactionPreferences(),
                ),
                ProfileSectionItem(
                  title: 'Skill Level',
                  subtitle: 'Advanced Painter',
                  leadingIcon: 'star_rate',
                  onTap: () => _showSkillLevelSelector(),
                ),
                ProfileSectionItem(
                  title: 'Local Gaming Store',
                  subtitle: 'Warhammer Store Downtown',
                  leadingIcon: 'store',
                  onTap: () => _showStoreSelector(),
                ),
              ],
            ),

            // Marketplace Activity Section
            ProfileSectionWidget(
              title: 'Marketplace Activity',
              iconName: 'store',
              items: [
                ProfileSectionItem(
                  title: 'Selling History',
                  subtitle: '127 items sold',
                  leadingIcon: 'sell',
                  onTap: () => _showSellingHistory(),
                ),
                ProfileSectionItem(
                  title: 'Buyer Ratings',
                  subtitle: '4.9/5 stars (89 reviews)',
                  leadingIcon: 'star',
                  onTap: () => _showBuyerRatings(),
                ),
                ProfileSectionItem(
                  title: 'Transaction History',
                  subtitle: 'View all purchases and sales',
                  leadingIcon: 'receipt',
                  onTap: () => _showTransactionHistory(),
                ),
                ProfileSectionItem(
                  title: 'Marketplace Notifications',
                  leadingIcon: 'notifications_active',
                  hasSwitch: true,
                  switchValue: _marketplaceNotifications,
                  showArrow: false,
                  onSwitchChanged: (value) {
                    setState(() => _marketplaceNotifications = value);
                  },
                ),
              ],
            ),

            // Achievement System
            AchievementWidget(achievements: _achievements),

            SizedBox(height: 4.h),

            // Community Engagement Section
            ProfileSectionWidget(
              title: 'Community Engagement',
              iconName: 'groups',
              items: [
                ProfileSectionItem(
                  title: 'Following',
                  subtitle: '234 users',
                  leadingIcon: 'person_add',
                  onTap: () => _showFollowing(),
                ),
                ProfileSectionItem(
                  title: 'Followers',
                  subtitle: '1,847 users',
                  leadingIcon: 'people',
                  onTap: () => _showFollowers(),
                ),
                ProfileSectionItem(
                  title: 'Activity Feed',
                  subtitle: 'Share your latest work',
                  leadingIcon: 'dynamic_feed',
                  onTap: () => _showActivityFeed(),
                ),
                ProfileSectionItem(
                  title: 'Privacy Controls',
                  subtitle: 'Manage who can see your content',
                  leadingIcon: 'privacy_tip',
                  onTap: () => _showPrivacyControls(),
                ),
              ],
            ),

            // Premium Section
            _buildPremiumSection(theme),

            SizedBox(height: 4.h),

            // Profile Sharing
            _buildProfileSharingSection(theme),

            SizedBox(height: 4.h),

            // Logout Button
            _buildLogoutButton(theme),

            SizedBox(height: 10.h), // Bottom padding for navigation
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: _currentBottomIndex,
        onTap: (index) {
          setState(() => _currentBottomIndex = index);
        },
      ),
    );
  }

  Widget _buildPremiumSection(ThemeData theme) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 3.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.accentImperialGold.withValues(alpha: 0.1),
            AppTheme.warningDarkGold.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.accentImperialGold.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'workspace_premium',
                color: AppTheme.accentImperialGold,
                size: 24,
              ),
              SizedBox(width: 3.w),
              Text(
                'Premium Membership',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: AppTheme.accentImperialGold,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'ACTIVE',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.primaryObsidian,
                    fontWeight: FontWeight.bold,
                    fontSize: 10.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            'Enjoying premium benefits including:',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          SizedBox(height: 1.h),
          ...[
            'Unlimited collection storage',
            'Advanced marketplace analytics',
            'Priority customer support',
            'Exclusive community features',
          ]
              .map((benefit) => Padding(
                    padding: EdgeInsets.only(bottom: 0.5.h),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'check_circle',
                          color: AppTheme.successForest,
                          size: 16,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          benefit,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ))
              .toList(),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _managePremiumSubscription,
                  child: Text('Manage Subscription'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSharingSection(ThemeData theme) {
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
                iconName: 'qr_code',
                color: AppTheme.accentImperialGold,
                size: 24,
              ),
              SizedBox(width: 3.w),
              Text(
                'Share Profile',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            'Connect with other Warhammer enthusiasts by sharing your profile',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _generateQRCode,
                  icon: CustomIconWidget(
                    iconName: 'qr_code_2',
                    color: AppTheme.accentImperialGold,
                    size: 18,
                  ),
                  label: Text('Generate QR Code'),
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _shareProfile,
                  icon: CustomIconWidget(
                    iconName: 'share',
                    color: AppTheme.primaryObsidian,
                    size: 18,
                  ),
                  label: Text('Share Profile'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(ThemeData theme) {
    return Container(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: _showLogoutConfirmation,
        icon: CustomIconWidget(
          iconName: 'logout',
          color: AppTheme.errorCrimson,
          size: 20,
        ),
        label: Text(
          'Sign Out',
          style: TextStyle(color: AppTheme.errorCrimson),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppTheme.errorCrimson),
          padding: EdgeInsets.symmetric(vertical: 2.h),
        ),
      ),
    );
  }

  void _showSettingsBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: 60.h,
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
                'Settings',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.textPrimary,
                    ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                children: [
                  ListTile(
                    leading: CustomIconWidget(
                      iconName: _isDarkMode ? 'dark_mode' : 'light_mode',
                      color: AppTheme.textSecondary,
                      size: 20,
                    ),
                    title: Text(
                      'Dark Mode',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textPrimary,
                          ),
                    ),
                    trailing: Switch(
                      value: _isDarkMode,
                      onChanged: (value) {
                        setState(() => _isDarkMode = value);
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  ListTile(
                    leading: CustomIconWidget(
                      iconName: 'fingerprint',
                      color: AppTheme.textSecondary,
                      size: 20,
                    ),
                    title: Text(
                      'Biometric Authentication',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textPrimary,
                          ),
                    ),
                    trailing: Switch(
                      value: _biometricEnabled,
                      onChanged: (value) {
                        setState(() => _biometricEnabled = value);
                      },
                    ),
                  ),
                  ListTile(
                    leading: CustomIconWidget(
                      iconName: 'download',
                      color: AppTheme.textSecondary,
                      size: 20,
                    ),
                    title: Text(
                      'Export Data',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textPrimary,
                          ),
                    ),
                    trailing: CustomIconWidget(
                      iconName: 'chevron_right',
                      color: AppTheme.textTertiary,
                      size: 20,
                    ),
                    onTap: _exportUserData,
                  ),
                  ListTile(
                    leading: CustomIconWidget(
                      iconName: 'help',
                      color: AppTheme.textSecondary,
                      size: 20,
                    ),
                    title: Text(
                      'Help & Support',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textPrimary,
                          ),
                    ),
                    trailing: CustomIconWidget(
                      iconName: 'chevron_right',
                      color: AppTheme.textTertiary,
                      size: 20,
                    ),
                    onTap: _showHelpSupport,
                  ),
                  ListTile(
                    leading: CustomIconWidget(
                      iconName: 'info',
                      color: AppTheme.textSecondary,
                      size: 20,
                    ),
                    title: Text(
                      'About',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textPrimary,
                          ),
                    ),
                    trailing: CustomIconWidget(
                      iconName: 'chevron_right',
                      color: AppTheme.textTertiary,
                      size: 20,
                    ),
                    onTap: _showAbout,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.dialogBackground,
        title: Text(
          'Sign Out',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.textPrimary,
              ),
        ),
        content: Text(
          'Are you sure you want to sign out of your account?',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _performLogout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorCrimson,
            ),
            child: Text(
              'Sign Out',
              style: TextStyle(color: AppTheme.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  // Navigation and action methods
  void _navigateToEditProfile() {
    HapticFeedback.lightImpact();
    // Navigate to edit profile screen
  }

  void _showPaymentMethods() {
    HapticFeedback.lightImpact();
    // Show payment methods management
  }

  void _showShippingAddresses() {
    HapticFeedback.lightImpact();
    // Show shipping addresses management
  }

  void _showFactionPreferences() {
    HapticFeedback.lightImpact();
    // Show faction preferences selector
  }

  void _showSkillLevelSelector() {
    HapticFeedback.lightImpact();
    // Show skill level selector
  }

  void _showStoreSelector() {
    HapticFeedback.lightImpact();
    // Show local gaming store selector
  }

  void _showSellingHistory() {
    HapticFeedback.lightImpact();
    // Navigate to selling history
  }

  void _showBuyerRatings() {
    HapticFeedback.lightImpact();
    // Show buyer ratings and reviews
  }

  void _showTransactionHistory() {
    HapticFeedback.lightImpact();
    // Navigate to transaction history
  }

  void _showFollowing() {
    HapticFeedback.lightImpact();
    // Show following list
  }

  void _showFollowers() {
    HapticFeedback.lightImpact();
    // Show followers list
  }

  void _showActivityFeed() {
    HapticFeedback.lightImpact();
    // Navigate to activity feed
  }

  void _showPrivacyControls() {
    HapticFeedback.lightImpact();
    // Show privacy controls
  }

  void _managePremiumSubscription() {
    HapticFeedback.lightImpact();
    // Navigate to premium subscription management
  }

  void _generateQRCode() {
    HapticFeedback.lightImpact();
    // Generate and show QR code for profile
  }

  void _shareProfile() {
    HapticFeedback.lightImpact();
    // Share profile via system share sheet
  }

  void _exportUserData() {
    HapticFeedback.lightImpact();
    Navigator.pop(context);
    // Export user data functionality
  }

  void _showHelpSupport() {
    HapticFeedback.lightImpact();
    Navigator.pop(context);
    // Show help and support
  }

  void _showAbout() {
    HapticFeedback.lightImpact();
    Navigator.pop(context);
    // Show about information
  }

  void _performLogout() {
    HapticFeedback.mediumImpact();
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/login-screen',
      (route) => false,
    );
  }
}
