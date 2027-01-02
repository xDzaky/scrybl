import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/models/aru_pose.dart';
import '../../core/state/scrybl_app_state.dart';

class _CourseItem {
  const _CourseItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.progress,
    required this.pose,
    required this.iconColor,
    required this.bgTop,
    required this.bgBottom,
    this.icon,
    this.emblemText,
    this.bannerTag = '',
  });

  final String title;
  final String subtitle;
  final String category;
  final double progress;
  final AruPose pose;
  final Color iconColor;
  final Color bgTop;
  final Color bgBottom;
  final IconData? icon;
  final String? emblemText;
  final String bannerTag;
}

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final _searchCtrl = TextEditingController();
  String _selectedCat = 'Semua';
  String _query = '';
  bool _isGrid = true;

  static const _categories = ['Semua', 'Sains & Tek', 'Bahasa', 'Sosial & Seni'];

  static const _courses = [
    _CourseItem(
      title: 'Matematika',
      subtitle: 'Persamaan Kuadrat & Fungsi',
      category: 'Sains & Tek',
      progress: 0.72,
      pose: AruPose.math,
      icon: Icons.calculate_rounded,
      iconColor: Color(0xFF1D4ED8),
      bgTop: Color(0xFFEFF6FF),
      bgBottom: Color(0xFFBFDBFE),
      bannerTag: 'x² + bx + c',
    ),
    _CourseItem(
      title: 'Sains (Fisika & Kimia)',
      subtitle: 'Hukum Newton & Reaksi Dasar',
      category: 'Sains & Tek',
      progress: 0.54,
      pose: AruPose.science,
      icon: Icons.science_rounded,
      iconColor: Color(0xFF0F766E),
      bgTop: Color(0xFFF0FDFA),
      bgBottom: Color(0xFF99F6E4),
      bannerTag: 'F = m · a',
    ),
    _CourseItem(
      title: 'Bahasa Indonesia',
      subtitle: 'Teks Argumentasi & Ide Pokok',
      category: 'Bahasa',
      progress: 0.80,
      pose: AruPose.language,
      icon: Icons.menu_book_rounded,
      iconColor: Color(0xFFDC2626),
      bgTop: Color(0xFFFEF2F2),
      bgBottom: Color(0xFFFECACA),
      bannerTag: 'LITERASI',
    ),
    _CourseItem(
      title: 'Bahasa Inggris',
      subtitle: 'Reading, Grammar & Conversation',
      category: 'Bahasa',
      progress: 0.65,
      pose: AruPose.language,
      icon: Icons.translate_rounded,
      iconColor: Color(0xFF4F46E5),
      bgTop: Color(0xFFEEF2FF),
      bgBottom: Color(0xFFC7D2FE),
      bannerTag: 'ENGLISH',
    ),
    _CourseItem(
      title: 'Bahasa Jepang',
      subtitle: 'Hiragana, Katakana & Percakapan',
      category: 'Bahasa',
      progress: 0.30,
      pose: AruPose.language,
      emblemText: 'あ',
      iconColor: Color(0xFFDB2777),
      bgTop: Color(0xFFFDF2F8),
      bgBottom: Color(0xFFFBCFE8),
      bannerTag: '日本語 N5',
    ),
    _CourseItem(
      title: 'Bahasa Arab',
      subtitle: 'Kosakata & Nahwu/Sharaf Dasar',
      category: 'Bahasa',
      progress: 0.28,
      pose: AruPose.language,
      emblemText: 'ع',
      iconColor: Color(0xFF059669),
      bgTop: Color(0xFFECFDF5),
      bgBottom: Color(0xFFA7F3D0),
      bannerTag: 'العربية',
    ),
    _CourseItem(
      title: 'Bahasa Mandarin',
      subtitle: 'Pinyin, Nada & Hanzi Dasar (汉字)',
      category: 'Bahasa',
      progress: 0.22,
      pose: AruPose.language,
      emblemText: '汉',
      iconColor: Color(0xFFB91C1C),
      bgTop: Color(0xFFFEF2F2),
      bgBottom: Color(0xFFFCA5A5),
      bannerTag: 'HSK 1',
    ),
    _CourseItem(
      title: 'Rekayasa Perangkat Lunak (RPL)',
      subtitle: 'Git, Database SQL, OOP & UI/UX',
      category: 'Sains & Tek',
      progress: 0.68,
      pose: AruPose.cs,
      icon: Icons.terminal_rounded,
      iconColor: Color(0xFF0284C7),
      bgTop: Color(0xFFF0F9FF),
      bgBottom: Color(0xFFBAE6FD),
      bannerTag: '<code/>',
    ),
    _CourseItem(
      title: 'Informatika',
      subtitle: 'Algoritma & Struktur Data',
      category: 'Sains & Tek',
      progress: 0.41,
      pose: AruPose.cs,
      icon: Icons.code_rounded,
      iconColor: Color(0xFF7C3AED),
      bgTop: Color(0xFFF5F3FF),
      bgBottom: Color(0xFFDDD6FE),
      bannerTag: 'O(log n)',
    ),
    _CourseItem(
      title: 'Ekonomi & Statistika',
      subtitle: 'Permintaan, Penawaran & Data',
      category: 'Sosial & Seni',
      progress: 0.35,
      pose: AruPose.economics,
      icon: Icons.bar_chart_rounded,
      iconColor: Color(0xFFD97706),
      bgTop: Color(0xFFFFFBEB),
      bgBottom: Color(0xFFFDE68A),
      bannerTag: 'Qd = Qs',
    ),
    _CourseItem(
      title: 'Seni & Desain',
      subtitle: 'Proporsi & Teori Warna',
      category: 'Sosial & Seni',
      progress: 0.62,
      pose: AruPose.art,
      icon: Icons.palette_rounded,
      iconColor: Color(0xFFC026D3),
      bgTop: Color(0xFFFDF4FF),
      bgBottom: Color(0xFFF5D0FE),
      bannerTag: '60•30•10',
    ),
    _CourseItem(
      title: 'Sejarah & Budaya',
      subtitle: 'Peristiwa Dunia & Linimasa',
      category: 'Sosial & Seni',
      progress: 0.48,
      pose: AruPose.history,
      icon: Icons.account_balance_rounded,
      iconColor: Color(0xFF9A3412),
      bgTop: Color(0xFFFFF7ED),
      bgBottom: Color(0xFFFED7AA),
      bannerTag: 'LINIMASA',
    ),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _courses.where((c) {
      final matchCat = _selectedCat == 'Semua' || c.category == _selectedCat;
      final q = _query.trim().toLowerCase();
      final matchQuery = q.isEmpty ||
          c.title.toLowerCase().contains(q) ||
          c.subtitle.toLowerCase().contains(q);
      return matchCat && matchQuery;
    }).toList();

    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        return Scaffold(
          backgroundColor: const Color(0xFFF6F7FB),
          body: CustomScrollView(
            slivers: [
              // Curved illustrated blue hero header
              SliverToBoxAdapter(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: EdgeInsets.fromLTRB(
                        18,
                        MediaQuery.of(context).padding.top + 14,
                        18,
                        32,
                      ),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF2563EB)],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
                                ),
                                child: Text(
                                  'Katalog Belajar • ${_courses.length} Mapel',
                                  style: ScryblTypography.body(
                                    11,
                                    weight: FontWeight.w700,
                                    color: const Color(0xFFDBEAFE),
                                  ),
                                ),
                              ),
                              const Spacer(),
                              // Grid / List toggle
                              Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    _ViewToggleBtn(
                                      icon: Icons.grid_view_rounded,
                                      active: _isGrid,
                                      onTap: () => setState(() => _isGrid = true),
                                    ),
                                    _ViewToggleBtn(
                                      icon: Icons.view_agenda_outlined,
                                      active: !_isGrid,
                                      onTap: () => setState(() => _isGrid = false),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            ScryblStrings.t('Daftar Mata Pelajaran'),
                            style: ScryblTypography.display(22, color: Colors.white),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            ScryblStrings.t('Pilih mapel untuk membuka peta level belajarmu.'),
                            style: ScryblTypography.body(12.5, color: const Color(0xFFDBEAFE)),
                          ),
                          const SizedBox(height: 14),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.14),
                                  blurRadius: 14,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: _searchCtrl,
                              onChanged: (v) => setState(() => _query = v),
                              style: ScryblTypography.body(13, weight: FontWeight.w500),
                              decoration: InputDecoration(
                                hintText: ScryblStrings.t('Cari mata pelajaran...'),
                                hintStyle:
                                    ScryblTypography.body(12.5, color: const Color(0xFF94A3B8)),
                                prefixIcon: const Icon(
                                  Icons.search_rounded,
                                  size: 20,
                                  color: Color(0xFF94A3B8),
                                ),
                                suffixIcon: _query.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.close_rounded, size: 18),
                                        color: const Color(0xFF94A3B8),
                                        onPressed: () {
                                          _searchCtrl.clear();
                                          setState(() => _query = '');
                                        },
                                      )
                                    : null,
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Rounded bottom lip overlapping #F6F7FB
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: -1,
                      child: Container(
                        height: 18,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF6F7FB),
                          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Category filter chips
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 44,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final cat = _categories[i];
                      final active = cat == _selectedCat;
                      return InkWell(
                        borderRadius: BorderRadius.circular(999),
                        onTap: () => setState(() => _selectedCat = cat),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: active ? const Color(0xFF1D4ED8) : Colors.white,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: active ? const Color(0xFF1D4ED8) : const Color(0xFFE2E8F0),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            ScryblStrings.t(cat),
                            style: ScryblTypography.body(
                              12,
                              weight: FontWeight.w700,
                              color: active ? Colors.white : const Color(0xFF475569),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 10)),
              if (_isGrid)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.86,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, i) {
                        final c = filtered[i];
                        final progress = state.subjectProgress(c.title);
                        final pct = (progress * 100).round();
                        return _CourseGridCard(
                          item: c,
                          progress: progress,
                          pct: pct,
                          onTap: () => _openCourse(context, c, progress),
                        );
                      },
                      childCount: filtered.length,
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                  sliver: SliverList.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final c = filtered[i];
                      final progress = state.subjectProgress(c.title);
                      final pct = (progress * 100).round();
                      return _CourseListCard(
                        item: c,
                        progress: progress,
                        pct: pct,
                        onTap: () => _openCourse(context, c, progress),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void _openCourse(BuildContext context, _CourseItem c, double progress) {
    Navigator.pushNamed(
      context,
      ScryblRoutes.masteryPath,
      arguments: {
        'title': c.title,
        'pose': c.pose,
        'progress': progress,
        'accent': c.iconColor,
      },
    );
  }
}

class _ViewToggleBtn extends StatelessWidget {
  const _ViewToggleBtn({
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: active ? const Color(0xFF1D4ED8) : Colors.white70,
        ),
      ),
    );
  }
}

class _CourseGridCard extends StatelessWidget {
  const _CourseGridCard({
    required this.item,
    required this.progress,
    required this.pct,
    required this.onTap,
  });

  final _CourseItem item;
  final double progress;
  final int pct;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE6EBF3)),
          boxShadow: [
            BoxShadow(
              color: ScryblColors.ink.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Illustrated themed banner
            Container(
              height: 94,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [item.bgTop, item.bgBottom],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -12,
                    bottom: -14,
                    child: Icon(
                      item.icon ?? Icons.auto_stories_rounded,
                      size: 74,
                      color: item.iconColor.withValues(alpha: 0.14),
                    ),
                  ),
                  Positioned(
                    top: 9,
                    right: 9,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.88),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '$pct%',
                        style: ScryblTypography.body(
                          10.5,
                          weight: FontWeight.w800,
                          color: item.iconColor,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    top: 12,
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.90),
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(color: item.iconColor.withValues(alpha: 0.16)),
                      ),
                      alignment: Alignment.center,
                      child: item.emblemText != null
                          ? Text(
                              item.emblemText!,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: item.iconColor,
                              ),
                            )
                          : Icon(item.icon, size: 23, color: item.iconColor),
                    ),
                  ),
                  if (item.bannerTag.isNotEmpty)
                    Positioned(
                      left: 12,
                      bottom: 8,
                      child: Text(
                        item.bannerTag,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.4,
                          color: item.iconColor.withValues(alpha: 0.82),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(11, 10, 11, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ScryblStrings.subjectName(item.title),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ScryblTypography.display(13.2, color: ScryblColors.ink),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: ScryblTypography.body(11, color: ScryblColors.inkMuted, height: 1.25),
                    ),
                    const Spacer(),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 5.5,
                        backgroundColor: const Color(0xFFEFF2F7),
                        valueColor: AlwaysStoppedAnimation(item.iconColor),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CourseListCard extends StatelessWidget {
  const _CourseListCard({
    required this.item,
    required this.progress,
    required this.pct,
    required this.onTap,
  });

  final _CourseItem item;
  final double progress;
  final int pct;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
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
              width: 58,
              height: 68,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [item.bgTop, item.bgBottom],
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: item.iconColor.withValues(alpha: 0.16)),
              ),
              alignment: Alignment.center,
              child: item.emblemText != null
                  ? Text(
                      item.emblemText!,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: item.iconColor,
                      ),
                    )
                  : Icon(item.icon, size: 26, color: item.iconColor),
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
                          ScryblStrings.subjectName(item.title),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: ScryblTypography.display(14),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '$pct%',
                        style: ScryblTypography.body(
                          11,
                          weight: FontWeight.w800,
                          color: item.iconColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: const Color(0xFFEFF2F7),
                      valueColor: AlwaysStoppedAnimation(item.iconColor),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right_rounded, size: 20, color: ScryblColors.inkMuted),
          ],
        ),
      ),
    );
  }
}
