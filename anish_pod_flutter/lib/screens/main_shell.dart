// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../state/campus_hub_state.dart';
import '../theme/app_theme.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'saved_screen.dart';

/// Root 4-tab navigation shell for CampusHub: Home, Explore, Saved, Profile.
class MainShell extends StatelessWidget {
  const MainShell({
    super.key,
    required this.state,
    this.enableAuthSync = false,
  });

  final CampusHubState state;
  final bool enableAuthSync;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final activeIndex = state.activeTabIndex;
        final savedCount = state.savedEvents.length;

        return Scaffold(
          body: IndexedStack(
            index: activeIndex,
            children: [
              HomeScreen(state: state),
              ExploreScreen(state: state),
              SavedScreen(state: state),
              ProfileScreen(state: state, enableAuthSync: enableAuthSync),
            ],
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: NavigationBar(
              selectedIndex: activeIndex,
              onDestinationSelected: state.setActiveTab,
              backgroundColor: AppColors.surface,
              surfaceTintColor: Colors.transparent,
              indicatorColor: AppColors.indigoSoft,
              height: 66,
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(
                    Icons.home_rounded,
                    color: AppColors.indigo,
                  ),
                  label: 'Home',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(
                    Icons.explore_rounded,
                    color: AppColors.indigo,
                  ),
                  label: 'Explore',
                ),
                NavigationDestination(
                  icon: Badge(
                    isLabelVisible: savedCount > 0,
                    label: Text('$savedCount'),
                    backgroundColor: AppColors.indigo,
                    child: const Icon(Icons.bookmark_border_rounded),
                  ),
                  selectedIcon: Badge(
                    isLabelVisible: savedCount > 0,
                    label: Text('$savedCount'),
                    backgroundColor: AppColors.indigo,
                    child: const Icon(
                      Icons.bookmark_rounded,
                      color: AppColors.indigo,
                    ),
                  ),
                  label: 'Saved',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.person_outline_rounded),
                  selectedIcon: Icon(
                    Icons.person_rounded,
                    color: AppColors.indigo,
                  ),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
