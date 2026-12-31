import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../features/home/presentation/pages/home_dashboard_screen.dart';
import '../../features/scan_history/presentation/pages/scan_history_screen.dart';
import '../routes/app_routes.dart';
import 'floating_bottom_nav.dart';

/// Persistent tab shell hosting Home and History using
/// `persistent_bottom_nav_bar` while preserving the floating navy pill UI.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  late final PersistentTabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: widget.initialIndex);
    _controller.addListener(_handleTabChange);
  }

  void _handleTabChange() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTabChange);
    _controller.dispose();
    super.dispose();
  }

  void _switchTab(int index) {
    if (index >= 0 && index < 2) {
      _controller.jumpToTab(index);
    }
  }

  NavTab _tabForIndex(int index) {
    return index == 1 ? NavTab.history : NavTab.home;
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView.custom(
      context,
      controller: _controller,
      itemCount: 2,
      screens: [
        CustomNavBarScreen(
          screen: HomeDashboardScreen(
            showBottomNav: false,
            onOpenHistory: () => _switchTab(1),
          ),
        ),
        const CustomNavBarScreen(
          screen: ScanHistoryScreen(showBottomNav: false),
        ),
      ],
      customWidget: FloatingBottomNav(
        activeTab: _tabForIndex(_controller.index),
        onTabSelected: (tab) => _switchTab(tab.index),
        onScanTap: () => Navigator.of(
          context,
          rootNavigator: true,
        ).pushNamed(AppRoutes.cameraScanner),
      ),
      backgroundColor: Colors.transparent,
      navBarHeight: 96,
      bottomScreenMargin: 0,
      confineToSafeArea: true,
      stateManagement: true,
      handleAndroidBackButtonPress: true,
      resizeToAvoidBottomInset: true,
      hideNavigationBarWhenKeyboardAppears: true,
    );
  }
}
