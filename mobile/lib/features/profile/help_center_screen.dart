import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/widgets/scrybl_ui.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  static const _faqs = [
    (
      q: 'Kapan maskot Dazi muncul di aplikasi?',
      a: 'Dazi hanya muncul di materi penjelasan berbasis teks (pembuka, tips cepat, dan penutup), Bank Salah, Latihan Terbimbing, serta AI Mentor. Layar video dan mode ujian tetap bersih tanpa Aru agar fokus penuh.',
    ),
    (
      q: 'Apa fungsi Bank Salah Otomatis?',
      a: 'Setiap jawaban kuis yang keliru otomatis disimpan per sub-bab dengan tombol Bedah Bareng Dazi dan jadwal ulang (spaced repetition) supaya tidak mudah lupa.',
    ),
    (
      q: 'Bagaimana cara menyelamatkan streak yang terancam?',
      a: 'Kamu bisa memakai 1 Streak Freeze bulanan atau menyelesaikan Misi Pemulihan berisi 5 soal review singkat dari bab yang pernah dipelajari.',
    ),
    (
      q: 'Apakah data progres sudah tersinkron ke server?',
      a: 'Saat ini frontend berjalan dengan data lokal (mock). Setelah endpoint tim backend siap, sinkronisasi otomatis aktif lewat ApiConfig.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pusat Bantuan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ScryblCard(
            color: ScryblColors.primarySoft,
            borderColor: ScryblColors.primaryBorder,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Butuh bantuan cepat?', style: ScryblTypography.display(16, color: ScryblColors.primary)),
                const SizedBox(height: 4),
                Text('Cek pertanyaan paling sering di bawah ini.', style: ScryblTypography.body(12, color: ScryblColors.inkSecondary)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ..._faqs.map(
            (faq) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ScryblCard(
                padding: EdgeInsets.zero,
                child: ExpansionTile(
                  shape: const Border(),
                  title: Text(faq.q, style: ScryblTypography.body(13, weight: FontWeight.w700, color: ScryblColors.ink)),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  children: [
                    Text(faq.a, style: ScryblTypography.body(12, color: ScryblColors.inkSecondary)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
