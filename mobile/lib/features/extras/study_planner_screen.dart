import 'package:flutter/material.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/state/scrybl_app_state.dart';

class StudyPlannerScreen extends StatefulWidget {
  const StudyPlannerScreen({super.key});

  @override
  State<StudyPlannerScreen> createState() => _StudyPlannerScreenState();
}

class _StudyPlannerScreenState extends State<StudyPlannerScreen> {
  static const _days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
  static const _subjects = [
    'Matematika',
    'Sains',
    'Bahasa Indonesia',
    'Bahasa Inggris',
    'Bahasa Jepang',
    'Bahasa Arab',
    'Bahasa Mandarin',
    'RPL',
    'Informatika',
    'Ekonomi & Statistika',
  ];

  String _selectedDay = 'Sen';

  Future<void> _addSchedule(ScryblAppState state) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => _AddStudyPlanSheet(
        selectedDay: _selectedDay,
        subjects: _subjects,
        onSave: (subject, topic, time) {
          state.addStudyPlan(_selectedDay, subject, topic, time);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final items = state.studyPlans[_selectedDay] ?? [];
        final doneCount = items.where((e) => e.done).length;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FC),
          appBar: AppBar(title: Text(ScryblStrings.t('Jadwal Belajar Mingguan'))),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _addSchedule(state),
            backgroundColor: ScryblColors.primary,
            foregroundColor: Colors.white,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Tambah'),
          ),
          body: Column(
            children: [
              // Strip hari Senin - Minggu
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Row(
                  children: _days.map((d) {
                    final selected = d == _selectedDay;
                    final count = state.studyPlans[d]?.length ?? 0;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedDay = d),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: selected ? ScryblColors.primary : const Color(0xFFF6F8FC),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            children: [
                              Text(
                                d,
                                style: ScryblTypography.body(
                                  12,
                                  weight: FontWeight.w700,
                                  color: selected ? Colors.white : ScryblColors.inkSecondary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: count > 0
                                      ? (selected ? Colors.white : ScryblColors.primary)
                                      : Colors.transparent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Row(
                  children: [
                    Text(
                      'Jadwal Hari $_selectedDay',
                      style: ScryblTypography.display(16),
                    ),
                    const Spacer(),
                    Text(
                      '$doneCount/${items.length} selesai',
                      style: ScryblTypography.body(
                        12,
                        weight: FontWeight.w700,
                        color: ScryblColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Text(
                          'Belum ada jadwal untuk hari $_selectedDay.\nTekan "+ Tambah" untuk membuat rencana.',
                          textAlign: TextAlign.center,
                          style: ScryblTypography.body(13, color: ScryblColors.inkMuted),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, i) {
                          final item = items[i];
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: item.done
                                    ? ScryblColors.successBorder
                                    : const Color(0xFFE6EBF3),
                              ),
                            ),
                            child: CheckboxListTile(
                              value: item.done,
                              activeColor: ScryblColors.success,
                              onChanged: (_) => state.toggleStudyPlan(_selectedDay, item.id),
                              title: Text(
                                item.subject,
                                style: ScryblTypography.body(
                                  14,
                                  weight: FontWeight.w700,
                                  color: item.done ? ScryblColors.inkMuted : ScryblColors.ink,
                                ).copyWith(
                                  decoration: item.done ? TextDecoration.lineThrough : null,
                                ),
                              ),
                              subtitle: Text(
                                '${item.time} • ${item.topic}',
                                style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                              ),
                              secondary: IconButton(
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  size: 20,
                                  color: ScryblColors.inkMuted,
                                ),
                                onPressed: () => state.removeStudyPlan(_selectedDay, item.id),
                              ),
                            ),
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
}

class _AddStudyPlanSheet extends StatefulWidget {
  const _AddStudyPlanSheet({
    required this.selectedDay,
    required this.subjects,
    required this.onSave,
  });

  final String selectedDay;
  final List<String> subjects;
  final void Function(String subject, String topic, String time) onSave;

  @override
  State<_AddStudyPlanSheet> createState() => _AddStudyPlanSheetState();
}

class _AddStudyPlanSheetState extends State<_AddStudyPlanSheet> {
  late String _pickedSubject;
  final _topicCtrl = TextEditingController();
  final _timeCtrl = TextEditingController(text: '19:30');

  @override
  void initState() {
    super.initState();
    _pickedSubject = widget.subjects.first;
  }

  @override
  void dispose() {
    _topicCtrl.dispose();
    _timeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        18,
        16,
        18,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tambah Jadwal (${widget.selectedDay})', style: ScryblTypography.display(17)),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _pickedSubject,
            items: widget.subjects
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _pickedSubject = v);
            },
            decoration: InputDecoration(
              labelText: 'Mata Pelajaran',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _topicCtrl,
            decoration: InputDecoration(
              labelText: 'Topik / Bab',
              hintText: 'Contoh: Latihan 5 soal integral',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _timeCtrl,
            decoration: InputDecoration(
              labelText: 'Jam Belajar',
              hintText: '19:30',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: ScryblColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                final topic = _topicCtrl.text.trim().isEmpty
                    ? 'Sesi Fokus 25 Menit'
                    : _topicCtrl.text.trim();
                final time = _timeCtrl.text.trim().isEmpty ? '19:30' : _timeCtrl.text.trim();
                widget.onSave(_pickedSubject, topic, time);
                FocusManager.instance.primaryFocus?.unfocus();
                Navigator.pop(context);
              },
              child: const Text('Simpan Jadwal'),
            ),
          ),
        ],
      ),
    );
  }
}
