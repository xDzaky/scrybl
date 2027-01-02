import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';

class FeatureHubScreen extends StatelessWidget {
  const FeatureHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final claimableQuests =
            state.weeklyQuests.where((q) => q.isCompleted && !q.claimed).length;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FC),
          appBar: AppBar(title: Text(ScryblStrings.t('Menu Fitur Scrybl'))),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 30),
            children: [
              // Ringkasan singkat XP & Sertifikat
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: state.accentColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: state.accentColor.withValues(alpha: 0.22),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Semua Fitur Terpusat',
                            style: ScryblTypography.display(16, color: Colors.white),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${state.totalXp} XP • ${state.completedSubjects.length} Sertifikat • ${state.joinedGroups.length} Grup',
                            style: ScryblTypography.body(
                              12,
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.20),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.bolt_rounded, size: 15, color: Color(0xFFFDE047)),
                          const SizedBox(width: 3),
                          Text(
                            '${state.totalXp}',
                            style: ScryblTypography.body(
                              12.5,
                              weight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const _SectionLabel('ALAT BELAJAR'),
              _MenuCard(
                items: [
                  _HubItem(
                    icon: Icons.functions_rounded,
                    color: const Color(0xFF1D4ED8),
                    bg: const Color(0xFFEFF6FF),
                    title: ScryblStrings.t('Bank Rumus'),
                    subtitle: 'Matematika, Fisika, Kimia, Ekonomi & RPL',
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.formulaBank),
                  ),
                  _HubItem(
                    icon: Icons.account_tree_rounded,
                    color: const Color(0xFF0F766E),
                    bg: const Color(0xFFF0FDFA),
                    title: ScryblStrings.t('Mind Map Bab Otomatis'),
                    subtitle: 'Peta konsep cabang interaktif setiap bab',
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.mindMap),
                  ),
                  _HubItem(
                    icon: Icons.style_rounded,
                    color: const Color(0xFF059669),
                    bg: const Color(0xFFECFDF5),
                    title: ScryblStrings.t('Mode Flashcard'),
                    subtitle: 'Kartu hafalan aktif rumus & 5 bahasa + TTS',
                    badge: 'Baru',
                    badgeColor: const Color(0xFF059669),
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.flashcards),
                  ),
                  _HubItem(
                    icon: Icons.calendar_month_rounded,
                    color: const Color(0xFF4F46E5),
                    bg: const Color(0xFFEEF2FF),
                    title: ScryblStrings.t('Jadwal Belajar Mingguan'),
                    subtitle: 'Planner Senin–Minggu agar tetap terarah',
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.studyPlanner),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              const _SectionLabel('KOMUNITAS & TANTANGAN'),
              _MenuCard(
                items: [
                  _HubItem(
                    icon: Icons.groups_3_rounded,
                    color: const Color(0xFF0284C7),
                    bg: const Color(0xFFF0F9FF),
                    title: 'Grup Belajar / Kelas',
                    subtitle: 'Gabung via kode kelas & lihat progres teman',
                    badge: '${state.joinedGroups.length} grup',
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.studyGroups),
                  ),
                  _HubItem(
                    icon: Icons.flag_circle_rounded,
                    color: const Color(0xFFEA580C),
                    bg: const Color(0xFFFFF7ED),
                    title: 'Tantangan Mingguan (Quest)',
                    subtitle: 'Selesaikan misi berhadiah XP ekstra',
                    badge: claimableQuests > 0 ? '$claimableQuests siap klaim' : null,
                    badgeColor: const Color(0xFFEA580C),
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.weeklyQuests),
                  ),
                  _HubItem(
                    icon: Icons.storefront_rounded,
                    color: const Color(0xFF7C3AED),
                    bg: const Color(0xFFF5F3FF),
                    title: 'Toko XP',
                    subtitle: 'Tukar XP dengan Freeze, tema warna & bingkai',
                    badge: '${state.totalXp} XP',
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.xpShop),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              const _SectionLabel('PENCAPAIAN & BERBAGI'),
              _MenuCard(
                items: [
                  _HubItem(
                    icon: Icons.workspace_premium_rounded,
                    color: const Color(0xFFD97706),
                    bg: const Color(0xFFFFFBEB),
                    title: 'Sertifikat Kelulusan Mapel',
                    subtitle: '12 desain unik berstempel Scrybl • Ekspor PNG',
                    badge: '${state.completedSubjects.length}/12',
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.certificates),
                  ),
                  _HubItem(
                    icon: Icons.ios_share_rounded,
                    color: const Color(0xFFDB2777),
                    bg: const Color(0xFFFDF2F8),
                    title: 'Share Card Pencapaian',
                    subtitle: 'Kartu Streak & skor ujian siap ke IG/WA',
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.shareCard),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              const _SectionLabel('LAYAR UTAMA HP'),
              _MenuCard(
                items: [
                  _HubItem(
                    icon: Icons.widgets_rounded,
                    color: const Color(0xFF059669),
                    bg: const Color(0xFFECFDF5),
                    title: 'Widget Layar Utama',
                    subtitle: state.homeWidgetEnabled
                        ? 'Aktif • Menampilkan Streak & target harian'
                        : 'Nonaktif • Ketuk untuk mengatur widget',
                    badge: state.homeWidgetEnabled ? 'Aktif' : 'Off',
                    badgeColor: state.homeWidgetEnabled
                        ? const Color(0xFF059669)
                        : ScryblColors.inkMuted,
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.settings),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(
        text,
        style: ScryblTypography.body(11, weight: FontWeight.w800, color: ScryblColors.inkMuted),
      ),
    );
  }
}

class _HubItem {
  const _HubItem({
    required this.icon,
    required this.color,
    required this.bg,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.badge,
    this.badgeColor,
  });

  final IconData icon;
  final Color color;
  final Color bg;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? badge;
  final Color? badgeColor;
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.items});
  final List<_HubItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(height: 1, indent: 68, color: ScryblColors.border),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              leading: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: items[i].bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(items[i].icon, color: items[i].color, size: 22),
              ),
              title: Text(
                items[i].title,
                style: ScryblTypography.body(
                  13.5,
                  weight: FontWeight.w700,
                  color: ScryblColors.ink,
                ),
              ),
              subtitle: Text(
                items[i].subtitle,
                style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (items[i].badge != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: (items[i].badgeColor ?? items[i].color).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        items[i].badge!,
                        style: ScryblTypography.body(
                          10.5,
                          weight: FontWeight.w700,
                          color: items[i].badgeColor ?? items[i].color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                  ],
                  const Icon(Icons.chevron_right_rounded, color: ScryblColors.inkMuted),
                ],
              ),
              onTap: items[i].onTap,
            ),
          ],
        ],
      ),
    );
  }
}
