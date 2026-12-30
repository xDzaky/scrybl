import 'package:flutter/material.dart';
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
        final isEn = ScryblAppState.instance.selectedLanguage.toLowerCase().contains('english');
        final navItems = [
          ScryblNavItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home_rounded,
            label: isEn ? 'Home' : 'Beranda',
          ),
          ScryblNavItem(
            icon: Icons.menu_book_outlined,
            activeIcon: Icons.menu_book_rounded,
            label: isEn ? 'Learn' : 'Belajar',
          ),
          const ScryblNavItem(
            icon: Icons.auto_awesome_outlined,
            activeIcon: Icons.auto_awesome_rounded,
            label: 'AI Dazi',
          ),
          ScryblNavItem(
            icon: Icons.bookmark_border_rounded,
            activeIcon: Icons.bookmark_rounded,
            label: isEn ? 'Vault' : 'Bank Salah',
          ),
          ScryblNavItem(
            icon: Icons.person_outline_rounded,
            activeIcon: Icons.person_rounded,
            label: isEn ? 'Profile' : 'Profil',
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
