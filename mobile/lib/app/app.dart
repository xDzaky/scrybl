import 'dart:async';
import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';
import '../features/auth/auth_screen.dart';
import '../features/auth/forgot_password_screen.dart';
import '../features/learn/courses_screen.dart';
import '../features/learn/mastery_path_screen.dart';
import '../features/learn/text_lesson_screen.dart';
import '../features/learn/video_lesson_screen.dart';
import '../features/onboarding/language_selection_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/practice/exam_history_screen.dart';
import '../features/practice/exam_simulator_screen.dart';
import '../features/practice/guided_solver_screen.dart';
import '../features/practice/mistake_vault_screen.dart';
import '../features/profile/bookmarks_screen.dart';
import '../features/profile/edit_profile_screen.dart';
import '../features/profile/help_center_screen.dart';
import '../features/profile/leaderboard_screen.dart';
import '../features/profile/notifications_screen.dart';
import '../features/profile/offline_downloads_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/profile/security_privacy_screen.dart';
import '../features/profile/settings_screen.dart';
import '../features/retention/focus_mode_screen.dart';
import '../features/retention/streak_screen.dart';
import '../features/extras/certificate_screen.dart';
import '../features/extras/feature_hub_screen.dart';
import '../features/extras/flashcard_screen.dart';
import '../features/extras/formula_bank_screen.dart';
import '../features/extras/mind_map_screen.dart';
import '../features/extras/share_card_screen.dart';
import '../features/extras/study_group_screen.dart';
import '../features/extras/study_planner_screen.dart';
import '../features/extras/weekly_quests_screen.dart';
import '../features/extras/xp_shop_screen.dart';
import '../features/retention/study_buddy_screen.dart';
import '../features/shell/main_shell.dart';
import '../features/splash/splash_screen.dart';
import '../core/services/home_widget_service.dart';
import '../core/state/scrybl_app_state.dart';
import 'theme/scrybl_theme.dart';

class ScryblApp extends StatefulWidget {
  const ScryblApp({super.key});

  @override
  State<ScryblApp> createState() => _ScryblAppState();
}

class _ScryblAppState extends State<ScryblApp> with WidgetsBindingObserver {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  StreamSubscription<Uri?>? _widgetClickSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initHomeWidgetDeepLink();
  }

  Future<void> _initHomeWidgetDeepLink() async {
    try {
      final initialUri = await HomeWidget.initiallyLaunchedFromHomeWidget();
      if (initialUri != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _handleWidgetUri(initialUri);
        });
      }
      _widgetClickSub = HomeWidget.widgetClicked.listen((uri) {
        if (uri != null) _handleWidgetUri(uri);
      });
    } catch (_) {
      // Aman di non-Android atau saat widget test.
    }
  }

  void _handleWidgetUri(Uri uri) {
    if (uri.scheme == 'scrybl' && uri.host == 'widget') {
      final nav = _navigatorKey.currentState;
      if (nav != null) {
        nav.pushNamed(ScryblRoutes.guidedSolver);
      }
    }
  }

  @override
  void dispose() {
    _widgetClickSub?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      HomeWidgetService.sync(ScryblAppState.instance);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        return MaterialApp(
          navigatorKey: _navigatorKey,
          title: 'Scrybl',
          debugShowCheckedModeBanner: false,
          theme: ScryblTheme.light(accentColor: state.accentColor),
          home: const SplashScreen(),
      routes: {
        ScryblRoutes.onboarding: (_) => const OnboardingScreen(),
        ScryblRoutes.auth: (_) => const AuthScreen(),
        ScryblRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),
        ScryblRoutes.language: (ctx) {
          final fromSettings = ModalRoute.of(ctx)?.settings.arguments == true;
          return LanguageSelectionScreen(fromSettings: fromSettings);
        },
        ScryblRoutes.home: (_) => const MainShell(),
        ScryblRoutes.courses: (_) => const CoursesScreen(),
        ScryblRoutes.masteryPath: (_) => const MasteryPathScreen(),
        ScryblRoutes.textLesson: (_) => const TextLessonScreen(),
        ScryblRoutes.videoLesson: (_) => const VideoLessonScreen(),
        ScryblRoutes.mistakeVault: (_) => const MistakeVaultScreen(),
        ScryblRoutes.guidedSolver: (_) => const GuidedSolverScreen(),
        ScryblRoutes.examSimulator: (_) => const ExamSimulatorScreen(),
        ScryblRoutes.examHistory: (_) => const ExamHistoryScreen(),
        ScryblRoutes.focusMode: (_) => const FocusModeScreen(),
        ScryblRoutes.streak: (_) => const StreakScreen(),
        ScryblRoutes.studyBuddy: (_) => const StudyBuddyScreen(),
        ScryblRoutes.profile: (_) => const ProfileScreen(),
        ScryblRoutes.editProfile: (_) => const EditProfileScreen(),
        ScryblRoutes.leaderboard: (_) => const LeaderboardScreen(),
        ScryblRoutes.notifications: (_) => const NotificationsScreen(),
        ScryblRoutes.bookmarks: (_) => const BookmarksScreen(),
        ScryblRoutes.offlineDownloads: (_) => const OfflineDownloadsScreen(),
        ScryblRoutes.settings: (_) => const SettingsScreen(),
        ScryblRoutes.securityPrivacy: (_) => const SecurityPrivacyScreen(),
        ScryblRoutes.helpCenter: (_) => const HelpCenterScreen(),
        ScryblRoutes.featureHub: (_) => const FeatureHubScreen(),
        ScryblRoutes.flashcards: (_) => const FlashcardScreen(),
        ScryblRoutes.mindMap: (_) => const MindMapScreen(),
        ScryblRoutes.formulaBank: (_) => const FormulaBankScreen(),
        ScryblRoutes.studyPlanner: (_) => const StudyPlannerScreen(),
        ScryblRoutes.studyGroups: (_) => const StudyGroupScreen(),
        ScryblRoutes.weeklyQuests: (_) => const WeeklyQuestsScreen(),
        ScryblRoutes.xpShop: (_) => const XpShopScreen(),
        ScryblRoutes.shareCard: (_) => const ShareCardScreen(),
        ScryblRoutes.certificates: (_) => const CertificateScreen(),
      },
        );
      },
    );
  }
}

class ScryblRoutes {
  ScryblRoutes._();

  static const String onboarding = '/onboarding';
  static const String auth = '/auth';
  static const String forgotPassword = '/auth/forgot-password';
  static const String language = '/language';
  static const String home = '/home';
  static const String courses = '/courses';
  static const String masteryPath = '/learn/mastery-path';
  static const String textLesson = '/lesson/text';
  static const String videoLesson = '/lesson/video';
  static const String mistakeVault = '/practice/mistakes';
  static const String guidedSolver = '/practice/solver';
  static const String examSimulator = '/practice/exam';
  static const String examHistory = '/practice/exam-history';
  static const String focusMode = '/retention/focus';
  static const String streak = '/retention/streak';
  static const String studyBuddy = '/retention/study-buddy';
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String leaderboard = '/profile/leaderboard';
  static const String notifications = '/profile/notifications';
  static const String bookmarks = '/profile/bookmarks';
  static const String offlineDownloads = '/profile/offline-downloads';
  static const String settings = '/profile/settings';
  static const String securityPrivacy = '/profile/security-privacy';
  static const String helpCenter = '/profile/help-center';
  static const String featureHub = '/extras/menu';
  static const String flashcards = '/extras/flashcards';
  static const String mindMap = '/extras/mind-map';
  static const String formulaBank = '/extras/formula-bank';
  static const String studyPlanner = '/extras/planner';
  static const String studyGroups = '/extras/groups';
  static const String weeklyQuests = '/extras/quests';
  static const String xpShop = '/extras/shop';
  static const String shareCard = '/extras/share-card';
  static const String certificates = '/extras/certificates';
}
