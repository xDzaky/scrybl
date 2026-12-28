import 'package:flutter/material.dart';
import '../features/learn/text_lesson_screen.dart';
import '../features/learn/video_lesson_screen.dart';
import '../features/practice/exam_simulator_screen.dart';
import '../features/practice/guided_solver_screen.dart';
import '../features/practice/mistake_vault_screen.dart';
import '../features/retention/focus_mode_screen.dart';
import '../features/retention/streak_screen.dart';
import '../features/retention/study_buddy_screen.dart';
import '../features/shell/main_shell.dart';
import 'theme/scrybl_theme.dart';

class ScryblApp extends StatelessWidget {
  const ScryblApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scrybl',
      debugShowCheckedModeBanner: false,
      theme: ScryblTheme.light(),
      home: const MainShell(),
      routes: {
        ScryblRoutes.textLesson: (_) => const TextLessonScreen(),
        ScryblRoutes.videoLesson: (_) => const VideoLessonScreen(),
        ScryblRoutes.mistakeVault: (_) => const MistakeVaultScreen(),
        ScryblRoutes.guidedSolver: (_) => const GuidedSolverScreen(),
        ScryblRoutes.examSimulator: (_) => const ExamSimulatorScreen(),
        ScryblRoutes.focusMode: (_) => const FocusModeScreen(),
        ScryblRoutes.streak: (_) => const StreakScreen(),
        ScryblRoutes.studyBuddy: (_) => const StudyBuddyScreen(),
      },
    );
  }
}

class ScryblRoutes {
  ScryblRoutes._();

  static const String textLesson = '/lesson/text';
  static const String videoLesson = '/lesson/video';
  static const String mistakeVault = '/practice/mistakes';
  static const String guidedSolver = '/practice/solver';
  static const String examSimulator = '/practice/exam';
  static const String focusMode = '/retention/focus';
  static const String streak = '/retention/streak';
  static const String studyBuddy = '/retention/study-buddy';
}
