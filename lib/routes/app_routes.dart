import 'package:flutter/material.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/add_miniature/add_miniature.dart';
import '../presentation/user_profile/user_profile.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/marketplace_browse/marketplace_browse.dart';
import '../presentation/collection_dashboard/collection_dashboard.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splash = '/splash-screen';
  static const String addMiniature = '/add-miniature';
  static const String userProfile = '/user-profile';
  static const String login = '/login-screen';
  static const String marketplaceBrowse = '/marketplace-browse';
  static const String collectionDashboard = '/collection-dashboard';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splash: (context) => const SplashScreen(),
    addMiniature: (context) => const AddMiniature(),
    userProfile: (context) => const UserProfile(),
    login: (context) => const LoginScreen(),
    marketplaceBrowse: (context) => const MarketplaceBrowse(),
    collectionDashboard: (context) => const CollectionDashboard(),
    // TODO: Add your other routes here
  };
}
