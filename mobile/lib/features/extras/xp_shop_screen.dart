import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/extras_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';

class XpShopScreen extends StatefulWidget {
  const XpShopScreen({super.key});

  @override
  State<XpShopScreen> createState() => _XpShopScreenState();
}

class _XpShopScreenState extends State<XpShopScreen> {
  final Map<String, String> _themeIds = {};
  final Map<String, String> _frameIds = {};
  String _freezeItemId = 'freeze';

  static const _themes = [
    (name: 'Cobalt', cost: 0, color: Color(0xFF1D4ED8), desc: 'Biru klasik khas Scrybl'),
    (name: 'Emerald', cost: 250, color: Color(0xFF059669), desc: 'Hijau segar menenangkan'),
    (name: 'Violet', cost: 300, color: Color(0xFF7C3AED), desc: 'Ungu fokus & kreatif'),
    (name: 'Amber', cost: 350, color: Color(0xFFD97706), desc: 'Oranye hangat energik'),
  ];

  static const _frames = [
    (name: 'Polos', cost: 0, color: Color(0xFFCBD5E1), desc: 'Tampilan bersih standar'),
    (name: 'Neon Cobalt', cost: 180, color: Color(0xFF3B82F6), desc: 'Lingkaran biru menyala'),
    (name: 'Emerald Glow', cost: 220, color: Color(0xFF10B981), desc: 'Cincin hijau modern'),
    (name: 'Emas Juara', cost: 400, color: Color(0xFFF59E0B), desc: 'Bingkai emas spesial'),
  ];

  @override
  void initState() {
    super.initState();
    _loadRemoteShop();
  }

  Future<void> _loadRemoteShop() async {
    if (!ScryblAppState.instance.isAuthenticated) return;
    try {
      final res = await ExtrasRepository.instance.getShop();
      if (!mounted) return;
      final state = ScryblAppState.instance;
      if (res['xpBalance'] is num) state.totalXp = (res['xpBalance'] as num).toInt();
      if (res['streakFreezeCount'] is num) {
        state.streakFreezeCount = (res['streakFreezeCount'] as num).toInt();
      }
      if (res['selectedAccentTheme'] is String) {
        state.selectedAccentTheme = res['selectedAccentTheme'] as String;
      }
      if (res['unlockedThemes'] is List) {
        state.unlockedThemes =
            (res['unlockedThemes'] as List).map((e) => e.toString()).toSet();
      }
      if (res['selectedAvatarFrame'] is String) {
        state.selectedAvatarFrame = res['selectedAvatarFrame'] as String;
      }
      if (res['unlockedFrames'] is List) {
        state.unlockedFrames =
            (res['unlockedFrames'] as List).map((e) => e.toString()).toSet();
      }
      final rawItems = res['items'];
      if (rawItems is List) {
        for (final raw in rawItems) {
          if (raw is! Map) continue;
          final m = Map<String, dynamic>.from(raw);
          final id = m['id']?.toString() ?? '';
          final type = m['itemType']?.toString() ?? '';
          final name = m['name']?.toString() ?? '';
          if (id.isEmpty) continue;
          if (type == 'theme') {
            _themeIds[name] = id;
          } else if (type == 'frame') {
            _frameIds[name] = id;
          } else if (type == 'freeze') {
            _freezeItemId = id;
          }
        }
      }
      setState(() {});
    } catch (_) {
      // Tetap aman di mode offline/guest.
    }
  }

  void _syncPurchaseOrEquip({
    required bool alreadyUnlocked,
    required String? itemId,
    String? accentTheme,
    String? avatarFrame,
  }) {
    if (!ScryblAppState.instance.isAuthenticated) return;
    if (!alreadyUnlocked && itemId != null && itemId.isNotEmpty) {
      ExtrasRepository.instance.purchaseShopItem(itemId).catchError((_) => <String, dynamic>{});
    } else {
      ExtrasRepository.instance
          .equipShopItem(accentTheme: accentTheme, avatarFrame: avatarFrame)
          .catchError((_) {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FC),
          appBar: AppBar(title: Text(ScryblStrings.t('Toko XP'))),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 30),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: state.accentColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.bolt_rounded, size: 30, color: Color(0xFFFDE047)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Saldo XP Kamu',
                            style: ScryblTypography.body(
                              12,
                              color: Colors.white.withValues(alpha: 0.88),
                            ),
                          ),
                          Text(
                            '${state.totalXp} XP',
                            style: ScryblTypography.display(22, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${state.streakFreezeCount} Freeze',
                        style: ScryblTypography.body(
                          11.5,
                          weight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text('Perlindungan Streak', style: ScryblTypography.display(16)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE6EBF3)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F2FE),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.ac_unit_rounded, color: Color(0xFF0284C7), size: 26),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Streak Freeze (1× Pakai)', style: ScryblTypography.display(14.5)),
                          Text(
                            'Dimiliki: ${state.streakFreezeCount} • Lindungi streak 1 hari',
                            style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                          ),
                        ],
                      ),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF0284C7),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {
                        final ok = state.buyStreakFreeze(cost: 200, syncRemote: false);
                        if (ok && state.isAuthenticated) {
                          ExtrasRepository.instance
                              .purchaseShopItem(_freezeItemId)
                              .catchError((_) => <String, dynamic>{});
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(ok
                                ? 'Streak Freeze berhasil dibeli! Dimiliki: ${state.streakFreezeCount}.'
                                : 'XP belum cukup (butuh 200 XP).'),
                          ),
                        );
                      },
                      child: const Text('200 XP'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text('Tema Warna Aksen', style: ScryblTypography.display(16)),
              const SizedBox(height: 10),
              for (final t in _themes) ...[
                Builder(
                  builder: (_) {
                    final unlocked = state.unlockedThemes.contains(t.name);
                    final equipped = state.selectedAccentTheme == t.name;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: equipped ? t.color : const Color(0xFFE6EBF3),
                          width: equipped ? 1.6 : 1.0,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: t.color,
                              shape: BoxShape.circle,
                            ),
                            child: equipped
                                ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(t.name, style: ScryblTypography.display(14)),
                                Text(
                                  t.desc,
                                  style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                                ),
                              ],
                            ),
                          ),
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: equipped
                                  ? ScryblColors.success
                                  : (unlocked ? ScryblColors.ink : t.color),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: equipped
                                ? null
                                : () {
                                    final wasUnlocked = state.unlockedThemes.contains(t.name);
                                    final ok = state.buyOrEquipTheme(t.name, t.cost, syncRemote: false);
                                    if (ok) {
                                      _syncPurchaseOrEquip(
                                        alreadyUnlocked: wasUnlocked,
                                        itemId: _themeIds[t.name],
                                        accentTheme: t.name,
                                      );
                                    }
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(ok
                                            ? 'Tema "${t.name}" aktif!'
                                            : 'XP belum cukup (butuh ${t.cost} XP).'),
                                      ),
                                    );
                                  },
                            child: Text(
                              equipped ? 'Aktif' : (unlocked ? 'Pakai' : '${t.cost} XP'),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
              const SizedBox(height: 14),

              Text('Bingkai Avatar Profil', style: ScryblTypography.display(16)),
              const SizedBox(height: 10),
              for (final f in _frames) ...[
                Builder(
                  builder: (_) {
                    final unlocked = state.unlockedFrames.contains(f.name);
                    final equipped = state.selectedAvatarFrame == f.name;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: equipped ? f.color : const Color(0xFFE6EBF3),
                          width: equipped ? 1.6 : 1.0,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: ScryblColors.primarySoft,
                              border: Border.all(color: f.color, width: 3.5),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              state.initials,
                              style: ScryblTypography.body(
                                11,
                                weight: FontWeight.w800,
                                color: ScryblColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(f.name, style: ScryblTypography.display(14)),
                                Text(
                                  f.desc,
                                  style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                                ),
                              ],
                            ),
                          ),
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: equipped
                                  ? ScryblColors.success
                                  : (unlocked ? ScryblColors.ink : ScryblColors.primary),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: equipped
                                ? null
                                : () {
                                    final wasUnlocked = state.unlockedFrames.contains(f.name);
                                    final ok = state.buyOrEquipFrame(f.name, f.cost, syncRemote: false);
                                    if (ok) {
                                      _syncPurchaseOrEquip(
                                        alreadyUnlocked: wasUnlocked,
                                        itemId: _frameIds[f.name],
                                        avatarFrame: f.name,
                                      );
                                    }
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(ok
                                            ? 'Bingkai "${f.name}" dipasang!'
                                            : 'XP belum cukup (butuh ${f.cost} XP).'),
                                      ),
                                    );
                                  },
                            child: Text(
                              equipped ? 'Dipakai' : (unlocked ? 'Pakai' : '${f.cost} XP'),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
