import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/extras_repository.dart';

class _FormulaEntry {
  const _FormulaEntry({
    required this.category,
    required this.title,
    required this.formula,
    required this.note,
  });

  final String category;
  final String title;
  final String formula;
  final String note;
}

class FormulaBankScreen extends StatefulWidget {
  const FormulaBankScreen({super.key});

  @override
  State<FormulaBankScreen> createState() => _FormulaBankScreenState();
}

class _FormulaBankScreenState extends State<FormulaBankScreen> {
  String _selectedCategory = 'Semua';
  String _query = '';
  List<_FormulaEntry> _allFormulas = List.of(_formulas);

  static const _categories = ['Semua', 'Matematika', 'Fisika', 'Kimia', 'Ekonomi', 'RPL'];

  static const _formulas = [
    _FormulaEntry(
      category: 'Matematika',
      title: 'Diskriminan Persamaan Kuadrat',
      formula: 'D = b² − 4ac',
      note: 'D > 0: 2 akar beda • D = 0: akar kembar • D < 0: tidak real.',
    ),
    _FormulaEntry(
      category: 'Matematika',
      title: 'Rumus ABC',
      formula: 'x = (−b ± √D) / 2a',
      note: 'Digunakan untuk mencari akar ax² + bx + c = 0.',
    ),
    _FormulaEntry(
      category: 'Matematika',
      title: 'Teorema Pythagoras',
      formula: 'c² = a² + b²',
      note: 'Berlaku pada segitiga siku-siku dengan c sisi miring.',
    ),
    _FormulaEntry(
      category: 'Fisika',
      title: 'Hukum Newton II',
      formula: 'ΣF = m · a',
      note: 'Gaya (N) = massa (kg) × percepatan (m/s²).',
    ),
    _FormulaEntry(
      category: 'Fisika',
      title: 'Energi Kinetik',
      formula: 'Ek = ½ · m · v²',
      note: 'Satuan SI energi adalah Joule (J).',
    ),
    _FormulaEntry(
      category: 'Fisika',
      title: 'Kecepatan GLB',
      formula: 'v = s / t',
      note: 'Jarak tempuh (m) dibagi waktu tempuh (s).',
    ),
    _FormulaEntry(
      category: 'Kimia',
      title: 'Jumlah Mol (Massa)',
      formula: 'n = m / Mr',
      note: 'Massa zat (gram) dibagi massa molekul relatif.',
    ),
    _FormulaEntry(
      category: 'Kimia',
      title: 'Molaritas Larutan',
      formula: 'M = n / V',
      note: 'Jumlah mol zat terlarut per liter larutan.',
    ),
    _FormulaEntry(
      category: 'Ekonomi',
      title: 'Elastisitas Permintaan',
      formula: 'Ed = (%ΔQd) / (%ΔP)',
      note: 'Ed > 1: elastis • Ed < 1: inelastis • Ed = 1: uniter.',
    ),
    _FormulaEntry(
      category: 'Ekonomi',
      title: 'Laba / Keuntungan',
      formula: 'π = TR − TC',
      note: 'Total pendapatan dikurangi total biaya.',
    ),
    _FormulaEntry(
      category: 'RPL',
      title: 'Query SQL Dasar',
      formula: 'SELECT col FROM tbl WHERE cond;',
      note: 'Gunakan ORDER BY dan LIMIT untuk merapikan hasil.',
    ),
    _FormulaEntry(
      category: 'RPL',
      title: 'Alur Git Aman',
      formula: 'git pull → add → commit → push',
      note: 'Selalu pull perubahan tim sebelum push agar minim konflik.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadRemoteFormulas();
  }

  Future<void> _loadRemoteFormulas() async {
    try {
      final remote = await ExtrasRepository.instance.getFormulas();
      if (!mounted || remote.isEmpty) return;
      setState(() {
        _allFormulas = remote
            .map(
              (f) => _FormulaEntry(
                category: f.category,
                title: f.title,
                formula: f.formula,
                note: f.note,
              ),
            )
            .toList();
      });
    } catch (_) {
      // Tetap gunakan daftar rumus lokal bila offline.
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _allFormulas.where((f) {
      final matchCat = _selectedCategory == 'Semua' || f.category == _selectedCategory;
      final q = _query.trim().toLowerCase();
      final matchQuery = q.isEmpty ||
          f.title.toLowerCase().contains(q) ||
          f.formula.toLowerCase().contains(q) ||
          f.note.toLowerCase().contains(q);
      return matchCat && matchQuery;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(title: const Text('Bank Rumus & Cheat Sheet')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Cari rumus, mis. Newton, SQL, Mol...',
                prefixIcon: const Icon(Icons.search_rounded, color: ScryblColors.inkMuted),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = _categories[i];
                final active = cat == _selectedCategory;
                return ChoiceChip(
                  label: Text(cat),
                  selected: active,
                  selectedColor: ScryblColors.primary,
                  labelStyle: ScryblTypography.body(
                    12,
                    weight: FontWeight.w700,
                    color: active ? Colors.white : ScryblColors.inkSecondary,
                  ),
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final item = filtered[i];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE6EBF3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: ScryblColors.primarySoft,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              item.category,
                              style: ScryblTypography.body(
                                10.5,
                                weight: FontWeight.w700,
                                color: ScryblColors.primary,
                              ),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            tooltip: 'Salin rumus',
                            visualDensity: VisualDensity.compact,
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: '${item.title}: ${item.formula}'));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Rumus "${item.title}" disalin.')),
                              );
                            },
                            icon: const Icon(Icons.copy_rounded, size: 18, color: ScryblColors.inkMuted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.title,
                        style: ScryblTypography.body(
                          14,
                          weight: FontWeight.w700,
                          color: ScryblColors.ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8FC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Text(
                          item.formula,
                          style: ScryblTypography.display(15, color: ScryblColors.primary),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.note,
                        style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
