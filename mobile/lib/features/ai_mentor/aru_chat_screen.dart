import 'dart:async';
import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/models/aru_pose.dart';
import '../../core/widgets/scrybl_animations.dart';

class _ChatThread {
  const _ChatThread({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.messages,
  });

  final String id;
  final String title;
  final String subtitle;
  final List<(bool isUser, String text)> messages;
}

class AruChatScreen extends StatefulWidget {
  const AruChatScreen({super.key});

  @override
  State<AruChatScreen> createState() => _AruChatScreenState();
}

class _AruChatScreenState extends State<AruChatScreen> {
  final _input = TextEditingController();
  late List<(bool isUser, String text)> _messages;
  String _activeThreadId = 'new';
  bool _typing = false;
  Timer? _replyTimer;

  static const _quickPrompts = [
    'Bedanya D > 0 dan D = 0?',
    'Kenapa gram ke kg?',
    'Beda fakta & opini?',
  ];

  static const _history = [
    _ChatThread(
      id: 't1',
      title: 'Diskriminan Persamaan Kuadrat',
      subtitle: 'Matematika • Hari ini',
      messages: [
        (true, 'Apa bedanya D > 0 dan D = 0 di persamaan kuadrat?'),
        (
          false,
          'Jika D > 0, persamaan punya dua akar real berbeda. Kalau D = 0, kedua akarnya sama (kembar).',
        ),
      ],
    ),
    _ChatThread(
      id: 't2',
      title: 'Hukum Newton II',
      subtitle: 'Sains • Kemarin',
      messages: [
        (true, 'Kenapa gram harus diubah ke kg dulu?'),
        (
          false,
          'Karena satuan standar SI untuk gaya (Newton) memakai kg · m/s². Kalau massanya masih gram, hasilnya meleset 1.000×.',
        ),
      ],
    ),
    _ChatThread(
      id: 't3',
      title: 'Ide Pokok Teks Argumentasi',
      subtitle: 'Bahasa Indonesia • 3 hari lalu',
      messages: [
        (true, 'Cara cepat membedakan fakta dan opini?'),
        (
          false,
          'Cek apakah kalimatnya berisi data terukur/terbukti (fakta) atau mengandung penilaian subjektif seperti "menurut saya" atau "sangat baik" (opini).',
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _messages = [
      (false, 'Halo! Ada rumus atau materi teks yang masih bikin bingung?'),
    ];
  }

  @override
  void dispose() {
    _replyTimer?.cancel();
    _input.dispose();
    super.dispose();
  }

  void _startNewChat() {
    setState(() {
      _activeThreadId = 'new';
      _typing = false;
      _messages = [
        (false, 'Halo! Ada rumus atau materi teks yang masih bikin bingung?'),
      ];
    });
    Navigator.of(context).pop();
  }

  void _loadThread(_ChatThread thread) {
    setState(() {
      _activeThreadId = thread.id;
      _typing = false;
      _messages = List.of(thread.messages);
    });
    Navigator.of(context).pop();
  }

  void _send([String? preset]) {
    final txt = (preset ?? _input.text).trim();
    if (txt.isEmpty) return;
    setState(() {
      _messages.add((true, txt));
      _typing = true;
      _input.clear();
    });
    _replyTimer?.cancel();
    _replyTimer = Timer(const Duration(milliseconds: 850), () {
      if (!mounted) return;
      setState(() {
        _typing = false;
        _messages.add((
          false,
          'Oke, kita pecah pelan-pelan ya. Coba cek dulu bagian mana yang paling belum jelas dari konsep itu.',
        ));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final showSuggestions = _messages.length <= 1;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(
        leading: Builder(
          builder: (ctx) => IconButton(
            tooltip: 'Riwayat Obrolan',
            icon: const Icon(Icons.menu_rounded),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: const Text('AI Mentor • Dazi'),
      ),
      drawer: Drawer(
        backgroundColor: ScryblColors.surface,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: ScryblColors.primarySoft,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        AruPose.defaultPose.assetPath,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.auto_awesome_rounded,
                          color: ScryblColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('AI Dazi', style: ScryblTypography.display(16)),
                          Text(
                            'Riwayat Obrolan Belajar',
                            style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _startNewChat,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Obrolan Baru'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ScryblColors.primary,
                      side: const BorderSide(color: ScryblColors.primaryBorder),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'TERBARU',
                  style: ScryblTypography.body(11, weight: FontWeight.w700, color: ScryblColors.inkMuted),
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemCount: _history.length,
                  itemBuilder: (_, i) {
                    final t = _history[i];
                    final active = _activeThreadId == t.id;
                    return ListTile(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      tileColor: active ? ScryblColors.primarySoft : null,
                      leading: Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 18,
                        color: active ? ScryblColors.primary : ScryblColors.inkMuted,
                      ),
                      title: Text(
                        t.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ScryblTypography.body(
                          13,
                          weight: active ? FontWeight.w700 : FontWeight.w600,
                          color: active ? ScryblColors.primary : ScryblColors.ink,
                        ),
                      ),
                      subtitle: Text(
                        t.subtitle,
                        style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
                      ),
                      onTap: () => _loadThread(t),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              children: [
                // Header sambutan Dazi yang modern & bersih
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 78,
                        height: 78,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [ScryblColors.primarySoft, ScryblColors.hintBg],
                          ),
                          border: Border.all(color: ScryblColors.primaryBorder, width: 1.5),
                        ),
                        child: ClipOval(
                          child: ColorFiltered(
                            colorFilter: const ColorFilter.mode(
                              Colors.white,
                              BlendMode.darken,
                            ),
                            child: Image.asset(
                              AruPose.defaultPose.assetPath,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.auto_awesome_rounded,
                                size: 34,
                                color: ScryblColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Tanya apa saja soal materi teksmu',
                        style: ScryblTypography.body(13, weight: FontWeight.w600, color: ScryblColors.inkSecondary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ..._messages.map((m) {
                  final (isUser, text) = m;
                  return ScryblFadeSlide(
                    duration: const Duration(milliseconds: 240),
                    offsetY: 10,
                    child: Align(
                      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
                        constraints: const BoxConstraints(maxWidth: 286),
                        decoration: BoxDecoration(
                          gradient: isUser
                              ? const LinearGradient(colors: [ScryblColors.primary, ScryblColors.indigo])
                              : null,
                          color: isUser ? null : ScryblColors.surface,
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(18),
                            topRight: const Radius.circular(18),
                            bottomLeft: Radius.circular(isUser ? 18 : 5),
                            bottomRight: Radius.circular(isUser ? 5 : 18),
                          ),
                          border: isUser ? null : Border.all(color: const Color(0xFFE6EBF3)),
                          boxShadow: [
                            BoxShadow(
                              color: ScryblColors.ink.withValues(alpha: isUser ? 0.08 : 0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          text,
                          style: ScryblTypography.body(
                            13.5,
                            color: isUser ? Colors.white : ScryblColors.ink,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                if (_typing) const _TypingBubble(),
              ],
            ),
          ),
          // Quick suggestion chips saat chat baru
          if (showSuggestions)
            SizedBox(
              height: 40,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _quickPrompts.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final prompt = _quickPrompts[i];
                  return ActionChip(
                    label: Text(
                      prompt,
                      style: ScryblTypography.body(12, weight: FontWeight.w600, color: ScryblColors.primary),
                    ),
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: ScryblColors.primaryBorder),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                    onPressed: () => _send(prompt),
                  );
                },
              ),
            ),
          // Composer bar modern berbentuk kapsul melayang dengan tombol kirim gradient di dalam
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              child: Container(
                padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: const Color(0xFFDCE3EF), width: 1.1),
                  boxShadow: [
                    BoxShadow(
                      color: ScryblColors.primary.withValues(alpha: 0.08),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      size: 19,
                      color: ScryblColors.indigo,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _input,
                        onSubmitted: (_) => _send(),
                        style: ScryblTypography.body(14, color: ScryblColors.ink),
                        decoration: InputDecoration(
                          hintText: 'Tanya apa saja ke Dazi…',
                          hintStyle: ScryblTypography.body(13.5, color: const Color(0xFF94A3B8)),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    ScryblPressScale(
                      child: GestureDetector(
                        onTap: () => _send(),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [ScryblColors.primary, ScryblColors.indigo],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: ScryblColors.primary.withValues(alpha: 0.28),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.arrow_upward_rounded,
                            color: Colors.white,
                            size: 21,
                          ),
                        ),
                      ),
                    ),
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

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: ScryblColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE6EBF3)),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScryblPulseDot(color: ScryblColors.primary, size: 7),
            SizedBox(width: 5),
            ScryblPulseDot(color: ScryblColors.indigo, size: 7),
            SizedBox(width: 5),
            ScryblPulseDot(color: ScryblColors.primaryBorder, size: 7),
          ],
        ),
      ),
    );
  }
}
