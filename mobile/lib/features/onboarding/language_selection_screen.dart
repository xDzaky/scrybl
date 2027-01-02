import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_ui.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key, this.fromSettings = false});

  final bool fromSettings;

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String _selected = 'id';

  static const _languages = [
    (code: 'id', name: 'Bahasa Indonesia', region: 'Indonesia', colors: [Color(0xFFDC2626), Color(0xFFFFFFFF)]),
    (code: 'en', name: 'English', region: 'United States', colors: [Color(0xFF1D4ED8), Color(0xFFDC2626), Color(0xFFFFFFFF)]),
    (code: 'jp', name: '日本語 (Japanese)', region: 'Japan', colors: [Color(0xFFFFFFFF), Color(0xFFDC2626)]),
    (code: 'kr', name: '한국어 (Korean)', region: 'South Korea', colors: [Color(0xFFFFFFFF), Color(0xFF1D4ED8), Color(0xFFDC2626)]),
    (code: 'fr', name: 'Français', region: 'France', colors: [Color(0xFF1D4ED8), Color(0xFFFFFFFF), Color(0xFFDC2626)]),
    (code: 'de', name: 'Deutsch', region: 'Germany', colors: [Color(0xFF0F172A), Color(0xFFDC2626), Color(0xFFF59E0B)]),
  ];

  @override
  void initState() {
    super.initState();
    final current = ScryblAppState.instance.selectedLanguage;
    final match = _languages.where((l) => l.name == current).firstOrNull;
    if (match != null) {
      _selected = match.code;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(ScryblStrings.t('Pilih Bahasa'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(ScryblStrings.t('Bahasa Aplikasi & Materi'), style: ScryblTypography.display(20)),
          const SizedBox(height: 6),
          Text(
            ScryblStrings.t('Kamu bisa menggantinya kapan saja melalui menu Pengaturan di profil.'),
            style: ScryblTypography.body(13, color: ScryblColors.inkMuted),
          ),
          const SizedBox(height: 16),
          ..._languages.map((lang) {
            final isSel = lang.code == _selected;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ScryblCard(
                onTap: () {
                  setState(() => _selected = lang.code);
                  ScryblAppState.instance.setLanguage(lang.name);
                },
                color: isSel ? ScryblColors.primarySoft : ScryblColors.surface,
                borderColor: isSel ? ScryblColors.primary : ScryblColors.border,
                child: Row(
                  children: [
                    _FlagSwatch(code: lang.code),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(lang.name, style: ScryblTypography.body(14, weight: FontWeight.w700, color: ScryblColors.ink)),
                          Text(lang.region, style: ScryblTypography.body(12, color: ScryblColors.inkMuted)),
                        ],
                      ),
                    ),
                    Icon(
                      isSel ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                      color: isSel ? ScryblColors.primary : ScryblColors.divider,
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          ScryblPrimaryButton(
            label: widget.fromSettings
                ? ScryblStrings.t('Simpan Perubahan')
                : ScryblStrings.t('Lanjut ke Beranda →'),
            onPressed: () {
              final chosen = _languages.firstWhere(
                (l) => l.code == _selected,
                orElse: () => _languages.first,
              );
              ScryblAppState.instance.setLanguage(chosen.name);
              if (widget.fromSettings) {
                Navigator.pop(context);
              } else {
                ScryblAppState.instance.setMainTabIndex(0);
                Navigator.pushReplacementNamed(context, ScryblRoutes.home);
              }
            },
          ),
        ],
      ),
    );
  }
}

/// Render bendera negara akurat dengan proporsi geometris bersih.
class _FlagSwatch extends StatelessWidget {
  const _FlagSwatch({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    Widget flag;
    switch (code) {
      case 'id':
        flag = const Column(
          children: [
            Expanded(child: ColoredBox(color: Color(0xFFCE1126), child: SizedBox.expand())),
            Expanded(child: ColoredBox(color: Colors.white, child: SizedBox.expand())),
          ],
        );
      case 'fr':
        flag = const Row(
          children: [
            Expanded(child: ColoredBox(color: Color(0xFF002395), child: SizedBox.expand())),
            Expanded(child: ColoredBox(color: Colors.white, child: SizedBox.expand())),
            Expanded(child: ColoredBox(color: Color(0xFFED2939), child: SizedBox.expand())),
          ],
        );
      case 'de':
        flag = const Column(
          children: [
            Expanded(child: ColoredBox(color: Colors.black, child: SizedBox.expand())),
            Expanded(child: ColoredBox(color: Color(0xFFDD0000), child: SizedBox.expand())),
            Expanded(child: ColoredBox(color: Color(0xFFFFCE00), child: SizedBox.expand())),
          ],
        );
      case 'jp':
        flag = const ColoredBox(
          color: Colors.white,
          child: Center(
            child: CircleAvatar(radius: 7, backgroundColor: Color(0xFFBC002D)),
          ),
        );
      case 'kr':
        flag = ColoredBox(
          color: Colors.white,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(top: 3, left: 4, child: Transform.rotate(angle: -0.65, child: const SizedBox(width: 6, height: 1.5, child: ColoredBox(color: Color(0xFF0F172A))))),
              Positioned(top: 3, right: 4, child: Transform.rotate(angle: 0.65, child: const SizedBox(width: 6, height: 1.5, child: ColoredBox(color: Color(0xFF0F172A))))),
              Positioned(bottom: 3, left: 4, child: Transform.rotate(angle: 0.65, child: const SizedBox(width: 6, height: 1.5, child: ColoredBox(color: Color(0xFF0F172A))))),
              Positioned(bottom: 3, right: 4, child: Transform.rotate(angle: -0.65, child: const SizedBox(width: 6, height: 1.5, child: ColoredBox(color: Color(0xFF0F172A))))),
              const ClipOval(
                child: SizedBox(
                  width: 12,
                  height: 12,
                  child: Column(
                    children: [
                      Expanded(child: ColoredBox(color: Color(0xFFCD2E3A), child: SizedBox.expand())),
                      Expanded(child: ColoredBox(color: Color(0xFF0047A0), child: SizedBox.expand())),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      default:
        // US flag simplified clean bands + navy canton
        flag = Stack(
          children: [
            Column(
              children: List.generate(
                7,
                (i) => Expanded(
                  child: ColoredBox(
                    color: i.isEven ? const Color(0xFFB22234) : Colors.white,
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
            const Align(
              alignment: Alignment.topLeft,
              child: FractionallySizedBox(
                widthFactor: 0.45,
                heightFactor: 0.57,
                child: ColoredBox(color: Color(0xFF3C3B6E)),
              ),
            ),
          ],
        );
    }

    return Container(
      width: 36,
      height: 24,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: ScryblColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: flag,
    );
  }
}
