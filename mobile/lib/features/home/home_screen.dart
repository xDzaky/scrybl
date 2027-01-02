import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_animations.dart';
import '../../core/widgets/scrybl_state_views.dart';
import '../../core/widgets/scrybl_ui.dart';

class _GlobalSearchItem {
  const _GlobalSearchItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.route,
    this.arguments,
  });

  final String title;
  final String subtitle;
  final String category;
  final IconData icon;
  final String route;
  final Object? arguments;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';

  static const List<_GlobalSearchItem> _searchCatalog = [
    _GlobalSearchItem(title: 'Matematika', subtitle: 'Persamaan Kuadrat, Diskriminan & Pythagoras', category: 'Mapel', icon: Icons.calculate_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Matematika'}),
    _GlobalSearchItem(title: 'Sains (Fisika & Kimia)', subtitle: 'Hukum Newton II, Energi Kinetik & Stoikiometri', category: 'Mapel', icon: Icons.science_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Sains (Fisika & Kimia)'}),
    _GlobalSearchItem(title: 'Bahasa Indonesia', subtitle: 'Ide Pokok, Deduktif/Induktif & Fakta vs Opini', category: 'Mapel', icon: Icons.menu_book_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Bahasa Indonesia'}),
    _GlobalSearchItem(title: 'Bahasa Inggris', subtitle: 'Simple Present Tense, Grammar & Reading', category: 'Mapel', icon: Icons.translate_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Bahasa Inggris'}),
    _GlobalSearchItem(title: 'Bahasa Jepang', subtitle: 'Hiragana, Katakana & Partikel は (wa)', category: 'Mapel', icon: Icons.language_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Bahasa Jepang'}),
    _GlobalSearchItem(title: 'Bahasa Arab', subtitle: 'Nahwu Dasar: Isim, Fiil & Harf', category: 'Mapel', icon: Icons.auto_stories_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Bahasa Arab'}),
    _GlobalSearchItem(title: 'Bahasa Mandarin', subtitle: 'Pinyin, 4 Nada Dasar & Karakter Hanzi', category: 'Mapel', icon: Icons.record_voice_over_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Bahasa Mandarin'}),
    _GlobalSearchItem(title: 'Rekayasa Perangkat Lunak (RPL)', subtitle: 'Git, SQL, OOP & REST API', category: 'Mapel', icon: Icons.code_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Rekayasa Perangkat Lunak (RPL)'}),
    _GlobalSearchItem(title: 'Informatika', subtitle: 'Algoritma, Stack (LIFO) & Queue (FIFO)', category: 'Mapel', icon: Icons.memory_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Informatika'}),
    _GlobalSearchItem(title: 'Ekonomi', subtitle: 'Permintaan, Penawaran & Laba Rugi', category: 'Mapel', icon: Icons.trending_up_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Ekonomi'}),
    _GlobalSearchItem(title: 'Seni & Desain', subtitle: 'Aturan Warna 60-30-10 & Tipografi', category: 'Mapel', icon: Icons.palette_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Seni & Desain'}),
    _GlobalSearchItem(title: 'Sejarah & Budaya', subtitle: 'Diakronik, Sinkronik & Sumber Primer', category: 'Mapel', icon: Icons.account_balance_rounded, route: ScryblRoutes.masteryPath, arguments: {'subject': 'Sejarah & Budaya'}),
    _GlobalSearchItem(title: 'Mode Flashcard', subtitle: 'Hafalan cepat rumus & 5 bahasa + audio TTS', category: 'Alat', icon: Icons.style_rounded, route: ScryblRoutes.flashcards),
    _GlobalSearchItem(title: 'Bank Rumus', subtitle: 'Kumpulan rumus Matematika, Fisika, Kimia & Ekonomi', category: 'Alat', icon: Icons.functions_rounded, route: ScryblRoutes.formulaBank),
    _GlobalSearchItem(title: 'Mind Map Bab', subtitle: 'Peta konsep interaktif tiap bab', category: 'Alat', icon: Icons.account_tree_rounded, route: ScryblRoutes.mindMap),
    _GlobalSearchItem(title: 'Simulasi Ujian', subtitle: 'Tryout 12 mapel dengan timer & analisis skor', category: 'Latihan', icon: Icons.assignment_turned_in_rounded, route: ScryblRoutes.examSimulator),
    _GlobalSearchItem(title: 'Bank Salah Otomatis', subtitle: 'Review otomatis jawaban ujian yang masih keliru', category: 'Latihan', icon: Icons.auto_fix_high_rounded, route: ScryblRoutes.mistakeVault),
    _GlobalSearchItem(title: 'Focus Mode (Pomodoro)', subtitle: 'Timer fokus 25 menit tanpa distraksi', category: 'Retensi', icon: Icons.timer_rounded, route: ScryblRoutes.focusMode),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final q = _searchQuery.trim().toLowerCase();
        final searchMatches = q.isEmpty
            ? const <_GlobalSearchItem>[]
            : _searchCatalog
                .where((item) =>
                    item.title.toLowerCase().contains(q) ||
                    item.subtitle.toLowerCase().contains(q) ||
                    item.category.toLowerCase().contains(q))
                .toList();
        final state = ScryblAppState.instance;
        final isNewUser = state.totalXp == 0 && state.dailyCompleted == 0 && state.streakDays == 0;
        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FC),
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: () async {
                if (state.isAuthenticated) {
                  await state.syncFromBackend();
                }
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 26),
                children: [
                  if (state.lastSyncError != null) ...[
                    ScryblOfflineBanner(
                      message: ScryblStrings.tr(
                        'Mode offline • Menampilkan data lokal',
                        'Offline mode • Showing local data',
                      ),
                      onRetry: () => state.syncFromBackend(),
                    ),
                    const SizedBox(height: 12),
                  ],
                  // Header: Avatar + Sapaan + Notifikasi + Streak Pill
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.profile),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: state.accentColor,
                              border: Border.all(
                                color: state.avatarFrameColor,
                                width: state.selectedAvatarFrame == 'Polos' ? 2 : 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: ScryblColors.primary.withValues(alpha: 0.22),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                              image: state.avatarBytes != null
                                  ? DecorationImage(
                                      image: MemoryImage(state.avatarBytes!),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                            alignment: Alignment.center,
                            child: state.avatarBytes == null
                                ? Text(
                                    state.initials.isNotEmpty ? state.initials[0] : 'D',
                                    style: ScryblTypography.display(17, color: Colors.white),
                                  )
                                : null,
                          ),
                          Positioned(
                            right: -1,
                            bottom: -1,
                            child: Container(
                              width: 13,
                              height: 13,
                              decoration: BoxDecoration(
                                color: const Color(0xFF10B981),
                                shape: BoxShape.circle,
                                border: Border.all(color: const Color(0xFFF4F7FC), width: 2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ScryblStrings.helloUser(state.displayName),
                            style: ScryblTypography.body(12.5, color: ScryblColors.inkMuted),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 1),
                          Text(
                            ScryblStrings.t('Siap lanjut belajar?'),
                            style: ScryblTypography.display(19.5, color: ScryblColors.ink),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Tombol Notifikasi bulat putih
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.notifications),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFFE6EBF3)),
                              boxShadow: [
                                BoxShadow(
                                  color: ScryblColors.ink.withValues(alpha: 0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.notifications_none_rounded,
                              size: 20,
                              color: ScryblColors.ink,
                            ),
                          ),
                          if (state.unreadNotifications > 0)
                            const Positioned(
                              right: 8,
                              top: 8,
                              child: ScryblPulseDot(color: Color(0xFFEF4444), size: 7),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Streak Pill kompak dengan ikon api menyala
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.streak),
                      child: Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF8E6),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: const Color(0xFFFDE68A)),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFF59E0B).withValues(alpha: 0.14),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.local_fire_department_rounded,
                              size: 18,
                              color: Color(0xFFF97316),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${state.streakDays}',
                              style: ScryblTypography.display(14, color: const Color(0xFFB45309)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Global Search Bar (Mapel, Rumus, Flashcard, Alat Belajar)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => _searchQuery = v),
                    style: ScryblTypography.body(13.5, color: ScryblColors.ink),
                    decoration: InputDecoration(
                      hintText: ScryblStrings.tr(
                        'Cari mapel, rumus, flashcard, atau ujian…',
                        'Search subjects, formulas, flashcards, or exams…',
                      ),
                      hintStyle: ScryblTypography.body(13, color: ScryblColors.inkMuted),
                      prefixIcon: const Icon(Icons.search_rounded, size: 20, color: ScryblColors.inkMuted),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              tooltip: ScryblStrings.t('Hapus'),
                              onPressed: () {
                                _searchCtrl.clear();
                                setState(() => _searchQuery = '');
                              },
                              icon: const Icon(Icons.close_rounded, size: 18),
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                if (q.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  if (searchMatches.isEmpty)
                    ScryblCard(
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        ScryblStrings.tr(
                          'Tidak ada hasil untuk "$_searchQuery". Coba kata kunci lain seperti Matematika, Rumus, atau Flashcard.',
                          'No results for "$_searchQuery". Try keywords like Math, Formula, or Flashcard.',
                        ),
                        style: ScryblTypography.body(12.5, color: ScryblColors.inkMuted),
                      ),
                    )
                  else
                    ScryblCard(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Column(
                        children: searchMatches.take(6).map((item) {
                          return ListTile(
                            dense: true,
                            leading: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: state.accentColor.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(item.icon, size: 19, color: state.accentColor),
                            ),
                            title: Text(
                              item.title,
                              style: ScryblTypography.body(13, weight: FontWeight.w700),
                            ),
                            subtitle: Text(
                              item.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                            ),
                            trailing: ScryblPill(
                              label: item.category,
                              background: const Color(0xFFF1F5F9),
                              foreground: ScryblColors.inkSecondary,
                            ),
                            onTap: () => Navigator.pushNamed(
                              context,
                              item.route,
                              arguments: item.arguments,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                ],
                const SizedBox(height: 14),

                // Unified Daily Stats Strip (3 kolom dengan divider tipis & ring progres)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFE6EBF3)),
                    boxShadow: [
                      BoxShadow(
                        color: ScryblColors.ink.withValues(alpha: 0.035),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _CompactStatItem(
                          leading: Icon(Icons.bolt_rounded, size: 19, color: state.accentColor),
                          value: '${state.xpToday}',
                          label: ScryblStrings.t('XP Hari Ini'),
                        ),
                      ),
                      const _StatDivider(),
                      Expanded(
                        child: _CompactStatItem(
                          leading: _MiniProgressRing(
                            value: (state.dailyCompleted / state.dailyTarget).clamp(0.0, 1.0),
                            color: const Color(0xFF4F46E5),
                          ),
                          value: '${state.dailyCompleted}/${state.dailyTarget}',
                          label: ScryblStrings.t('Target Harian'),
                        ),
                      ),
                      const _StatDivider(),
                      Expanded(
                        child: _CompactStatItem(
                          leading: _MiniProgressRing(
                            value: (state.accuracyPercent / 100).clamp(0.0, 1.0),
                            color: const Color(0xFF10B981),
                          ),
                          value: '${state.accuracyPercent}%',
                          label: ScryblStrings.t('Akurasi'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // 3-Minute Daily Warmup Hero Card dengan ornamen buku & glow lembut
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        state.accentColor,
                        Color.lerp(state.accentColor, const Color(0xFF1E1B4B), 0.42)!,
                        Color.lerp(state.accentColor, const Color(0xFF4F46E5), 0.55)!,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: state.accentColor.withValues(alpha: 0.28),
                        blurRadius: 18,
                        offset: const Offset(0, 9),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Stack(
                      children: [
                        // Ornamen lingkaran halus di latar
                        Positioned(
                          right: -36,
                          top: -28,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.08),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 12,
                          bottom: 34,
                          child: Transform.rotate(
                            angle: -0.18,
                            child: Icon(
                              Icons.menu_book_rounded,
                              size: 98,
                              color: Colors.white.withValues(alpha: 0.14),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 68,
                          top: 22,
                          child: Icon(
                            Icons.auto_awesome_rounded,
                            size: 28,
                            color: Colors.white.withValues(alpha: 0.18),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.18),
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: Colors.white.withValues(alpha: 0.16),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 7,
                                          height: 7,
                                          decoration: const BoxDecoration(
                                            color: Color(0xFFFDE047),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          ScryblStrings.t('3-Minute Daily Warmup'),
                                          style: ScryblTypography.body(
                                            11.5,
                                            weight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.18),
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: Colors.white.withValues(alpha: 0.24),
                                      ),
                                    ),
                                    child: Text(
                                      '+25 XP',
                                      style: ScryblTypography.body(
                                        11.5,
                                        weight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Text(
                                isNewUser
                                    ? ScryblStrings.tr(
                                        'Mulai 3 Soal Pemanasan\nuntuk Bangun Streak!',
                                        'Start 3 Warmup Questions\nto Build Your Streak!',
                                      )
                                    : ScryblStrings.tr(
                                        '3 Soal Cepat dari Bab\n"Review Needed"',
                                        '3 Quick Questions from\n"Review Needed"',
                                      ),
                                style: ScryblTypography.display(20, color: Colors.white)
                                    .copyWith(height: 1.22),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                isNewUser
                                    ? ScryblStrings.tr(
                                        'Kenali levelmu dan raih XP pertamamu hari ini.',
                                        'Find your level and earn your first XP today.',
                                      )
                                    : ScryblStrings.tr(
                                        'Menjaga streak tetap aktif sebelum tidur.',
                                        'Keep your streak alive before bed.',
                                      ),
                                style: ScryblTypography.body(
                                  12.5,
                                  color: Colors.white.withValues(alpha: 0.86),
                                ),
                              ),
                              const SizedBox(height: 16),
                              ScryblPressScale(
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 46,
                                  child: ElevatedButton(
                                    onPressed: () =>
                                        Navigator.pushNamed(context, ScryblRoutes.guidedSolver),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: state.accentColor,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          ScryblStrings.t('Mulai 3 Soal Sekarang'),
                                          style: ScryblTypography.body(
                                            13.5,
                                            weight: FontWeight.w700,
                                            color: state.accentColor,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Icon(
                                          Icons.arrow_forward_rounded,
                                          size: 18,
                                          color: state.accentColor,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                // Lanjutkan Materi + Lihat semua
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      ScryblStrings.tr('Lanjutkan Materi', 'Continue Learning'),
                      style: ScryblTypography.display(16.5),
                    ),
                    GestureDetector(
                      onTap: () => state.setMainTabIndex(1),
                      child: Text(
                        ScryblStrings.tr('Lihat semua', 'See all'),
                        style: ScryblTypography.body(
                          12.5,
                          weight: FontWeight.w700,
                          color: state.accentColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    state.setLastOpenedLesson(state.lastOpenedSubject, state.lastOpenedTopic);
                    Navigator.pushNamed(
                      context,
                      ScryblRoutes.textLesson,
                      arguments: {
                        'subject': state.lastOpenedSubject,
                        'title': state.lastOpenedTopic,
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE6EBF3)),
                      boxShadow: [
                        BoxShadow(
                          color: ScryblColors.ink.withValues(alpha: 0.035),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: state.accentColor.withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: state.accentColor.withValues(alpha: 0.24)),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            state.lastOpenedSubject.toLowerCase().contains('matematika')
                                ? 'x²'
                                : (state.lastOpenedSubject.trim().length >= 2
                                    ? state.lastOpenedSubject.trim().substring(0, 2).toUpperCase()
                                    : state.lastOpenedSubject.trim().isNotEmpty
                                        ? state.lastOpenedSubject.trim().toUpperCase()
                                        : 'SC'),
                            style: ScryblTypography.display(20, color: state.accentColor),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      state.lastOpenedTopic,
                                      style: ScryblTypography.body(
                                        14,
                                        weight: FontWeight.w700,
                                        color: ScryblColors.ink,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  ScryblPill(label: ScryblStrings.t('Teks + Dazi')),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${ScryblStrings.subjectName(state.lastOpenedSubject)} • Tap-to-Explain & Feynman',
                                style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 9),
                              Row(
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(999),
                                      child: TweenAnimationBuilder<double>(
                                        tween: Tween(
                                          begin: 0,
                                          end: state.subjectProgress(state.lastOpenedSubject),
                                        ),
                                        duration: const Duration(milliseconds: 850),
                                        curve: Curves.easeOutCubic,
                                        builder: (_, value, __) => LinearProgressIndicator(
                                          value: value,
                                          minHeight: 6,
                                          backgroundColor: const Color(0xFFE2E8F0),
                                          valueColor:
                                              AlwaysStoppedAnimation(state.accentColor),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    '${(state.subjectProgress(state.lastOpenedSubject) * 100).round()}%',
                                    style: ScryblTypography.body(
                                      11.5,
                                      weight: FontWeight.w700,
                                      color: ScryblColors.inkSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                // Fitur Belajar & Retensi (2x2 kartu pastel berwarna dengan badge & watermark)
                Text(ScryblStrings.t('Fitur Belajar & Retensi'), style: ScryblTypography.display(16.5)),
                const SizedBox(height: 10),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.28,
                  children: [
                    _QuickFeatureTile(
                      icon: Icons.play_arrow_rounded,
                      watermarkIcon: Icons.play_arrow_rounded,
                      title: ScryblStrings.t('Video Lesson'),
                      subtitle: ScryblStrings.t('Bersih tanpa Dazi'),
                      badge: ScryblStrings.t('Fokus'),
                      bgColor: const Color(0xFFF0F9FF),
                      borderColor: const Color(0xFFD6EEFC),
                      iconBg: const Color(0xFF0EA5E9),
                      watermarkColor: const Color(0xFF0EA5E9),
                      onTap: () => Navigator.pushNamed(
                        context,
                        ScryblRoutes.videoLesson,
                        arguments: {
                          'subject': state.lastOpenedSubject,
                          'title': 'Video ${ScryblStrings.subjectName(state.lastOpenedSubject)}',
                        },
                      ),
                    ),
                    _QuickFeatureTile(
                      icon: Icons.assignment_rounded,
                      watermarkIcon: Icons.assignment_outlined,
                      title: ScryblStrings.t('Exam Simulator'),
                      subtitle: ScryblStrings.t('Timer & Analisis'),
                      badge: ScryblStrings.t('Ujian'),
                      bgColor: const Color(0xFFF5F3FF),
                      borderColor: const Color(0xFFE4DFFD),
                      iconBg: const Color(0xFF4F46E5),
                      watermarkColor: const Color(0xFF4F46E5),
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.examSimulator),
                    ),
                    _QuickFeatureTile(
                      icon: Icons.timer_rounded,
                      watermarkIcon: Icons.timer_outlined,
                      title: ScryblStrings.t('Focus Mode'),
                      subtitle: 'Pomodoro 25/5',
                      badge: '25:00',
                      bgColor: const Color(0xFFECFDF5),
                      borderColor: const Color(0xFFCDEFE0),
                      iconBg: const Color(0xFF10B981),
                      watermarkColor: const Color(0xFF10B981),
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.focusMode),
                    ),
                    _QuickFeatureTile(
                      icon: Icons.groups_rounded,
                      watermarkIcon: Icons.groups_outlined,
                      title: ScryblStrings.t('Study Buddy'),
                      subtitle: '1v1 Quick Quiz',
                      badge: '1v1',
                      bgColor: const Color(0xFFFFFBEB),
                      borderColor: const Color(0xFFFCEDB9),
                      iconBg: const Color(0xFFF59E0B),
                      watermarkColor: const Color(0xFFF59E0B),
                      onTap: () => Navigator.pushNamed(context, ScryblRoutes.studyBuddy),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Satu tombol ringkas menuju Menu Fitur Lengkap agar Home tetap lega
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, ScryblRoutes.featureHub),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE6EBF3)),
                      boxShadow: [
                        BoxShadow(
                          color: ScryblColors.ink.withValues(alpha: 0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: state.accentColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            Icons.grid_view_rounded,
                            size: 20,
                            color: state.accentColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ScryblStrings.t('Menu Fitur Lengkap'),
                                style: ScryblTypography.body(
                                  13.5,
                                  weight: FontWeight.w700,
                                  color: ScryblColors.ink,
                                ),
                              ),
                              Text(
                                ScryblStrings.t('Bank Rumus, Mind Map, Planner, Grup, Quest, Toko XP & Sertifikat'),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded, color: ScryblColors.inkMuted),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            ),
          ),
        );
      },
    );
  }
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 30,
      color: const Color(0xFFE6EBF3),
    );
  }
}

class _CompactStatItem extends StatelessWidget {
  const _CompactStatItem({
    required this.leading,
    required this.value,
    required this.label,
  });

  final Widget leading;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            leading,
            const SizedBox(width: 5),
            Text(value, style: ScryblTypography.display(15.5, color: ScryblColors.ink)),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _MiniProgressRing extends StatelessWidget {
  const _MiniProgressRing({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 17,
      height: 17,
      child: CircularProgressIndicator(
        value: value,
        strokeWidth: 2.6,
        strokeCap: StrokeCap.round,
        backgroundColor: color.withValues(alpha: 0.16),
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }
}

class _QuickFeatureTile extends StatelessWidget {
  const _QuickFeatureTile({
    required this.icon,
    required this.watermarkIcon,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.bgColor,
    required this.borderColor,
    required this.iconBg,
    required this.watermarkColor,
    required this.onTap,
  });

  final IconData icon;
  final IconData watermarkIcon;
  final String title;
  final String subtitle;
  final String badge;
  final Color bgColor;
  final Color borderColor;
  final Color iconBg;
  final Color watermarkColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ScryblPressScale(
      child: Material(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: borderColor),
            ),
            child: Stack(
              children: [
                // Watermark ikon dekoratif tipis di kanan bawah
                Positioned(
                  right: -10,
                  bottom: -10,
                  child: Icon(
                    watermarkIcon,
                    size: 68,
                    color: watermarkColor.withValues(alpha: 0.12),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: iconBg,
                              borderRadius: BorderRadius.circular(11),
                              boxShadow: [
                                BoxShadow(
                                  color: iconBg.withValues(alpha: 0.28),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Icon(icon, size: 20, color: Colors.white),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: borderColor),
                            ),
                            child: Text(
                              badge,
                              style: ScryblTypography.body(
                                10,
                                weight: FontWeight.w700,
                                color: ScryblColors.inkSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: ScryblTypography.body(
                              13.5,
                              weight: FontWeight.w800,
                              color: ScryblColors.ink,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            subtitle,
                            style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
