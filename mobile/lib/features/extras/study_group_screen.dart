import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/extras_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/scrybl_state_views.dart';

class StudyGroupScreen extends StatefulWidget {
  const StudyGroupScreen({super.key});

  @override
  State<StudyGroupScreen> createState() => _StudyGroupScreenState();
}

class _StudyGroupScreenState extends State<StudyGroupScreen> {
  final _codeCtrl = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (ScryblAppState.instance.isAuthenticated) {
      _loading = true;
    }
    _loadRemoteGroups();
  }

  Future<void> _loadRemoteGroups() async {
    if (!ScryblAppState.instance.isAuthenticated) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    try {
      final res = await ExtrasRepository.instance.getStudyGroups();
      final raw = res['groups'];
      if (!mounted || raw is! List) {
        if (mounted) setState(() => _loading = false);
        return;
      }
      final loaded = <StudyGroup>[];
      for (final g in raw) {
        if (g is! Map) continue;
        final gm = Map<String, dynamic>.from(g);
        final rawMembers = gm['members'];
        final members = <StudyGroupMember>[];
        if (rawMembers is List) {
          for (final m in rawMembers) {
            if (m is! Map) continue;
            final mm = Map<String, dynamic>.from(m);
            members.add(
              StudyGroupMember(
                name: mm['name']?.toString() ?? 'Anggota',
                initials: mm['initials']?.toString() ?? 'AG',
                xp: (mm['xp'] as num?)?.toInt() ?? 0,
                progress: (mm['progress'] as num?)?.toDouble() ?? 0.5,
                isMe: mm['isMe'] == true,
              ),
            );
          }
        }
        loaded.add(
          StudyGroup(
            code: gm['code']?.toString() ?? 'GRP',
            name: gm['name']?.toString() ?? 'Grup Belajar',
            subject: gm['subject']?.toString() ?? 'Semua Mapel',
            members: members,
          ),
        );
      }
      ScryblAppState.instance.joinedGroups = loaded;
      if (mounted) setState(() => _loading = false);
    } catch (_) {
      // Tetap gunakan daftar grup lokal bila offline.
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  void _join(ScryblAppState state) {
    final code = _codeCtrl.text.trim();
    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan kode kelas terlebih dahulu.')),
      );
      return;
    }
    final ok = state.joinGroupByCode(code);
    if (ok) {
      _codeCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Berhasil bergabung ke grup "${code.toUpperCase()}"!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kamu sudah tergabung di grup tersebut.')),
      );
    }
  }

  Future<void> _openCreateDialog(ScryblAppState state) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _CreateGroupDialog(state: state),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FC),
          appBar: AppBar(
            title: Text(ScryblStrings.t('Grup Belajar & Diskusi')),
            actions: [
              IconButton(
                tooltip: 'Buat Grup Baru',
                onPressed: () => _openCreateDialog(state),
                icon: const Icon(Icons.group_add_rounded),
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: _loadRemoteGroups,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
              children: [
                // Join via kode kelas
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFE6EBF3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Gabung via Kode Kelas', style: ScryblTypography.display(15)),
                      const SizedBox(height: 4),
                      Text(
                        state.isAuthenticated
                            ? 'Masukkan kode kelas dari teman atau gurumu'
                            : 'Coba kode demo: SCRYBL atau IPA12',
                        style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _codeCtrl,
                              textCapitalization: TextCapitalization.characters,
                              decoration: InputDecoration(
                                hintText: 'Kode kelas...',
                                filled: true,
                                fillColor: const Color(0xFFF6F8FC),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            height: 46,
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: ScryblColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () => _join(state),
                              child: const Text('Gabung'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text('Kelas Saya (${state.joinedGroups.length})',
                    style: ScryblTypography.display(16)),
                const SizedBox(height: 10),
                if (_loading)
                  const ScryblShimmerList(itemCount: 3)
                else if (state.joinedGroups.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 28),
                    child: ScryblEmptyState(
                      icon: Icons.groups_2_outlined,
                      title: 'Belum Ada Grup Belajar',
                      description: 'Gabung memakai kode kelas atau buat grup baru di tombol pojok kanan atas.',
                    ),
                  ),
                for (final group in state.joinedGroups) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFE6EBF3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(group.name, style: ScryblTypography.display(15)),
                                const SizedBox(height: 2),
                                Text(
                                  group.subject,
                                  style: ScryblTypography.body(11.5, color: ScryblColors.inkMuted),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: ScryblColors.primarySoft,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Kode: ${group.code}',
                              style: ScryblTypography.body(
                                11,
                                weight: FontWeight.w800,
                                color: ScryblColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(height: 1, color: ScryblColors.border),
                      const SizedBox(height: 10),
                      for (var i = 0; i < group.members.length; i++) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 22,
                                child: Text(
                                  '#${i + 1}',
                                  style: ScryblTypography.body(
                                    12,
                                    weight: FontWeight.w700,
                                    color: i == 0 ? const Color(0xFFD97706) : ScryblColors.inkMuted,
                                  ),
                                ),
                              ),
                              CircleAvatar(
                                radius: 16,
                                backgroundColor: group.members[i].isMe
                                    ? ScryblColors.primary
                                    : const Color(0xFFE2E8F0),
                                child: Text(
                                  group.members[i].initials,
                                  style: ScryblTypography.body(
                                    11,
                                    weight: FontWeight.w700,
                                    color: group.members[i].isMe ? Colors.white : ScryblColors.ink,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          group.members[i].name,
                                          style: ScryblTypography.body(
                                            13,
                                            weight: group.members[i].isMe
                                                ? FontWeight.w700
                                                : FontWeight.w600,
                                            color: ScryblColors.ink,
                                          ),
                                        ),
                                        Text(
                                          '${group.members[i].xp} XP',
                                          style: ScryblTypography.body(
                                            11.5,
                                            weight: FontWeight.w700,
                                            color: ScryblColors.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(999),
                                      child: LinearProgressIndicator(
                                        value: group.members[i].progress,
                                        minHeight: 5,
                                        backgroundColor: const Color(0xFFE2E8F0),
                                        valueColor: AlwaysStoppedAnimation(
                                          group.members[i].isMe
                                              ? ScryblColors.primary
                                              : const Color(0xFF10B981),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
          ),
        );
      },
    );
  }
}

class _CreateGroupDialog extends StatefulWidget {
  const _CreateGroupDialog({required this.state});

  final ScryblAppState state;

  @override
  State<_CreateGroupDialog> createState() => _CreateGroupDialogState();
}

class _CreateGroupDialogState extends State<_CreateGroupDialog> {
  final _nameCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _subjectCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Buat Grup Belajar', style: ScryblTypography.display(17)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameCtrl,
            decoration: InputDecoration(
              labelText: 'Nama Grup / Kelas',
              hintText: 'Contoh: Pejuang UTBK Malang',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _subjectCtrl,
            decoration: InputDecoration(
              labelText: 'Fokus Mapel',
              hintText: 'Contoh: Matematika & Sains',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            FocusManager.instance.primaryFocus?.unfocus();
            Navigator.pop(context);
          },
          child: const Text('Batal'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: ScryblColors.primary),
          onPressed: () {
            if (_nameCtrl.text.trim().isEmpty) return;
            widget.state.createGroup(_nameCtrl.text, _subjectCtrl.text);
            FocusManager.instance.primaryFocus?.unfocus();
            Navigator.pop(context);
          },
          child: const Text('Buat Grup'),
        ),
      ],
    );
  }
}
