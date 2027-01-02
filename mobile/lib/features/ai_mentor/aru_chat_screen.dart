import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/learning_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/models/aru_pose.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/utils/gallery_permission.dart';
import '../../core/widgets/scrybl_animations.dart';

class _ChatThread {
  _ChatThread({
    required this.id,
    required this.title,
    required this.subtitle,
    required List<(bool isUser, String text, String? imageB64)> messages,
    this.isPinned = false,
  }) : messages = List<(bool isUser, String text, String? imageB64)>.of(messages);

  final String id;
  String title;
  String subtitle;
  final List<(bool isUser, String text, String? imageB64)> messages;
  bool isPinned;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'isPinned': isPinned,
        'messages': messages
            .map((m) => {
                  'u': m.$1,
                  't': m.$2,
                  if (m.$3 != null && m.$3!.isNotEmpty) 'img': m.$3,
                })
            .toList(),
      };

  factory _ChatThread.fromJson(Map<String, dynamic> json) {
    final rawMsgs = (json['messages'] as List?) ?? const [];
    final parsed = <(bool isUser, String text, String? imageB64)>[];
    for (final item in rawMsgs) {
      if (item is Map) {
        final rawImg = item['img']?.toString();
        parsed.add((
          item['u'] == true,
          item['t']?.toString() ?? '',
          (rawImg != null && rawImg.isNotEmpty) ? rawImg : null,
        ));
      }
    }
    return _ChatThread(
      id: json['id']?.toString() ?? 't_${DateTime.now().millisecondsSinceEpoch}',
      title: json['title']?.toString() ?? 'Obrolan',
      subtitle: json['subtitle']?.toString() ?? 'Dazi AI',
      messages: parsed,
      isPinned: json['isPinned'] == true,
    );
  }
}

class AruChatScreen extends StatefulWidget {
  const AruChatScreen({super.key});

  @override
  State<AruChatScreen> createState() => _AruChatScreenState();
}

class _AruChatScreenState extends State<AruChatScreen> {
  static const String _storageHistoryKey = 'scrybl_dazi_chat_history_v1';
  static const String _storageActiveKey = 'scrybl_dazi_active_thread_v1';

  final _input = TextEditingController();
  final _scrollCtrl = ScrollController();
  final _imagePicker = ImagePicker();
  late List<(bool isUser, String text, String? imageB64)> _messages;
  late List<_ChatThread> _history;
  String _activeThreadId = 'new';
  bool _typing = false;
  Uint8List? _pendingImageBytes;
  Timer? _replyTimer;

  List<String> get _quickPrompts {
    final activeSubject = ScryblAppState.instance.lastOpenedSubject;
    return [
      'Ringkas inti materi $activeSubject!',
      'Bedanya D > 0 dan D = 0?',
      'Kenapa gram ke kg?',
      'Beda fakta & opini?',
    ];
  }

  List<_ChatThread> _defaultHistory() => [
        _ChatThread(
          id: 't1',
          title: 'Diskriminan Persamaan Kuadrat',
          subtitle: 'Matematika • Hari ini',
          messages: const [
            (true, 'Apa bedanya D > 0 dan D = 0 di persamaan kuadrat?', null),
            (
              false,
              'Jika D > 0, persamaan punya dua akar real berbeda. Kalau D = 0, kedua akarnya sama (kembar).',
              null,
            ),
          ],
        ),
        _ChatThread(
          id: 't2',
          title: 'Hukum Newton II',
          subtitle: 'Sains • Kemarin',
          messages: const [
            (true, 'Kenapa gram harus diubah ke kg dulu?', null),
            (
              false,
              'Karena satuan standar SI untuk gaya (Newton) memakai kg · m/s². Kalau massanya masih gram, hasilnya meleset 1.000×.',
              null,
            ),
          ],
        ),
        _ChatThread(
          id: 't3',
          title: 'Ide Pokok Teks Argumentasi',
          subtitle: 'Bahasa Indonesia • 3 hari lalu',
          messages: const [
            (true, 'Cara cepat membedakan fakta dan opini?', null),
            (
              false,
              'Cek apakah kalimatnya berisi data terukur/terbukti (fakta) atau mengandung penilaian subjektif seperti "menurut saya" atau "sangat baik" (opini).',
              null,
            ),
          ],
        ),
      ];

  @override
  void initState() {
    super.initState();
    _history = _defaultHistory();
    _messages = [
      (false, ScryblStrings.t('Halo! Ada rumus atau materi teks yang masih bikin bingung?'), null),
    ];
    _loadPersistentHistory();
  }

  Future<void> _pickQuestionPhoto() async {
    final granted = await requestNativeGalleryPermission();
    if (!granted) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ScryblStrings.tr(
              'Izin akses galeri diperlukan untuk melampirkan foto soal.',
              'Gallery permission is needed to attach a question photo.',
            ),
          ),
        ),
      );
      return;
    }
    try {
      final picked = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 960,
        imageQuality: 72,
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      if (!mounted) return;
      setState(() => _pendingImageBytes = bytes);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ScryblStrings.tr(
              'Gagal memilih foto soal. Coba lagi ya.',
              'Could not pick photo. Please try again.',
            ),
          ),
        ),
      );
    }
  }

  Future<void> _loadPersistentHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageHistoryKey);
      final savedActive = prefs.getString(_storageActiveKey);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          final loaded = <_ChatThread>[];
          for (final item in decoded) {
            if (item is Map) {
              loaded.add(_ChatThread.fromJson(Map<String, dynamic>.from(item)));
            }
          }
          if (!mounted) return;
          setState(() {
            _history = loaded;
            if (savedActive != null && savedActive != 'new') {
              final found = _history.where((t) => t.id == savedActive).firstOrNull;
              if (found != null) {
                _activeThreadId = found.id;
                _messages = List.of(found.messages);
              }
            }
          });
          _scrollToBottom();
        }
      }
    } catch (_) {
      // Tetap aman jika penyimpanan lokal belum tersedia.
    }
  }

  Future<void> _savePersistentHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(_history.map((t) => t.toJson()).toList());
      await prefs.setString(_storageHistoryKey, encoded);
      await prefs.setString(_storageActiveKey, _activeThreadId);
    } catch (_) {
      // Abaikan jika penyimpanan lokal tidak tersedia.
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollCtrl.hasClients) return;
      _scrollCtrl.animateTo(
        _scrollCtrl.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _replyTimer?.cancel();
    _input.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _startNewChat() {
    setState(() {
      _activeThreadId = 'new';
      _typing = false;
      _pendingImageBytes = null;
      _messages = [
        (false, ScryblStrings.t('Halo! Ada rumus atau materi teks yang masih bikin bingung?'), null),
      ];
    });
    _savePersistentHistory();
    Navigator.of(context).pop();
  }

  void _loadThread(_ChatThread thread) {
    setState(() {
      _activeThreadId = thread.id;
      _typing = false;
      _messages = List.of(thread.messages);
    });
    _savePersistentHistory();
    _scrollToBottom();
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
                'Hapus',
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
      _savePersistentHistory();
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
    _savePersistentHistory();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Nama obrolan diubah menjadi "$newTitle".')),
    );
  }

  void _deleteThread(_ChatThread thread) {
    final removedIndex = _history.indexWhere((t) => t.id == thread.id);
    if (removedIndex == -1) return;
    final wasActive = _activeThreadId == thread.id;
    final previousMessages = List<(bool isUser, String text, String? imageB64)>.of(_messages);

    setState(() {
      _history.removeAt(removedIndex);
      if (wasActive) {
        _activeThreadId = 'new';
        _typing = false;
        _messages = [
          (false, ScryblStrings.t('Halo! Ada rumus atau materi teks yang masih bikin bingung?'), null),
        ];
      }
    });
    _savePersistentHistory();

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Obrolan "${thread.title}" dihapus.'),
          action: SnackBarAction(
            label: ScryblStrings.t('Urungkan'),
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
              _savePersistentHistory();
            },
          ),
        ),
      );
  }

  String _makeThreadTitle(String prompt) {
    final clean = prompt.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (clean.length <= 36) return clean;
    return '${clean.substring(0, 36)}…';
  }

  void _appendReplyToThread(String threadId, String reply) {
    final target = _history.where((t) => t.id == threadId).firstOrNull;
    if (target != null) {
      target.messages.add((false, reply, null));
    }
    if (_activeThreadId == threadId) {
      _messages.add((false, reply, null));
    }
    _savePersistentHistory();
    _scrollToBottom();
  }

  Future<void> _send([String? preset]) async {
    final attachedBytes = preset == null ? _pendingImageBytes : null;
    final rawTxt = (preset ?? _input.text).trim();
    if ((rawTxt.isEmpty && attachedBytes == null) || _typing) return;
    final txt = rawTxt.isNotEmpty
        ? rawTxt
        : ScryblStrings.tr(
            'Tolong bantu jelaskan soal pada foto ini langkah demi langkah.',
            'Please explain the problem in this photo step by step.',
          );
    final imageB64 = attachedBytes != null ? base64Encode(attachedBytes) : null;

    final historyPayload = _messages
        .where((m) => m.$2.trim().isNotEmpty)
        .map((m) => <String, String>{
              'role': m.$1 ? 'user' : 'assistant',
              'content': m.$2,
            })
        .toList();

    late String targetThreadId;
    setState(() {
      final msg = (true, txt, imageB64);
      if (_activeThreadId == 'new') {
        final newId = 'chat_${DateTime.now().millisecondsSinceEpoch}';
        final newThread = _ChatThread(
          id: newId,
          title: _makeThreadTitle(txt),
          subtitle: 'Dazi AI • ${ScryblStrings.t('Terbaru')}',
          messages: [msg],
        );
        _history.insert(0, newThread);
        _activeThreadId = newId;
        _messages = [msg];
        targetThreadId = newId;
      } else {
        targetThreadId = _activeThreadId;
        _messages.add(msg);
        final idx = _history.indexWhere((t) => t.id == targetThreadId);
        if (idx != -1) {
          final thread = _history.removeAt(idx);
          thread.messages.add(msg);
          _history.insert(0, thread);
        }
      }
      _typing = true;
      _pendingImageBytes = null;
      _input.clear();
    });
    _savePersistentHistory();
    _scrollToBottom();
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
          _appendReplyToThread(targetThreadId, reply);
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
        _appendReplyToThread(
          targetThreadId,
          ScryblStrings.t('Oke, kita pecah pelan-pelan ya. Coba cek dulu bagian mana yang paling belum jelas dari konsep itu.'),
        );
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
            tooltip: ScryblStrings.t('Riwayat Obrolan'),
            icon: const Icon(Icons.menu_rounded),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: Text(ScryblStrings.t('AI Mentor • Dazi')),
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
                          Text(ScryblStrings.t('AI Dazi'), style: ScryblTypography.display(16)),
                          Text(
                            ScryblStrings.t('Riwayat Obrolan Belajar'),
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
                    label: Text(ScryblStrings.t('Obrolan Baru')),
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
                          ScryblStrings.tr('Belum ada riwayat obrolan.', 'No chat history yet.'),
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
                                ScryblStrings.t('Disematkan').toUpperCase(),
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
                                ScryblStrings.t('Terbaru').toUpperCase(),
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
                  ScryblStrings.tr(
                    'Tahan tekan obrolan untuk menyematkan, mengganti nama, atau menghapus.',
                    'Long-press a chat to pin, rename, or delete.',
                  ),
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
              controller: _scrollCtrl,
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
                  final (isUser, text, imageB64) = m;
                  Uint8List? decodedImg;
                  if (imageB64 != null && imageB64.isNotEmpty) {
                    try {
                      decodedImg = base64Decode(imageB64);
                    } catch (_) {
                      decodedImg = null;
                    }
                  }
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (decodedImg != null) ...[
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.memory(
                                  decodedImg,
                                  width: 240,
                                  height: 148,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                            Text(
                              text,
                              style: ScryblTypography.body(
                                13.5,
                                color: isUser ? Colors.white : ScryblColors.ink,
                                height: 1.4,
                              ),
                            ),
                          ],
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
          if (_pendingImageBytes != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: ScryblColors.primaryBorder),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.memory(
                        _pendingImageBytes!,
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        ScryblStrings.tr(
                          'Foto soal siap dikirim ke Dazi',
                          'Question photo ready to send',
                        ),
                        style: ScryblTypography.body(12.5, weight: FontWeight.w600),
                      ),
                    ),
                    IconButton(
                      tooltip: ScryblStrings.t('Hapus'),
                      visualDensity: VisualDensity.compact,
                      onPressed: () => setState(() => _pendingImageBytes = null),
                      icon: const Icon(Icons.close_rounded, size: 18),
                    ),
                  ],
                ),
              ),
            ),
          // Composer bar modern berbentuk kapsul melayang dengan tombol foto soal & kirim gradient
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 6, 6, 6),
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
                    IconButton(
                      tooltip: ScryblStrings.tr('Lampirkan foto soal', 'Attach question photo'),
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.all(6),
                      constraints: const BoxConstraints(),
                      onPressed: _pickQuestionPhoto,
                      icon: const Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 21,
                        color: ScryblColors.primary,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: TextField(
                        controller: _input,
                        onSubmitted: (_) => _send(),
                        style: ScryblTypography.body(14, color: ScryblColors.ink),
                        decoration: InputDecoration(
                          hintText: ScryblStrings.tr(
                            'Tanya atau kirim foto soal ke Dazi…',
                            'Ask or attach a question photo…',
                          ),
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
