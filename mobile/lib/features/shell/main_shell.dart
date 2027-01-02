import 'package:flutter/material.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_notched_nav_bar.dart';
import '../ai_mentor/aru_chat_screen.dart';
import '../home/home_screen.dart';
import '../learn/courses_screen.dart';
import '../practice/mistake_vault_screen.dart';
import '../profile/profile_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const _pages = [
    HomeScreen(),
    CoursesScreen(),
    AruChatScreen(),
    MistakeVaultScreen(showBack: false),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final index = ScryblAppState.instance.mainTabIndex;
        final navItems = [
          ScryblNavItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home_rounded,
            label: ScryblStrings.t('Beranda'),
          ),
          ScryblNavItem(
            icon: Icons.menu_book_outlined,
            activeIcon: Icons.menu_book_rounded,
            label: ScryblStrings.t('Belajar'),
          ),
          ScryblNavItem(
            icon: Icons.auto_awesome_outlined,
            activeIcon: Icons.auto_awesome_rounded,
            label: ScryblStrings.t('AI Dazi'),
          ),
          ScryblNavItem(
            icon: Icons.bookmark_border_rounded,
            activeIcon: Icons.bookmark_rounded,
            label: ScryblStrings.t('Bank Salah'),
          ),
          ScryblNavItem(
            icon: Icons.person_outline_rounded,
            activeIcon: Icons.person_rounded,
            label: ScryblStrings.t('Profil'),
          ),
        ];
        return Scaffold(
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.985, end: 1.0).animate(animation),
                  child: child,
                ),
              );
            },
            child: KeyedSubtree(
              key: ValueKey(index),
              child: _pages[index],
            ),
          ),
          bottomNavigationBar: ScryblNotchedNavBar(
            currentIndex: index,
            items: navItems,
            onTap: (i) => ScryblAppState.instance.setMainTabIndex(i),
          ),
        );
      },
    );
  }
}
