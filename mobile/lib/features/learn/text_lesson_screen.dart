import 'package:flutter/material.dart';
import '../../app/app.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/data/learning_repository.dart';
import '../../core/i18n/scrybl_strings.dart';
import '../../core/models/aru_pose.dart';
import '../../core/services/scrybl_native_service.dart';
import '../../core/state/scrybl_app_state.dart';
import '../../core/widgets/aru_speech_card.dart';
import '../../core/widgets/scrybl_lesson_renderer.dart';
import '../../core/widgets/scrybl_ui.dart';

class _SubjectLessonData {
  const _SubjectLessonData({
    required this.paragraph1,
    required this.formulaBox,
    required this.tapSnippet,
    required this.tapExplainReply,
    required this.tldr,
    required this.hintBubble,
    required this.hintText,
    required this.feynmanHint,
    required this.keywords,
  });

  final String paragraph1;
  final String formulaBox;
  final String tapSnippet;
  final String tapExplainReply;
  final List<String> tldr;
  final String hintBubble;
  final String hintText;
  final String feynmanHint;
  final List<(List<String> matches, String tip)> keywords;
}

const Map<String, _SubjectLessonData> _lessonBank = {
  'Matematika': _SubjectLessonData(
    paragraph1: 'Bentuk umum persamaan kuadrat dalam variabel x ditulis sebagai:',
    formulaBox: 'ax² + bx + c = 0   (a ≠ 0)',
    tapSnippet: 'D = b² − 4ac bernilai nol',
    tapExplainReply:
        'Kalau diskriminan D = 0, kedua akar persamaan kuadrat menjadi sama (akar kembar) sehingga grafiknya menyinggung sumbu-X tepat di satu titik.',
    tldr: [
      '1. Bentuk umum selalu ax² + bx + c = 0 dengan syarat a ≠ 0.',
      '2. Nilai diskriminan dihitung dengan rumus D = b² − 4ac.',
      '3. D > 0 menghasilkan dua akar real berbeda; D = 0 akar kembar.',
      '4. D < 0 berarti persamaan tidak memiliki akar real.',
      '5. Gunakan tanda kurung saat mengkuadratkan bilangan negatif.',
    ],
    hintBubble: 'Awas tanda minus!',
    hintText: 'Saat menghitung b² − 4ac, selalu kurung bilangan negatif agar tidak salah tanda.',
    feynmanHint: 'Contoh: Diskriminan D = b² − 4ac menentukan jumlah akar real dengan syarat a ≠ 0…',
    keywords: [
      (['diskriminan', 'd =', 'b²', 'b^2'], 'sebutkan peran diskriminan (D = b² − 4ac)'),
      (['akar', 'solusi', 'nilai x'], 'jelaskan jumlah akar real'),
      (['a ≠ 0', 'a != 0', 'bukan nol', 'tidak boleh nol'], 'tambahkan syarat a ≠ 0'),
    ],
  ),
  'Sains (Fisika & Kimia)': _SubjectLessonData(
    paragraph1: 'Hukum Newton II menjelaskan hubungan antara resultan gaya, massa, dan percepatan benda:',
    formulaBox: 'ΣF = m × a   (Satuan: Newton)',
    tapSnippet: '1 Newton = 1 kg · m/s²',
    tapExplainReply:
        'Massa wajib diubah ke kilogram (kg) dulu sebelum dikalikan percepatan (m/s²), supaya hasilnya tidak meleset 1.000 kali lipat.',
    tldr: [
      '1. Rumus inti Hukum Newton II adalah ΣF = m × a.',
      '2. Resultan gaya (ΣF) berbanding lurus dengan percepatan (a).',
      '3. Massa (m) wajib dalam satuan SI kilogram (kg).',
      '4. Arah percepatan selalu searah dengan resultan gaya total.',
      '5. Jika ΣF = 0, benda diam atau bergerak lurus beraturan (GLB).',
    ],
    hintBubble: 'Cek satuan SI!',
    hintText: 'Selalu konversi gram ke kilogram (÷ 1000) dan cm ke meter sebelum menghitung gaya.',
    feynmanHint: 'Contoh: Resultan gaya ΣF sama dengan massa (kg) kali percepatan (m/s²)…',
    keywords: [
      (['gaya', 'newton', 'f ='], 'sebutkan resultan gaya (ΣF)'),
      (['massa', 'kg', 'kilogram'], 'jelaskan peran massa dalam kg'),
      (['percepatan', 'm/s', 'searah'], 'sebutkan percepatan benda (a)'),
    ],
  ),
  'Bahasa Indonesia': _SubjectLessonData(
    paragraph1: 'Setiap paragraf efektif memiliki satu ide pokok yang dikembangkan oleh beberapa kalimat penjelas:',
    formulaBox: 'Ide Pokok = Kalimat Utama (Deduktif / Induktif)',
    tapSnippet: 'Fakta vs Opini dalam teks',
    tapExplainReply:
        'Fakta didukung data terukur yang bisa dibuktikan, sedangkan opini memuat penilaian pribadi seperti "menurut saya" atau "sangat baik".',
    tldr: [
      '1. Paragraf deduktif meletakkan ide pokok di awal paragraf.',
      '2. Paragraf induktif meletakkan kesimpulan di akhir paragraf.',
      '3. Kalimat penjelas harus mendukung ide pokok (koherensi).',
      '4. Bedakan fakta (terbukti/data) dari opini (pendapat subjektif).',
      '5. Gunakan kata baku sesuai KBBI dan ejaan EYD V.',
    ],
    hintBubble: 'Cari kata kunci!',
    hintText: 'Perhatikan kalimat pertama dan terakhir paragraf untuk menemukan gagasan utama lebih cepat.',
    feynmanHint: 'Contoh: Ide pokok adalah inti paragraf yang bisa dibedakan antara fakta dan opini…',
    keywords: [
      (['ide pokok', 'gagasan', 'utama'], 'sebutkan peran ide pokok'),
      (['deduktif', 'induktif', 'awal', 'akhir'], 'sebutkan letak kalimat utama (deduktif/induktif)'),
      (['fakta', 'opini', 'penjelas'], 'bedakan fakta, opini, atau kalimat penjelas'),
    ],
  ),
  'Bahasa Inggris': _SubjectLessonData(
    paragraph1: 'Pola Simple Present Tense digunakan untuk menyatakan kebiasaan atau fakta umum:',
    formulaBox: 'S + V1 (s/es) + O   •   He plays / They play',
    tapSnippet: 'Tambahkan -s/-es untuk He/She/It',
    tapExplainReply:
        'Khusus subjek orang ketiga tunggal (He, She, It), kata kerja pada kalimat positif wajib mendapat akhiran -s atau -es.',
    tldr: [
      '1. Simple Present dipakai untuk rutinitas dan fakta ilmiah.',
      '2. Subjek He/She/It menambah -s/-es pada verb positif.',
      '3. Kalimat negatif memakai do not (don’t) atau does not (doesn’t).',
      '4. Setelah doesn’t, kata kerja kembali ke bentuk dasar (V1).',
      '5. Penanda waktu umum: always, usually, every day, often.',
    ],
    hintBubble: 'Hati-hati doesn’t!',
    hintText: 'Jika sudah memakai "does/doesn’t", jangan tambahkan akhiran -s lagi pada kata kerjanya.',
    feynmanHint: 'Contoh: Simple present memakai V1, dan He/She/It tambah -s kecuali setelah does/doesn’t…',
    keywords: [
      (['present', 'v1', 'kebiasaan', 'fakta'], 'sebutkan fungsi Simple Present (V1)'),
      (['he', 'she', 'it', '-s', 's/es'], 'jelaskan aturan subjek He/She/It'),
      (['do', 'does', 'doesn'], 'sebutkan penggunaan do/does pada negatif/tanya'),
    ],
  ),
  'Bahasa Jepang': _SubjectLessonData(
    paragraph1: 'Struktur dasar kalimat bahasa Jepang menempatkan predikat di paling akhir (S-O-P):',
    formulaBox: '私は 学生 です  (Watashi wa gakusei desu)',
    tapSnippet: 'Partikel は dibaca "wa" sebagai topik',
    tapExplainReply:
        'Saat huruf Hiragana は berfungsi sebagai partikel penanda topik kalimat, cara bacanya berubah dari "ha" menjadi "wa".',
    tldr: [
      '1. Hiragana dipakai untuk kata asli Jepang dan partikel tata bahasa.',
      '2. Katakana dipakai untuk kata serapan asing (mis. コーヒー = kōhī).',
      '3. Partikel は (wa) menandai topik utama kalimat.',
      '4. Partikel を (o) menandai objek langsung kata kerja.',
      '5. Akhiran です (desu) membuat kalimat menjadi bentuk sopan.',
    ],
    hintBubble: 'Urutan S-O-P!',
    hintText: 'Berbeda dari Bahasa Indonesia (S-P-O), kata kerja bahasa Jepang selalu diletakkan di akhir kalimat.',
    feynmanHint: 'Contoh: Partikel は dibaca wa untuk topik dan kalimat sopan diakhiri desu…',
    keywords: [
      (['hiragana', 'katakana', 'sopan'], 'sebutkan fungsi Hiragana/Katakana atau desu'),
      (['partikel', 'は', 'wa', 'を'], 'jelaskan peran partikel は (wa) atau を (o)'),
      (['akhir', 'sop', 's-o-p', 'desu'], 'sebutkan urutan S-O-P atau akhiran です'),
    ],
  ),
  'Bahasa Arab': _SubjectLessonData(
    paragraph1: 'Dalam ilmu Nahwu dasar, setiap kata bahasa Arab (kalimah) terbagi menjadi tiga jenis utama:',
    formulaBox: 'اِسْمٌ (Isim)  •  فِعْلٌ (Fi\'il)  •  حَرْفٌ (Harf)',
    tapSnippet: 'Isim = kata benda, Fi\'il = kata kerja',
    tapExplainReply:
        'Isim (اِسْمٌ) tidak terikat waktu dan bisa menerima tanwin atau ال. Fi\'il (فِعْلٌ) terikat waktu (lampau/sekarang/perintah).',
    tldr: [
      '1. Isim adalah kata benda, nama orang, tempat, atau sifat.',
      '2. Fi\'il adalah kata kerja yang terbagi: Madhi, Mudhari\', dan Amr.',
      '3. Harf adalah kata tugas/penghubung seperti فِي (di) dan إِلَى (ke).',
      '4. Tanda umum Isim: bisa memakai awalan ال atau berharakat tanwin.',
      '5. Kalimat yang diawali Isim disebut Jumlah Ismiyyah.',
    ],
    hintBubble: 'Perhatikan tanda ال!',
    hintText: 'Jika sebuah kata diawali ال (Alif Lam) atau diakhiri tanwin (ً ٍ ٌ), hampir pasti kata itu adalah Isim.',
    feynmanHint: 'Contoh: Kata bahasa Arab dibagi tiga yaitu Isim (benda), Fi\'il (kerja), dan Harf…',
    keywords: [
      (['isim', 'benda', 'ال', 'tanwin'], 'sebutkan ciri Isim (kata benda)'),
      (['fi\'il', 'fiil', 'kerja', 'madhi', 'mudhari'], 'jelaskan Fi\'il (kata kerja)'),
      (['harf', 'huruf', 'nahwu', 'penghubung'], 'sebutkan peran Harf (kata tugas)'),
    ],
  ),
  'Bahasa Mandarin': _SubjectLessonData(
    paragraph1: 'Bahasa Mandarin menggunakan Pinyin sebagai ejaan Latin serta empat nada dasar yang menentukan arti kata:',
    formulaBox: 'mā (妈 ibu) • má (麻 rami) • mǎ (马 kuda) • mà (骂 marah)',
    tapSnippet: 'Satu suku kata beda nada = beda arti',
    tapExplainReply:
        'Nada 1 datar tinggi (ā), Nada 2 naik (á), Nada 3 turun lalu naik (ǎ), dan Nada 4 turun tegas (à). Jangan abaikan nadanya!',
    tldr: [
      '1. Nada 1 (ā): suara datar dan tinggi, stabil dari awal sampai akhir.',
      '2. Nada 2 (á): suara naik seperti sedang bertanya "ha?".',
      '3. Nada 3 (ǎ): suara turun rendah lalu sedikit naik.',
      '4. Nada 4 (à): suara turun cepat dan tegas.',
      '5. Sapaan paling dasar: 你好 (nǐ hǎo) — halo!',
    ],
    hintBubble: 'Ucapkan lantang!',
    hintText: 'Latih empat nada dengan menggerakkan kepala atau tangan mengikuti garis nadanya agar otot suara terbiasa.',
    feynmanHint: 'Contoh: Mandarin punya 4 nada pinyin yang membedakan arti meski hurufnya sama…',
    keywords: [
      (['nada', '4', 'empat', 'tone'], 'sebutkan 4 nada dasar Mandarin'),
      (['pinyin', 'arti', 'makna'], 'jelaskan pengaruh nada terhadap arti kata'),
      (['hanzi', '你好', 'ni hao', 'nǐ hǎo'], 'berikan contoh karakter Hanzi/sapaan'),
    ],
  ),
  'Rekayasa Perangkat Lunak (RPL)': _SubjectLessonData(
    paragraph1: 'Dalam pengembangan tim modern, Git mencatat riwayat perubahan kode dan SQL mengelola data terstruktur:',
    formulaBox: 'git commit -m "feat: ..."   •   SELECT * FROM users WHERE id = 1;',
    tapSnippet: 'Branching & OOP menjaga kode rapi',
    tapExplainReply:
        'Dengan membuat branch terpisah untuk tiap fitur, kamu bebas bereksperimen tanpa merusak kode utama (branch main).',
    tldr: [
      '1. Git dipakai untuk version control, branch, commit, dan pull request.',
      '2. Query SQL dasar (CRUD): SELECT, INSERT, UPDATE, DELETE.',
      '3. Empat pilar OOP: Encapsulation, Inheritance, Polymorphism, Abstraction.',
      '4. UI/UX fokus pada kejelasan alur pengguna, kontras, dan konsistensi.',
      '5. REST API menghubungkan frontend Flutter dengan server backend.',
    ],
    hintBubble: 'Commit kecil & jelas!',
    hintText: 'Biasakan menulis pesan commit yang spesifik (mis. feat: tambah login) agar mudah dilacak saat debugging.',
    feynmanHint: 'Contoh: Git menyimpan riwayat kode, SQL query data, dan OOP membungkus class…',
    keywords: [
      (['git', 'branch', 'commit', 'repo'], 'sebutkan fungsi Git/version control'),
      (['sql', 'database', 'select', 'crud', 'tabel'], 'jelaskan peran database SQL'),
      (['oop', 'class', 'object', 'ui', 'ux'], 'sebutkan konsep OOP atau UI/UX'),
    ],
  ),
  'Informatika': _SubjectLessonData(
    paragraph1: 'Berpikir komputasional membantu memecahkan masalah kompleks menjadi langkah algoritma yang terukur:',
    formulaBox: 'Dekomposisi → Pengenalan Pola → Abstraksi → Algoritma',
    tapSnippet: 'Struktur data Queue (FIFO) vs Stack (LIFO)',
    tapExplainReply:
        'Stack seperti tumpukan piring (terakhir masuk, pertama keluar / LIFO), sedangkan Queue seperti antrean kasir (pertama masuk, pertama keluar / FIFO).',
    tldr: [
      '1. Dekomposisi memecah masalah besar menjadi bagian kecil.',
      '2. Abstraksi menyaring detail penting dan membuang yang tidak relevan.',
      '3. Flowchart memvisualisasikan alur logika dengan simbol standar.',
      '4. Array menyimpan data berurutan dengan indeks mulai dari 0.',
      '5. Selalu jaga keamanan digital dengan sandi kuat dan 2FA.',
    ],
    hintBubble: 'Indeks mulai 0!',
    hintText: 'Pada hampir semua bahasa pemrograman, elemen pertama sebuah array berada di indeks ke-0, bukan 1.',
    feynmanHint: 'Contoh: Berpikir komputasional memakai dekomposisi, pola, abstraksi, dan algoritma…',
    keywords: [
      (['dekomposisi', 'pecah', 'masalah'], 'sebutkan tahap dekomposisi'),
      (['algoritma', 'flowchart', 'pola', 'abstraksi'], 'jelaskan algoritma atau abstraksi'),
      (['stack', 'queue', 'array', 'data'], 'berikan contoh struktur data dasar'),
    ],
  ),
  'Ekonomi & Statistika': _SubjectLessonData(
    paragraph1: 'Hukum permintaan dan penawaran menentukan harga keseimbangan di pasar secara alami:',
    formulaBox: 'Qd = Qs  (Titik Keseimbangan Pasar)',
    tapSnippet: 'Harga naik → Permintaan turun',
    tapExplainReply:
        'Dengan asumsi ceteris paribus (faktor lain tetap), naiknya harga barang membuat konsumen cenderung mengurangi jumlah pembelian.',
    tldr: [
      '1. Harga naik menurunkan permintaan (hubungan negatif).',
      '2. Harga naik meningkatkan penawaran produsen (hubungan positif).',
      '3. Titik keseimbangan terjadi saat Qd sama dengan Qs.',
      '4. Mean adalah rata-rata, Median nilai tengah, Modus nilai tersering.',
      '5. Gunakan Median saat data memiliki nilai ekstrem (outlier).',
    ],
    hintBubble: 'Awas outlier!',
    hintText: 'Jika satu nilai sangat jauh dari data lainnya, rata-rata (mean) bisa menipu—cek mediannya juga.',
    feynmanHint: 'Contoh: Keseimbangan pasar saat Qd = Qs, dan mean berbeda dari median…',
    keywords: [
      (['permintaan', 'penawaran', 'harga', 'qd', 'qs'], 'sebutkan hukum permintaan/penawaran'),
      (['keseimbangan', 'pasar', 'ekonomi'], 'jelaskan titik keseimbangan pasar'),
      (['mean', 'median', 'modus', 'rata'], 'bedakan mean, median, atau modus'),
    ],
  ),
  'Seni & Desain': _SubjectLessonData(
    paragraph1: 'Hierarki visual membantu mata pembaca langsung menangkap informasi terpenting dalam satu detik:',
    formulaBox: '60% Dominan  •  30% Sekunder  •  10% Aksen',
    tapSnippet: 'Aturan warna 60-30-10',
    tapExplainReply:
        'Pakai 60% warna netral untuk latar belakang yang lega, 30% warna pendukung untuk kartu/panel, dan 10% warna aksen untuk tombol utama.',
    tldr: [
      '1. Aturan 60-30-10 menjaga harmoni warna agar tidak ramai.',
      '2. Kontras teks yang tinggi menjamin keterbacaan (aksesibilitas).',
      '3. Tipografi maksimal 2 keluarga huruf dalam satu desain.',
      '4. Whitespace (ruang kosong) membuat desain terasa premium.',
      '5. Gunakan grid konsisten untuk menyusun elemen yang rapi.',
    ],
    hintBubble: 'Jangan takut kosong!',
    hintText: 'Ruang kosong bukan area terbuang—itu membuat mata pembaca istirahat dan fokus pada pesan utama.',
    feynmanHint: 'Contoh: Desain rapi memakai aturan warna 60-30-10, kontras, dan ruang kosong…',
    keywords: [
      (['60', 'warna', 'aksen', 'harmoni'], 'sebutkan aturan warna 60-30-10'),
      (['kontras', 'tipografi', 'hierarki'], 'jelaskan hierarki atau kontras teks'),
      (['ruang', 'kosong', 'whitespace', 'grid'], 'sebutkan peran whitespace atau grid'),
    ],
  ),
  'Sejarah & Budaya': _SubjectLessonData(
    paragraph1: 'Analisis sejarah selalu menghubungkan tiga unsur utama agar peristiwa dipahami secara utuh:',
    formulaBox: 'Manusia (Pelaku)  •  Ruang (Tempat)  •  Waktu (Kronologi)',
    tapSnippet: 'Kronologis vs Sinkronik',
    tapExplainReply:
        'Pendekatan diakronik melihat peristiwa memanjang dalam waktu (sebab-akibat), sedangkan sinkronik melebar dalam ruang pada satu masa tertentu.',
    tldr: [
      '1. Tiga unsur sejarah: manusia, ruang, dan waktu.',
      '2. Diakronik menekankan urutan waktu dan sebab-akibat.',
      '3. Sinkronik menekankan analisis mendalam pada satu periode.',
      '4. Sumber primer berasal langsung dari saksi/pelaku sejarah.',
      '5. Warisan budaya membantu menjaga identitas bangsa.',
    ],
    hintBubble: 'Cek sebab-akibat!',
    hintText: 'Daripada menghafal tahun saja, hubungkan apa pemicu suatu peristiwa dan dampak jangka panjangnya.',
    feynmanHint: 'Contoh: Sejarah punya unsur manusia, ruang, waktu dengan cara pandang diakronik…',
    keywords: [
      (['manusia', 'ruang', 'waktu'], 'sebutkan 3 unsur sejarah (manusia, ruang, waktu)'),
      (['diakronik', 'sinkronik', 'kronologi'], 'bedakan diakronik dan sinkronik'),
      (['primer', 'budaya', 'sebab', 'dampak'], 'sebutkan sumber primer atau sebab-akibat'),
    ],
  ),
};

class TextLessonScreen extends StatefulWidget {
  const TextLessonScreen({super.key});

  @override
  State<TextLessonScreen> createState() => _TextLessonScreenState();
}

class _TextLessonScreenState extends State<TextLessonScreen> {
  final _feynmanController = TextEditingController();
  bool _showTldr = false;
  bool _isCheckingFeynman = false;
  bool _isSpeakingTts = false;
  bool _argsParsed = false;
  String? _lessonId;
  RemoteLessonDetail? _remoteLesson;
  int? _feynmanScore;
  String _feynmanFeedback = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_argsParsed) return;
    _argsParsed = true;
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map && args['lessonId'] is String) {
      final id = (args['lessonId'] as String).trim();
      if (id.isNotEmpty) {
        _lessonId = id;
        _loadRemoteLesson(id);
      }
    }
  }

  Future<void> _loadRemoteLesson(String lessonId) async {
    try {
      final detail = await LearningRepository.instance.fetchLesson(lessonId);
      if (!mounted) return;
      setState(() => _remoteLesson = detail);
    } catch (_) {
      // Tetap tampilkan konten lokal jika sedang offline.
    }
  }

  bool _isLanguageSubject(String subject) {
    return subject == 'Bahasa Indonesia' ||
        subject == 'Bahasa Inggris' ||
        subject == 'Bahasa Jepang' ||
        subject == 'Bahasa Arab' ||
        subject == 'Bahasa Mandarin';
  }

  String _ttsSampleForSubject(String subject, _SubjectLessonData data) {
    switch (subject) {
      case 'Bahasa Inggris':
        return 'He plays football every day. They play together after school.';
      case 'Bahasa Jepang':
        return 'わたしはがくせいです。こんにちは。';
      case 'Bahasa Arab':
        return 'اِسْمٌ، فِعْلٌ، حَرْفٌ. السَّلَامُ عَلَيْكُمْ.';
      case 'Bahasa Mandarin':
        return '你好。妈，麻，马，骂。';
      case 'Bahasa Indonesia':
        return '${data.paragraph1} ${data.formulaBox}';
      default:
        return data.formulaBox;
    }
  }

  Future<void> _toggleTts(String subject, _SubjectLessonData data) async {
    if (_isSpeakingTts) {
      await ScryblNativeService.stopTts();
      if (mounted) setState(() => _isSpeakingTts = false);
      return;
    }
    setState(() => _isSpeakingTts = true);
    final ok = await ScryblNativeService.speak(
      _ttsSampleForSubject(subject, data),
      locale: ScryblNativeService.localeForSubject(subject),
    );
    if (!mounted) return;
    if (!ok) {
      setState(() => _isSpeakingTts = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ScryblStrings.tr(
              'Audio pengucapan hanya aktif di perangkat Android.',
              'Pronunciation audio is available on Android devices.',
            ),
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    ScryblNativeService.stopTts();
    _feynmanController.dispose();
    super.dispose();
  }

  List<String> _buildDynamicTldr(String rawMd, List<String> fallback) {
    final points = <String>[];
    for (final line in rawMd.replaceAll('\r\n', '\n').split('\n')) {
      final t = line.trim();
      if (t.isEmpty || t.startsWith('#') || t.startsWith('![')) continue;
      final clean = stripMarkdownSyntax(t);
      if (clean.length >= 12 && !points.contains(clean)) {
        points.add('${points.length + 1}. $clean');
        if (points.length >= 5) break;
      }
    }
    return points.length >= 2 ? points : fallback;
  }

  _SubjectLessonData _getLessonData(String subject, String lessonTitle) {
    final base = _lessonBank[subject] ?? _lessonBank['Matematika']!;
    final remote = _remoteLesson;
    if (remote == null) return base;
    final cleanedBody = remote.bodyMarkdown
        .replaceAll(RegExp(r'!\[[^\]]*\]\([^)]+\)\s*'), '')
        .trim();
    final remoteFormulaClean = stripMarkdownSyntax(remote.formula);
    final remoteHighlightClean = stripMarkdownSyntax(remote.highlightText);
    final remoteAnalogyClean = stripMarkdownSyntax(remote.tapExplainAnalogy);
    final remoteHintClean = stripMarkdownSyntax(remote.daziHint);
    final isRichMarkdown = cleanedBody.contains('## ') || cleanedBody.contains('\n- ');

    return _SubjectLessonData(
      paragraph1: cleanedBody.isNotEmpty ? cleanedBody : base.paragraph1,
      // Jangan tampilkan rumus fallback Persamaan Kuadrat pada topik remote lain!
      formulaBox: remoteFormulaClean.isNotEmpty
          ? remoteFormulaClean
          : (isRichMarkdown ? '' : base.formulaBox),
      tapSnippet: remoteHighlightClean.isNotEmpty
          ? remoteHighlightClean
          : (isRichMarkdown ? 'Tanya Dazi tentang $lessonTitle' : base.tapSnippet),
      tapExplainReply: remoteAnalogyClean.isNotEmpty
          ? remoteAnalogyClean
          : base.tapExplainReply,
      tldr: isRichMarkdown ? _buildDynamicTldr(cleanedBody, base.tldr) : base.tldr,
      hintBubble: 'Tips Dazi',
      hintText: remoteHintClean.isNotEmpty ? remoteHintClean : base.hintText,
      feynmanHint:
          'Contoh: Jelaskan inti materi "$lessonTitle" dengan bahasamu sendiri…',
      keywords: base.keywords,
    );
  }

  Future<void> _evaluateFeynman(
    ScryblAppState state,
    _SubjectLessonData data,
  ) async {
    if (_isCheckingFeynman) return;
    final rawText = _feynmanController.text.trim();
    if (rawText.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tulis penjelasan minimal 10 karakter pakai bahasamu sendiri ya.'),
        ),
      );
      return;
    }

    if (state.isAuthenticated && _lessonId != null && _lessonId!.isNotEmpty) {
      setState(() => _isCheckingFeynman = true);
      try {
        final result = await LearningRepository.instance.submitFeynmanCheck(
          _lessonId!,
          rawText,
        );
        if (!mounted) return;
        setState(() {
          _isCheckingFeynman = false;
          _feynmanScore = result.score;
          _feynmanFeedback = '${result.feedback} (+25 XP)';
        });
        state.addXp(25);
        state.advanceQuest('q2');
        return;
      } catch (_) {
        if (mounted) setState(() => _isCheckingFeynman = false);
      }
    }

    final text = rawText.toLowerCase();
    int score = 55;
    final missing = <String>[];
    for (final (matches, tip) in data.keywords) {
      final hit = matches.any((m) => text.contains(m));
      if (hit) {
        score += 15;
      } else {
        missing.add(tip);
      }
    }

    final finalScore = score.clamp(50, 100);
    final feedback = missing.isEmpty
        ? 'Luar biasa! Penjelasanmu runtut, akurat, dan lengkap. (+25 XP)'
        : 'Pemahamanmu sudah bagus! Agar lebih sempurna, coba ${missing.join(' dan ')}. (+25 XP)';

    if (!mounted) return;
    setState(() {
      _feynmanScore = finalScore;
      _feynmanFeedback = feedback;
    });
    state.addXp(25);
    state.advanceQuest('q2');
  }

  void _openInlineComment(
    ScryblAppState state,
    String paraKey,
    String paraText,
    String daziAnswer,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ScryblColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _ParagraphNoteSheet(
        initialNote: state.paragraphNotes[paraKey] ?? '',
        paraText: paraText,
        daziAnswer: daziAnswer,
        accentColor: state.accentColor,
        onSave: (note) {
          state.saveParagraphNote(paraKey, note);
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Catatan paragraf disimpan.')),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    String lessonTitle = 'Persamaan Kuadrat';
    String subjectName = 'Matematika';
    int nodeIndex = 1;
    AruPose subjectPose = AruPose.math;
    if (args is Map) {
      if (args['title'] is String) lessonTitle = args['title'] as String;
      if (args['subject'] is String) subjectName = args['subject'] as String;
      if (args['nodeIndex'] is int) nodeIndex = args['nodeIndex'] as int;
      if (args['pose'] is AruPose) subjectPose = args['pose'] as AruPose;
    }
    final data = _getLessonData(subjectName, lessonTitle);

    return ListenableBuilder(
      listenable: ScryblAppState.instance,
      builder: (context, _) {
        final state = ScryblAppState.instance;
        final p1Key = '${subjectName}_${lessonTitle}_p1';
        final hasNote = state.paragraphNotes.containsKey(p1Key);
        final isAlreadyMastered = state.isNodeMastered(subjectName, nodeIndex);

        return Scaffold(
          appBar: AppBar(
            title: Text(lessonTitle),
            actions: [
              IconButton(
                tooltip: 'Lihat Mind Map Bab',
                onPressed: () => Navigator.pushNamed(context, ScryblRoutes.mindMap),
                icon: const Icon(Icons.account_tree_outlined),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  ScryblPill(
                    label: '$subjectName • Dazi Aktif',
                    background: state.accentColor.withValues(alpha: 0.12),
                    foreground: state.accentColor,
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, ScryblRoutes.mindMap),
                    child: const ScryblPill(
                      label: 'Buka Mind Map',
                      background: ScryblColors.hintBg,
                      foreground: ScryblColors.indigo,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(lessonTitle, style: ScryblTypography.display(22)),
              if (_remoteLesson != null &&
                  (_remoteLesson!.levelGroup.isNotEmpty ||
                      _remoteLesson!.chapterName.isNotEmpty)) ...[
                const SizedBox(height: 4),
                Text(
                  [
                    if (_remoteLesson!.levelGroup.isNotEmpty) _remoteLesson!.levelGroup,
                    if (_remoteLesson!.chapterName.isNotEmpty) _remoteLesson!.chapterName,
                  ].join(' • '),
                  style: ScryblTypography.body(12.5, weight: FontWeight.w600, color: ScryblColors.inkMuted),
                ),
              ],
              if (_remoteLesson != null && _remoteLesson!.imageUrl.trim().isNotEmpty) ...[
                const SizedBox(height: 12),
                ScryblZoomableImageCard(
                  imageUrl: _remoteLesson!.imageUrl.trim(),
                  title: lessonTitle,
                  accentColor: state.accentColor,
                ),
              ],
              const SizedBox(height: 12),
              ScryblCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AruSpeechCard(
                      pose: subjectPose,
                      avatarSize: 64,
                      showBubble: false,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: state.accentColor.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              subjectPose.defaultBubbleText,
                              style: ScryblTypography.body(
                                11,
                                weight: FontWeight.w700,
                                color: state.accentColor,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Baca ringkasan konsep $subjectName ini pelan-pelan. Ketuk paragraf mana pun untuk catatan pribadi atau tanya Dazi langsung.',
                            style: ScryblTypography.body(13, height: 1.45),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (_isLanguageSubject(subjectName)) ...[
                const SizedBox(height: 10),
                ScryblCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: state.accentColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          _isSpeakingTts
                              ? Icons.stop_circle_rounded
                              : Icons.volume_up_rounded,
                          color: state.accentColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ScryblStrings.tr(
                                'Audio Pengucapan ($subjectName)',
                                'Pronunciation Audio ($subjectName)',
                              ),
                              style: ScryblTypography.body(13, weight: FontWeight.w700),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              ScryblStrings.tr(
                                'Dengarkan pelafalan asli materi ini via TTS Android.',
                                'Listen to native pronunciation via Android TTS.',
                              ),
                              style: ScryblTypography.body(
                                11.5,
                                color: ScryblColors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: () => _toggleTts(subjectName, data),
                        style: FilledButton.styleFrom(
                          backgroundColor: state.accentColor,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          _isSpeakingTts
                              ? ScryblStrings.tr('Stop', 'Stop')
                              : ScryblStrings.tr('Putar', 'Play'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              if (data.paragraph1.contains('## ') || data.paragraph1.contains('\n- ')) ...[
                ScryblMarkdownLessonView(
                  markdown: data.paragraph1,
                  accentColor: state.accentColor,
                  onTapParagraph: () => _openInlineComment(
                    state,
                    p1Key,
                    stripMarkdownSyntax(data.paragraph1).substring(
                      0,
                      stripMarkdownSyntax(data.paragraph1).length.clamp(0, 140),
                    ),
                    data.tapExplainReply,
                  ),
                ),
                if (hasNote) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFBEB),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFFDE68A)),
                    ),
                    child: Text(
                      'Catatanmu: ${state.paragraphNotes[p1Key]}',
                      style: ScryblTypography.body(12, color: const Color(0xFF92400E)),
                    ),
                  ),
                ],
                if (data.formulaBox.isNotEmpty &&
                    !data.paragraph1.toLowerCase().contains('## rumus')) ...[
                  const SizedBox(height: 10),
                  ScryblFormulaBox(
                    formula: data.formulaBox,
                    accentColor: state.accentColor,
                  ),
                ],
                const SizedBox(height: 10),
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _openInlineComment(
                    state,
                    '${subjectName}_${lessonTitle}_p2',
                    data.tapSnippet,
                    data.tapExplainReply,
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: state.accentColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: state.accentColor.withValues(alpha: 0.25)),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          hasNote ? Icons.sticky_note_2_rounded : Icons.chat_bubble_outline_rounded,
                          size: 16,
                          color: state.accentColor,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Tambah Catatan Pribadi atau Tanya Dazi tentang materi ini',
                            style: ScryblTypography.body(
                              12.2,
                              weight: FontWeight.w700,
                              color: state.accentColor,
                            ),
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded, size: 18, color: state.accentColor),
                      ],
                    ),
                  ),
                ),
              ] else
                ScryblCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => _openInlineComment(
                          state,
                          p1Key,
                          '${data.paragraph1} ${data.formulaBox}',
                          data.tapExplainReply,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  stripMarkdownSyntax(data.paragraph1),
                                  style: ScryblTypography.body(13.8, height: 1.5),
                                ),
                              ),
                              Icon(
                                hasNote ? Icons.sticky_note_2_rounded : Icons.chat_bubble_outline_rounded,
                                size: 16,
                                color: hasNote ? state.accentColor : ScryblColors.inkMuted,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (hasNote) ...[
                        const SizedBox(height: 6),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFBEB),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFFDE68A)),
                          ),
                          child: Text(
                            'Catatanmu: ${state.paragraphNotes[p1Key]}',
                            style: ScryblTypography.body(11.5, color: const Color(0xFF92400E)),
                          ),
                        ),
                      ],
                      if (data.formulaBox.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        ScryblFormulaBox(
                          formula: data.formulaBox,
                          accentColor: state.accentColor,
                        ),
                      ],
                      const SizedBox(height: 12),
                      InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => _openInlineComment(
                          state,
                          '${subjectName}_${lessonTitle}_p2',
                          data.tapSnippet,
                          data.tapExplainReply,
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                          decoration: BoxDecoration(
                            color: state.accentColor.withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: state.accentColor.withValues(alpha: 0.30)),
                          ),
                          child: Text(
                            'Tap di sini: "${data.tapSnippet}" → Catatan / Tanya Dazi',
                            style: ScryblTypography.body(
                              12,
                              weight: FontWeight.w600,
                              color: state.accentColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => setState(() => _showTldr = !_showTldr),
                icon: Icon(
                  _showTldr ? Icons.expand_less_rounded : Icons.summarize_outlined,
                  size: 18,
                ),
                label: Text(
                  _showTldr ? 'Sembunyikan Ringkasan TL;DR' : 'Ringkasan Otomatis (TL;DR 5 Poin)',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ScryblColors.indigo,
                  side: const BorderSide(color: ScryblColors.hintBorder),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 240),
                crossFadeState: _showTldr ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                firstChild: Container(
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: ScryblColors.hintBg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: ScryblColors.hintBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '5 Poin Inti $subjectName (TL;DR)',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: ScryblColors.hintInk,
                        ),
                      ),
                      const SizedBox(height: 8),
                      for (final point in data.tldr) _BulletPoint(point),
                    ],
                  ),
                ),
                secondChild: const SizedBox.shrink(),
              ),
              const SizedBox(height: 12),
              ScryblCard(
                color: ScryblColors.hintBg,
                borderColor: ScryblColors.hintBorder,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const AruSpeechCard(
                      pose: AruPose.hint,
                      showBubble: false,
                      avatarSize: 56,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.hintBubble,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: ScryblColors.hintInk,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            data.hintText,
                            style: const TextStyle(
                              fontSize: 12.8,
                              color: ScryblColors.hintInk,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ScryblCard(
                child: Column(
                  children: [
                    const AruSpeechCard(
                      pose: AruPose.complete,
                      bubbleText: 'Mantap, siap cek pemahamanmu?',
                      avatarSize: 68,
                    ),
                    const SizedBox(height: 12),
                    Text('Mode Feynman Interaktif', style: ScryblTypography.display(15)),
                    const SizedBox(height: 4),
                    Text(
                      'Jelaskan inti materi $subjectName ini dengan bahasamu sendiri, Dazi akan menilai dan memberi koreksi.',
                      textAlign: TextAlign.center,
                      style: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _feynmanController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: data.feynmanHint,
                        hintStyle: ScryblTypography.body(12, color: ScryblColors.inkMuted),
                        filled: true,
                        fillColor: ScryblColors.canvas,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: ScryblColors.border),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ScryblPrimaryButton(
                      label: _isCheckingFeynman
                          ? 'Menilai dengan AI Dazi...'
                          : 'Nilai Pemahamanku',
                      outlined: true,
                      onPressed: _isCheckingFeynman
                          ? null
                          : () => _evaluateFeynman(state, data),
                    ),
                    if (_feynmanScore != null) ...[
                      const SizedBox(height: 10),
                      ScryblCard(
                        color: _feynmanScore! >= 80
                            ? ScryblColors.successBg
                            : ScryblColors.warningBg,
                        borderColor: _feynmanScore! >= 80
                            ? ScryblColors.successBorder
                            : const Color(0xFFFDE68A),
                        child: Text(
                          'Skor Pemahaman: $_feynmanScore% • $_feynmanFeedback',
                          style: ScryblTypography.body(
                            12,
                            weight: FontWeight.w600,
                            color: _feynmanScore! >= 80
                                ? ScryblColors.successInk
                                : ScryblColors.warningInk,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ScryblPrimaryButton(
                label: isAlreadyMastered
                    ? 'Bab Sudah Tuntas ✓'
                    : 'Selesaikan Bab Ini (+${_remoteLesson?.xpReward ?? 50} XP)',
                onPressed: isAlreadyMastered
                    ? () => Navigator.pop(context)
                    : () {
                        final unlockedCert = state.completeLessonNode(
                          subjectName,
                          nodeIndex,
                          remoteLessonId: _lessonId,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              unlockedCert
                                  ? 'Selamat! 5/5 bab $subjectName tuntas — Sertifikat Kelulusan terbuka!'
                                  : 'Bab "$lessonTitle" selesai! (+50 XP) Bab berikutnya terbuka.',
                            ),
                            action: unlockedCert
                                ? SnackBarAction(
                                    label: 'Lihat Sertifikat',
                                    onPressed: () => Navigator.pushNamed(
                                      context,
                                      ScryblRoutes.certificates,
                                    ),
                                  )
                                : null,
                          ),
                        );
                        Navigator.pop(context);
                      },
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => Navigator.pushNamed(context, ScryblRoutes.guidedSolver),
                icon: const Icon(Icons.quiz_outlined, size: 18),
                label: const Text('Latihan Soal Terpandu →'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: state.accentColor,
                  side: BorderSide(color: state.accentColor.withValues(alpha: 0.45)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BulletPoint extends StatelessWidget {
  const _BulletPoint(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12.5, color: ScryblColors.hintInk, height: 1.38),
      ),
    );
  }
}

class _ParagraphNoteSheet extends StatefulWidget {
  const _ParagraphNoteSheet({
    required this.initialNote,
    required this.paraText,
    required this.daziAnswer,
    required this.accentColor,
    required this.onSave,
  });

  final String initialNote;
  final String paraText;
  final String daziAnswer;
  final Color accentColor;
  final void Function(String note) onSave;

  @override
  State<_ParagraphNoteSheet> createState() => _ParagraphNoteSheetState();
}

class _ParagraphNoteSheetState extends State<_ParagraphNoteSheet> {
  late final TextEditingController _noteCtrl;
  String? _daziReply;

  @override
  void initState() {
    super.initState();
    _noteCtrl = TextEditingController(text: widget.initialNote);
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        18,
        12,
        18,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFCBD5E1),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const AruSpeechCard(pose: AruPose.hint, showBubble: false, avatarSize: 50),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ScryblPill(
                      label: 'Inline Comment & Tanya Dazi',
                      background: ScryblColors.hintBg,
                      foreground: ScryblColors.indigo,
                    ),
                    const SizedBox(height: 3),
                    Text('Catatan Paragraf', style: ScryblTypography.display(15.5)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8FC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: ScryblColors.border),
            ),
            child: Text(
              '“${widget.paraText}”',
              style: ScryblTypography.body(12, color: ScryblColors.inkSecondary)
                  .copyWith(fontStyle: FontStyle.italic),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _noteCtrl,
            maxLines: 2,
            decoration: InputDecoration(
              hintText: 'Tulis catatan pribadimu atau pertanyaan untuk Dazi...',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: ScryblColors.border),
              ),
            ),
          ),
          if (_daziReply != null) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: ScryblColors.hintBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ScryblColors.hintBorder),
              ),
              child: Text(
                'Dazi: $_daziReply',
                style: ScryblTypography.body(12, color: ScryblColors.hintInk),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _daziReply = widget.daziAnswer;
                    });
                  },
                  icon: const Icon(Icons.auto_awesome_rounded, size: 16),
                  label: const Text('Tanya Dazi'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: widget.accentColor),
                  onPressed: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    widget.onSave(_noteCtrl.text);
                    Navigator.pop(context);
                  },
                  child: const Text('Simpan Catatan'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
