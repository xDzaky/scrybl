import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/extras_repository.dart';
import '../../core/i18n/scrybl_strings.dart';

enum _FormulaKind { math, code, steps }

class _FormulaEntry {
  const _FormulaEntry({
    required this.id,
    required this.category,
    required this.title,
    required this.formula,
    required this.note,
    this.kind = _FormulaKind.math,
    this.latex,
    this.lang,
    this.steps = const [],
    this.legend = const [],
  });

  final String id;
  final String category;
  final String title;
  final String formula;
  final String note;
  final _FormulaKind kind;
  final String? latex;
  final String? lang;
  final List<String> steps;
  final List<(String symbol, String desc)> legend;
}

class FormulaBankScreen extends StatefulWidget {
  const FormulaBankScreen({super.key});

  @override
  State<FormulaBankScreen> createState() => _FormulaBankScreenState();
}

class _FormulaBankScreenState extends State<FormulaBankScreen> {
  final _searchCtrl = TextEditingController();
  String _selectedCategory = 'Semua';
  String _query = '';
  bool _favOnly = false;
  String? _expandedId = 'ekonomi-ed';
  final Set<String> _favorites = {'ekonomi-ed', 'mtk-abc'};
  List<_FormulaEntry> _allFormulas = List.of(_formulas);

  static const _categories = ['Semua', 'Matematika', 'Fisika', 'Kimia', 'Ekonomi', 'RPL'];

  static const _categoryStyles = <String, (Color bg, Color fg, Color border)>{
    'Matematika': (Color(0xFFEFF6FF), Color(0xFF1D4ED8), Color(0xFFBFDBFE)),
    'Fisika': (Color(0xFFF0FDFA), Color(0xFF0F766E), Color(0xFF99F6E4)),
    'Kimia': (Color(0xFFECFDF5), Color(0xFF047857), Color(0xFFA7F3D0)),
    'Ekonomi': (Color(0xFFFFFBEB), Color(0xFFB45309), Color(0xFFFDE68A)),
    'RPL': (Color(0xFFF5F3FF), Color(0xFF6D28D9), Color(0xFFDDD6FE)),
  };

  static const _formulas = [
    _FormulaEntry(
      id: 'ekonomi-ed',
      category: 'Ekonomi',
      title: 'Elastisitas Harga Permintaan',
      formula: 'Ed = (%ΔQd) / (%ΔP) = |(ΔQd/ΔP) × (P0/Q0)|',
      latex: r'E_d = \frac{\%\Delta Q_d}{\%\Delta P} = \left|\frac{\Delta Q_d}{\Delta P} \cdot \frac{P_0}{Q_0}\right|',
      note: 'Nilai mutlak |Ed| > 1 elastis, |Ed| < 1 inelastis, |Ed| = 1 uniter.',
      legend: [
        ('Qd', 'Jumlah barang diminta'),
        ('P0, Q0', 'Harga & jumlah awal'),
        ('Δ', 'Selisih perubahan'),
      ],
    ),
    _FormulaEntry(
      id: 'ekonomi-laba',
      category: 'Ekonomi',
      title: 'Laba / Keuntungan',
      formula: 'π = TR - TC = (P × Q) - (FC + VC)',
      latex: r'\pi = TR - TC = (P \cdot Q) - (FC + VC)',
      note: 'Titik impas (BEP) terjadi saat laba sama dengan nol (TR = TC).',
      legend: [
        ('TR', 'Total Revenue (pendapatan)'),
        ('TC', 'Total Cost (biaya total)'),
        ('FC, VC', 'Biaya tetap & variabel'),
      ],
    ),
    _FormulaEntry(
      id: 'ekonomi-eq',
      category: 'Ekonomi',
      title: 'Keseimbangan Pasar (Equilibrium)',
      formula: 'Qd = Qs dan Pd = Ps',
      latex: r'Q_d = Q_s \quad \text{dan} \quad P_d = P_s',
      note: 'Terjadi saat jumlah barang yang diminta sama dengan yang ditawarkan pada harga tertentu.',
      legend: [
        ('Qd, Qs', 'Kuantitas diminta & ditawarkan'),
        ('Pd, Ps', 'Harga permintaan & penawaran'),
      ],
    ),
    _FormulaEntry(
      id: 'kimia-molar',
      category: 'Kimia',
      title: 'Molaritas Larutan',
      formula: 'M = n / V = (m / Mr) × (1000 / V_mL)',
      latex: r'M = \frac{n}{V} = \frac{m}{M_r} \cdot \frac{1000}{V_{\text{mL}}}',
      note: 'Jumlah mol zat terlarut dalam setiap satu liter larutan.',
      legend: [
        ('M', 'Molaritas (mol/L)'),
        ('n', 'Jumlah mol zat terlarut'),
        ('Mr', 'Massa molekul relatif'),
      ],
    ),
    _FormulaEntry(
      id: 'mtk-abc',
      category: 'Matematika',
      title: 'Rumus Kuadrat (ABC)',
      formula: 'x1,2 = (-b ± √(b² - 4ac)) / (2a)',
      latex: r'x_{1,2} = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}',
      note: 'Dipakai untuk mencari akar persamaan kuadrat ax² + bx + c = 0 (a ≠ 0).',
      legend: [
        ('a, b', 'Koefisien x² dan x'),
        ('c', 'Konstanta'),
        ('b²-4ac', 'Diskriminan (D)'),
      ],
    ),
    _FormulaEntry(
      id: 'mtk-diskriminan',
      category: 'Matematika',
      title: 'Diskriminan Persamaan Kuadrat',
      formula: 'D = b² − 4ac',
      latex: r'D = b^2 - 4ac',
      note: 'D > 0: 2 akar beda • D = 0: akar kembar • D < 0: tidak real.',
      legend: [
        ('D', 'Nilai diskriminan'),
        ('a, b, c', 'Koefisien persamaan kuadrat'),
      ],
    ),
    _FormulaEntry(
      id: 'fisika-newton',
      category: 'Fisika',
      title: 'Hukum Newton II',
      formula: 'ΣF = m × a',
      latex: r'\sum F = m \cdot a',
      note: 'Percepatan benda berbanding lurus dengan resultan gaya dan berbanding terbalik dengan massa.',
      legend: [
        ('ΣF', 'Resultan gaya (N)'),
        ('m', 'Massa benda (kg)'),
        ('a', 'Percepatan (m/s²)'),
      ],
    ),
    _FormulaEntry(
      id: 'fisika-ek',
      category: 'Fisika',
      title: 'Energi Kinetik',
      formula: 'Ek = 1/2 × m × v²',
      latex: r'E_k = \frac{1}{2} m v^2',
      note: 'Energi yang dimiliki suatu benda bermassa karena kecepatannya.',
      legend: [
        ('Ek', 'Energi kinetik (Joule)'),
        ('m', 'Massa benda (kg)'),
        ('v', 'Kecepatan (m/s)'),
      ],
    ),
    _FormulaEntry(
      id: 'rpl-sql',
      category: 'RPL',
      title: 'Query SQL Dasar',
      kind: _FormulaKind.code,
      lang: 'SQL',
      formula: "SELECT col1, col2 FROM nama_tabel WHERE kondisi = 'aktif' ORDER BY id DESC LIMIT 10;",
      note: 'Gunakan WHERE untuk menyaring baris dan LIMIT agar hasil tetap ringan.',
    ),
    _FormulaEntry(
      id: 'rpl-git',
      category: 'RPL',
      title: 'Alur Git Aman',
      kind: _FormulaKind.steps,
      steps: ['git pull', 'git add .', 'git commit -m "..."', 'git push'],
      formula: 'git pull && git add . && git commit -m "update" && git push',
      note: 'Selalu pull perubahan tim terlebih dahulu sebelum push untuk meminimalkan konflik.',
    ),
    _FormulaEntry(
      id: 'kimia-gas',
      category: 'Kimia',
      title: 'Persamaan Gas Ideal',
      formula: 'P × V = n × R × T',
      latex: r'P \cdot V = n \cdot R \cdot T',
      note: 'Menghubungkan tekanan, volume, jumlah mol, dan suhu mutlak gas ideal.',
      legend: [
        ('P', 'Tekanan (atm)'),
        ('V', 'Volume (L)'),
        ('R', '0,082 L·atm/(mol·K)'),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadRemoteFormulas();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadRemoteFormulas() async {
    try {
      final remote = await ExtrasRepository.instance.getFormulas();
      if (!mounted || remote.isEmpty) return;
      final existingTitles = _formulas.map((e) => e.title.toLowerCase()).toSet();
      final extras = <_FormulaEntry>[];
      for (var i = 0; i < remote.length; i++) {
        final f = remote[i];
        if (existingTitles.contains(f.title.toLowerCase())) continue;
        extras.add(
          _FormulaEntry(
            id: 'remote-$i-${f.title.hashCode}',
            category: f.category,
            title: f.title,
            formula: f.formula,
            note: f.note,
            kind: f.formula.toUpperCase().contains('SELECT ')
                ? _FormulaKind.code
                : f.formula.contains('→')
                    ? _FormulaKind.steps
                    : _FormulaKind.math,
            lang: 'SQL',
            steps: f.formula.contains('→')
                ? f.formula.split('→').map((s) => s.trim()).toList()
                : const [],
          ),
        );
      }
      if (extras.isNotEmpty) {
        setState(() => _allFormulas = [..._formulas, ...extras]);
      }
    } catch (_) {
      // Tetap gunakan daftar rumus lokal bila offline.
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _allFormulas.where((f) {
      final matchCat = _selectedCategory == 'Semua' || f.category == _selectedCategory;
      final matchFav = !_favOnly || _favorites.contains(f.id);
      final q = _query.trim().toLowerCase();
      final matchQuery = q.isEmpty ||
          f.title.toLowerCase().contains(q) ||
          f.category.toLowerCase().contains(q) ||
          f.formula.toLowerCase().contains(q) ||
          f.note.toLowerCase().contains(q);
      return matchCat && matchFav && matchQuery;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Column(
        children: [
          // Dark blue hero header with search & bookmark toggle
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF1D4ED8)],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _HeaderIconButton(
                          icon: Icons.chevron_left_rounded,
                          onTap: () => Navigator.pop(context),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                ScryblStrings.t('Bank Rumus & Referensi'),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: ScryblTypography.display(16, color: Colors.white),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                '${filtered.length} rumus & sintaks ${_favOnly ? 'tersimpan' : 'siap pakai'}',
                                style: ScryblTypography.body(
                                  11,
                                  color: const Color(0xFFDBEAFE),
                                ),
                              ),
                            ],
                          ),
                        ),
                        _HeaderIconButton(
                          icon: _favOnly ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                          active: _favOnly,
                          onTap: () => setState(() => _favOnly = !_favOnly),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.16),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchCtrl,
                        onChanged: (v) => setState(() => _query = v),
                        style: ScryblTypography.body(13, weight: FontWeight.w500),
                        decoration: InputDecoration(
                          hintText: 'Cari rumus, mis. Newton, SQL, Elastisitas...',
                          hintStyle: ScryblTypography.body(12.5, color: const Color(0xFF94A3B8)),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            size: 20,
                            color: Color(0xFF94A3B8),
                          ),
                          suffixIcon: _query.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close_rounded, size: 18),
                                  color: const Color(0xFF94A3B8),
                                  onPressed: () {
                                    _searchCtrl.clear();
                                    setState(() => _query = '');
                                  },
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Category filter chips
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: SizedBox(
              height: 36,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final cat = _categories[i];
                  final active = cat == _selectedCategory;
                  return InkWell(
                    borderRadius: BorderRadius.circular(999),
                    onTap: () => setState(() => _selectedCategory = cat),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: active ? const Color(0xFF1D4ED8) : Colors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: active ? const Color(0xFF1D4ED8) : const Color(0xFFE2E8F0),
                        ),
                        boxShadow: active
                            ? [
                                BoxShadow(
                                  color: const Color(0xFF1D4ED8).withValues(alpha: 0.30),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (active) ...[
                            const Icon(Icons.check_rounded, size: 14, color: Colors.white),
                            const SizedBox(width: 5),
                          ],
                          Text(
                            cat,
                            style: ScryblTypography.body(
                              12,
                              weight: FontWeight.w700,
                              color: active ? Colors.white : const Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.functions_rounded,
                            size: 46,
                            color: Color(0xFFCBD5E1),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _favOnly
                                ? 'Belum ada rumus tersimpan di filter ini.'
                                : 'Rumus tidak ditemukan.',
                            style: ScryblTypography.body(
                              13.5,
                              weight: FontWeight.w600,
                              color: ScryblColors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final item = filtered[i];
                      final isFav = _favorites.contains(item.id);
                      final isExpanded = _expandedId == item.id;
                      final style = _categoryStyles[item.category] ??
                          (const Color(0xFFEFF6FF), const Color(0xFF1D4ED8), const Color(0xFFBFDBFE));

                      return Container(
                        padding: const EdgeInsets.all(14),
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: style.$1,
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(color: style.$3),
                                  ),
                                  child: Text(
                                    item.category,
                                    style: ScryblTypography.body(
                                      10.5,
                                      weight: FontWeight.w800,
                                      color: style.$2,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF1F5F9),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    item.kind == _FormulaKind.code
                                        ? (item.lang ?? 'CODE')
                                        : item.kind == _FormulaKind.steps
                                            ? 'ALUR'
                                            : 'LaTeX',
                                    style: ScryblTypography.body(
                                      9.5,
                                      weight: FontWeight.w700,
                                      color: const Color(0xFF64748B),
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                InkWell(
                                  borderRadius: BorderRadius.circular(8),
                                  onTap: () {
                                    setState(() {
                                      if (isFav) {
                                        _favorites.remove(item.id);
                                      } else {
                                        _favorites.add(item.id);
                                      }
                                    });
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(6),
                                    child: Icon(
                                      isFav
                                          ? Icons.bookmark_rounded
                                          : Icons.bookmark_border_rounded,
                                      size: 19,
                                      color: isFav
                                          ? const Color(0xFFF59E0B)
                                          : const Color(0xFF94A3B8),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  borderRadius: BorderRadius.circular(8),
                                  onTap: () {
                                    Clipboard.setData(
                                      ClipboardData(text: '${item.title}: ${item.formula}'),
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Rumus "${item.title}" disalin.')),
                                    );
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.all(6),
                                    child: Icon(
                                      Icons.copy_rounded,
                                      size: 18,
                                      color: Color(0xFF94A3B8),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.title,
                              style: ScryblTypography.display(14.5, color: ScryblColors.ink),
                            ),
                            const SizedBox(height: 10),
                            _FormulaBodyBox(item: item),
                            const SizedBox(height: 10),
                            Text(
                              item.note,
                              style: ScryblTypography.body(
                                12,
                                color: ScryblColors.inkMuted,
                                height: 1.4,
                              ),
                            ),
                            if (item.legend.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: () {
                                  setState(() {
                                    _expandedId = isExpanded ? null : item.id;
                                  });
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Keterangan Variabel (${item.legend.length})',
                                        style: ScryblTypography.body(
                                          11.5,
                                          weight: FontWeight.w700,
                                          color: const Color(0xFF475569),
                                        ),
                                      ),
                                      const Spacer(),
                                      Icon(
                                        isExpanded
                                            ? Icons.keyboard_arrow_up_rounded
                                            : Icons.keyboard_arrow_down_rounded,
                                        size: 18,
                                        color: const Color(0xFF64748B),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              AnimatedCrossFade(
                                duration: const Duration(milliseconds: 200),
                                crossFadeState: isExpanded
                                    ? CrossFadeState.showFirst
                                    : CrossFadeState.showSecond,
                                firstChild: Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Column(
                                    children: item.legend.map((entry) {
                                      return Container(
                                        margin: const EdgeInsets.only(bottom: 5),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 7,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF8FAFC),
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(color: const Color(0xFFE2E8F0)),
                                        ),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: 66,
                                              child: Text(
                                                entry.$1,
                                                style: ScryblTypography.body(
                                                  11.5,
                                                  weight: FontWeight.w800,
                                                  color: style.$2,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                entry.$2,
                                                style: ScryblTypography.body(
                                                  11.5,
                                                  color: ScryblColors.inkSecondary,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                                secondChild: const SizedBox.shrink(),
                              ),
                            ],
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

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: active ? const Color(0xFFF59E0B) : Colors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active ? const Color(0xFFFCD34D) : Colors.white.withValues(alpha: 0.22),
          ),
        ),
        child: Icon(icon, size: 20, color: Colors.white),
      ),
    );
  }
}

class _FormulaBodyBox extends StatelessWidget {
  const _FormulaBodyBox({required this.item});

  final _FormulaEntry item;

  @override
  Widget build(BuildContext context) {
    if (item.kind == _FormulaKind.code) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF1E293B)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  item.lang ?? 'SQL',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: Color(0xFF94A3B8),
                  ),
                ),
                const Spacer(),
                const _Dot(Color(0xFFF87171)),
                const SizedBox(width: 4),
                const _Dot(Color(0xFFFBBF24)),
                const SizedBox(width: 4),
                const _Dot(Color(0xFF34D399)),
              ],
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text.rich(
                TextSpan(
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    height: 1.55,
                    color: Color(0xFFE2E8F0),
                  ),
                  children: item.formula.contains('SELECT col1')
                      ? const [
                          TextSpan(text: 'SELECT ', style: TextStyle(color: Color(0xFF7DD3FC))),
                          TextSpan(text: 'col1, col2\n'),
                          TextSpan(text: 'FROM ', style: TextStyle(color: Color(0xFF7DD3FC))),
                          TextSpan(text: 'nama_tabel\n'),
                          TextSpan(text: 'WHERE ', style: TextStyle(color: Color(0xFF7DD3FC))),
                          TextSpan(text: 'kondisi = '),
                          TextSpan(text: "'aktif'", style: TextStyle(color: Color(0xFFFCD34D))),
                          TextSpan(text: '\n'),
                          TextSpan(text: 'ORDER BY ', style: TextStyle(color: Color(0xFF7DD3FC))),
                          TextSpan(text: 'id '),
                          TextSpan(text: 'DESC ', style: TextStyle(color: Color(0xFFD8B4FE))),
                          TextSpan(text: 'LIMIT ', style: TextStyle(color: Color(0xFF7DD3FC))),
                          TextSpan(text: '10', style: TextStyle(color: Color(0xFF6EE7B7))),
                          TextSpan(text: ';'),
                        ]
                      : [TextSpan(text: item.formula)],
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (item.kind == _FormulaKind.steps && item.steps.isNotEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (var i = 0; i < item.steps.length; i++) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFDDD6FE)),
                ),
                child: Text(
                  item.steps[i],
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF6D28D9),
                  ),
                ),
              ),
              if (i < item.steps.length - 1)
                const Text(
                  '→',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF94A3B8),
                  ),
                ),
            ],
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 62),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      alignment: Alignment.center,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: item.latex != null
            ? Math.tex(
                item.latex!,
                textStyle: const TextStyle(
                  fontSize: 17,
                  color: Color(0xFF0F172A),
                ),
                onErrorFallback: (_) => Text(
                  item.formula,
                  style: ScryblTypography.display(15, color: ScryblColors.primary),
                ),
              )
            : Text(
                item.formula,
                style: ScryblTypography.display(15, color: ScryblColors.primary),
              ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot(this.color);
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
