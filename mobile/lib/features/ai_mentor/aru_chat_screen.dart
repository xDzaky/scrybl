import 'dart:async';
import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/learning_repository.dart';
import '../../core/models/aru_pose.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_animations.dart';

class _ChatThread {
  _ChatThread({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.messages,
  });

  final String id;
  String title;
  final String subtitle;
  final List<(bool isUser, String text)> messages;
  bool isPinned = false;
}

class AruChatScreen extends StatefulWidget {
  const AruChatScreen({super.key});

  @override
  State<AruChatScreen> createState() => _AruChatScreenState();
}

class _AruChatScreenState extends State<AruChatScreen> {
  final _input = TextEditingController();
  late List<(bool isUser, String text)> _messages;
  late List<_ChatThread> _history;
  String _activeThreadId = 'new';
  bool _typing = false;
  Timer? _replyTimer;

  static const _quickPrompts = [
    'Bedanya D > 0 dan D = 0?',
    'Kenapa gram ke kg?',
    'Beda fakta & opini?',
  ];

  @override
  void initState() {
    super.initState();
    _history = [
      _ChatThread(
        id: 't1',
        title: 'Diskriminan Persamaan Kuadrat',
        subtitle: 'Matematika • Hari ini',
        messages: const [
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
        messages: const [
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
        messages: const [
          (true, 'Cara cepat membedakan fakta dan opini?'),
          (
            false,
            'Cek apakah kalimatnya berisi data terukur/terbukti (fakta) atau mengandung penilaian subjektif seperti "menurut saya" atau "sangat baik" (opini).',
          ),
        ],
      ),
    ];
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

  Future<void> _showThreadMenu(BuildContext itemContext, _ChatThread thread) async {
    final renderBox = itemContext.findRenderObject() as RenderBox?;
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox?;
    if (renderBox == null || overlay == null) return;

    final offset = renderBox.localToGlobal(Offset.zero, ancestor: overlay);
    final size = renderBox.size;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(offset.dx + 24, offset.dy + size.height - 6, size.width, 1),
      Offset.zero & overlay.size,
    );

    final action = await showMenu<String>(
      context: context,
      position: position,
      color: ScryblColors.surface,
      elevation: 10,
      shadowColor: ScryblColors.ink.withValues(alpha: 0.16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE6EBF3)),
      ),
      items: [
        PopupMenuItem<String>(
          value: 'pin',
          child: Row(
            children: [
              Icon(
                thread.isPinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
                size: 18,
                color: thread.isPinned ? ScryblColors.primary : ScryblColors.ink,
              ),
              const SizedBox(width: 12),
              Text(
                thread.isPinned ? 'Lepas Sematan' : 'Sematkan',
                style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink),
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'rename',
          child: Row(
            children: [
              const Icon(Icons.edit_outlined, size: 18, color: ScryblColors.ink),
              const SizedBox(width: 12),
              Text(
                'Ganti Nama',
                style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.ink),
              ),
            ],
          ),
        ),
        const PopupMenuDivider(height: 8),
        PopupMenuItem<String>(
          value: 'delete',
          child: Row(
            children: [
              const Icon(Icons.delete_outline_rounded, size: 18, color: ScryblColors.danger),
              const SizedBox(width: 12),
              Text(
                'Delete',
                style: ScryblTypography.body(13.5, weight: FontWeight.w600, color: ScryblColors.danger),
              ),
            ],
          ),
        ),
      ],
    );

    if (!mounted || action == null) return;

    if (action == 'pin') {
      setState(() => thread.isPinned = !thread.isPinned);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            thread.isPinned ? '"${thread.title}" disematkan.' : 'Sematan dilepas.',
          ),
        ),
      );
    } else if (action == 'rename') {
      await _renameThread(thread);
    } else if (action == 'delete') {
      _deleteThread(thread);
    }
  }

  Future<void> _renameThread(_ChatThread thread) async {
    final newTitle = await showDialog<String>(
      context: context,
      builder: (_) => _RenameThreadDialog(initialTitle: thread.title),
    );

    if (!mounted || newTitle == null || newTitle.isEmpty) return;
    setState(() => thread.title = newTitle);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Nama obrolan diubah menjadi "$newTitle".')),
    );
  }

  void _deleteThread(_ChatThread thread) {
    final removedIndex = _history.indexWhere((t) => t.id == thread.id);
    if (removedIndex == -1) return;
    final wasActive = _activeThreadId == thread.id;
    final previousMessages = List<(bool isUser, String text)>.of(_messages);

    setState(() {
      _history.removeAt(removedIndex);
      if (wasActive) {
        _activeThreadId = 'new';
        _typing = false;
        _messages = [
          (false, 'Halo! Ada rumus atau materi teks yang masih bikin bingung?'),
        ];
      }
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Obrolan "${thread.title}" dihapus.'),
          action: SnackBarAction(
            label: 'Urungkan',
            onPressed: () {
              if (!mounted) return;
              setState(() {
                final insertAt = removedIndex.clamp(0, _history.length);
                _history.insert(insertAt, thread);
                if (wasActive) {
                  _activeThreadId = thread.id;
                  _messages = previousMessages;
                }
              });
            },
          ),
        ),
      );
  }

  Future<void> _send([String? preset]) async {
    final txt = (preset ?? _input.text).trim();
    if (txt.isEmpty || _typing) return;

    final historyPayload = _messages
        .where((m) => m.$2.trim().isNotEmpty)
        .map((m) => <String, String>{
              'role': m.$1 ? 'user' : 'assistant',
              'content': m.$2,
            })
        .toList();

    setState(() {
      _messages.add((true, txt));
      _typing = true;
      _input.clear();
    });
    _replyTimer?.cancel();

    if (ScryblAppState.instance.isAuthenticated) {
      try {
        final reply = await LearningRepository.instance.sendAiChat(
          message: txt,
          history: historyPayload,
        );
        if (!mounted) return;
        setState(() {
          _typing = false;
          _messages.add((false, reply));
        });
        return;
      } catch (_) {
        // Fallback ke balasan lokal ramah jika offline/AI sedang sibuk.
      }
    }

    _replyTimer = Timer(const Duration(milliseconds: 650), () {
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

  Widget _buildThreadTile(_ChatThread t) {
    final active = _activeThreadId == t.id;
    return Builder(
      builder: (itemCtx) => ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: active ? ScryblColors.primarySoft : null,
        leading: Icon(
          t.isPinned ? Icons.push_pin_rounded : Icons.chat_bubble_outline_rounded,
          size: 18,
          color: (active || t.isPinned) ? ScryblColors.primary : ScryblColors.inkMuted,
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
        onLongPress: () => _showThreadMenu(itemCtx, t),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showSuggestions = _messages.length <= 1;
    final pinnedThreads = _history.where((t) => t.isPinned).toList();
    final recentThreads = _history.where((t) => !t.isPinned).toList();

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
              const SizedBox(height: 14),
              Expanded(
                child: _history.isEmpty
                    ? Center(
                        child: Text(
                          'Belum ada riwayat obrolan.',
                          style: ScryblTypography.body(12.5, color: ScryblColors.inkMuted),
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        children: [
                          if (pinnedThreads.isNotEmpty) ...[
                            Padding(
                              padding: const EdgeInsets.fromLTRB(6, 2, 6, 4),
                              child: Text(
                                'DISEMATKAN',
                                style: ScryblTypography.body(
                                  10.5,
                                  weight: FontWeight.w700,
                                  color: ScryblColors.primary,
                                ),
                              ),
                            ),
                            ...pinnedThreads.map(_buildThreadTile),
                            const SizedBox(height: 10),
                          ],
                          if (recentThreads.isNotEmpty) ...[
                            Padding(
                              padding: const EdgeInsets.fromLTRB(6, 2, 6, 4),
                              child: Text(
                                'TERBARU',
                                style: ScryblTypography.body(
                                  10.5,
                                  weight: FontWeight.w700,
                                  color: ScryblColors.inkMuted,
                                ),
                              ),
                            ),
                            ...recentThreads.map(_buildThreadTile),
                          ],
                        ],
                      ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                child: Text(
                  'Tahan tekan obrolan untuk menyematkan, mengganti nama, atau menghapus.',
                  style: ScryblTypography.body(11, color: ScryblColors.inkMuted),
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

class _RenameThreadDialog extends StatefulWidget {
  const _RenameThreadDialog({required this.initialTitle});

  final String initialTitle;

  @override
  State<_RenameThreadDialog> createState() => _RenameThreadDialogState();
}

class _RenameThreadDialogState extends State<_RenameThreadDialog> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.initialTitle);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ScryblColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Ganti Nama Obrolan', style: ScryblTypography.display(17)),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        style: ScryblTypography.body(14, color: ScryblColors.ink),
        decoration: InputDecoration(
          hintText: 'Masukkan judul baru',
          filled: true,
          fillColor: const Color(0xFFF6F8FC),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: ScryblColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: ScryblColors.primary, width: 1.5),
          ),
        ),
        onSubmitted: (val) {
          FocusManager.instance.primaryFocus?.unfocus();
          Navigator.of(context).pop(val.trim());
        },
      ),
      actions: [
        TextButton(
          onPressed: () {
            FocusManager.instance.primaryFocus?.unfocus();
            Navigator.of(context).pop();
          },
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () {
            FocusManager.instance.primaryFocus?.unfocus();
            Navigator.of(context).pop(_ctrl.text.trim());
          },
          style: FilledButton.styleFrom(
            backgroundColor: ScryblColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
