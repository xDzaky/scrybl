import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  static const _faqs = [
    (
      icon: Icons.face_retouching_natural_rounded,
      tint: Color(0xFF1D4ED8),
      softBg: Color(0xFFEFF6FF),
      category: 'Maskot',
      q: 'Kapan maskot Dazi muncul di aplikasi?',
      a: 'Dazi hanya muncul di materi penjelasan berbasis teks (pembuka, tips cepat, dan penutup), Bank Salah, Latihan Terbimbing, serta AI Mentor. Layar video dan mode ujian tetap bersih tanpa Dazi agar fokus penuh.',
    ),
    (
      icon: Icons.auto_fix_high_rounded,
      tint: Color(0xFF0F766E),
      softBg: Color(0xFFF0FDFA),
      category: 'Latihan',
      q: 'Apa fungsi Bank Salah Otomatis?',
      a: 'Setiap jawaban kuis yang keliru otomatis disimpan per sub-bab dengan tombol Bedah Bareng Dazi dan jadwal ulang (spaced repetition) supaya tidak mudah lupa.',
    ),
    (
      icon: Icons.local_fire_department_rounded,
      tint: Color(0xFFEA580C),
      softBg: Color(0xFFFFF7ED),
      category: 'Streak',
      q: 'Bagaimana cara menyelamatkan streak yang terancam?',
      a: 'Kamu bisa memakai 1 Streak Freeze bulanan atau menyelesaikan Misi Pemulihan berisi 5 soal review singkat dari bab yang pernah dipelajari.',
    ),
    (
      icon: Icons.cloud_done_outlined,
      tint: Color(0xFF6D28D9),
      softBg: Color(0xFFF5F3FF),
      category: 'Sinkronisasi',
      q: 'Apakah data progres sudah tersinkron ke server?',
      a: 'Progres belajar, XP, dan profil tersinkron otomatis ke server Scrybl saat terhubung ke internet, dan tetap aman tersimpan di penyimpanan lokal saat sedang offline.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) => Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(title: Text(ScryblStrings.t('Pusat Bantuan'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF1D4ED8)],
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: ScryblColors.primary.withValues(alpha: 0.22),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
                  ),
                  child: const Icon(Icons.support_agent_rounded, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'FAQ • ${_faqs.length} Panduan Cepat',
                          style: ScryblTypography.body(
                            10.5,
                            weight: FontWeight.w700,
                            color: const Color(0xFFDBEAFE),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        ScryblStrings.t('Butuh bantuan cepat?'),
                        style: ScryblTypography.display(17, color: Colors.white),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        ScryblStrings.t('Temukan jawaban pertanyaan paling sering seputar Scrybl & Dazi.'),
                        style: ScryblTypography.body(
                          12,
                          color: Colors.white.withValues(alpha: 0.86),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.only(left: 2, bottom: 10),
            child: Text(
              ScryblStrings.t('Pertanyaan Populer'),
              style: ScryblTypography.display(14.5, color: ScryblColors.ink),
            ),
          ),
          for (var i = 0; i < _faqs.length; i++) ...[
            _FaqTileCard(
              index: i + 1,
              icon: _faqs[i].icon,
              tint: _faqs[i].tint,
              softBg: _faqs[i].softBg,
              category: _faqs[i].category,
              question: ScryblStrings.t(_faqs[i].q),
              answer: _faqs[i].a,
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [
                BoxShadow(
                  color: ScryblColors.ink.withValues(alpha: 0.03),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: ScryblColors.primarySoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.chat_bubble_outline_rounded, color: ScryblColors.primary, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ScryblStrings.tr('Masih ada kendala?', 'Still need help?'),
                        style: ScryblTypography.body(13.5, weight: FontWeight.w700, color: ScryblColors.ink),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        ScryblStrings.tr(
                          'Tanyakan langsung lewat AI Dazi atau hubungi tim pengembang Scrybl.',
                          'Ask AI Dazi directly or reach out to the Scrybl team.',
                        ),
                        style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted, height: 1.35),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }
}

class _FaqTileCard extends StatelessWidget {
  const _FaqTileCard({
    required this.index,
    required this.icon,
    required this.tint,
    required this.softBg,
    required this.category,
    required this.question,
    required this.answer,
  });

  final int index;
  final IconData icon;
  final Color tint;
  final Color softBg;
  final String category;
  final String question;
  final String answer;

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
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: softBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: tint.withValues(alpha: 0.16)),
            ),
            child: Icon(icon, size: 20, color: tint),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '0$index • $category',
                style: ScryblTypography.body(10.5, weight: FontWeight.w700, color: tint),
              ),
              const SizedBox(height: 2),
              Text(
                question,
                style: ScryblTypography.body(13.2, weight: FontWeight.w700, color: ScryblColors.ink, height: 1.3),
              ),
            ],
          ),
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE6EBF3)),
              ),
              child: Text(
                answer,
                style: ScryblTypography.body(12.2, color: ScryblColors.inkSecondary, height: 1.45),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
