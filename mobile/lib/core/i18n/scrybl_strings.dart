import '../state/scrybl_app_state.dart';

/// Sistem lokalisasi 6 bahasa penuh (ID, EN, JP, KR, FR, DE)
/// sesuai persis dengan pilihan di LanguageSelectionScreen.
class ScryblStrings {
  ScryblStrings._();

  static String get langCode {
    final raw = ScryblAppState.instance.selectedLanguage.toLowerCase();
    if (raw.contains('english') || raw == 'en') return 'en';
    if (raw.contains('japanese') || raw.contains('日本語') || raw == 'jp' || raw == 'ja') return 'jp';
    if (raw.contains('korean') || raw.contains('한국어') || raw == 'kr' || raw == 'ko') return 'kr';
    if (raw.contains('français') || raw.contains('francais') || raw.contains('french') || raw == 'fr') return 'fr';
    if (raw.contains('deutsch') || raw.contains('german') || raw == 'de') return 'de';
    return 'id';
  }

  static bool get isId => langCode == 'id';
  static bool get isEn => langCode == 'en';

  static String tr(
    String id,
    String en, {
    String? jp,
    String? kr,
    String? fr,
    String? de,
  }) {
    final code = langCode;
    if (code == 'id') return id;
    if (code == 'en') return en;
    final explicit = switch (code) {
      'jp' => jp,
      'kr' => kr,
      'fr' => fr,
      'de' => de,
      _ => null,
    };
    if (explicit != null) return explicit;
    final entry = _dict[id] ?? _dict[en];
    if (entry != null && entry[code] != null) return entry[code]!;
    return en;
  }

  static String t(String id) {
    final code = langCode;
    if (code == 'id') return id;
    final entry = _dict[id];
    if (entry != null) {
      return entry[code] ?? entry['en'] ?? id;
    }
    return id;
  }

  static String helloUser(String name) => switch (langCode) {
        'en' => 'Hello, $name',
        'jp' => 'こんにちは、$nameさん',
        'kr' => '안녕하세요, $name님',
        'fr' => 'Bonjour, $name',
        'de' => 'Hallo, $name',
        _ => 'Halo, $name',
      };

  static String daysCount(int days) => switch (langCode) {
        'en' => '$days Days',
        'jp' => '$days 日',
        'kr' => '$days일',
        'fr' => '$days Jours',
        'de' => '$days Tage',
        _ => '$days Hari',
      };

  static String subjectName(String canonical) {
    final code = langCode;
    if (code == 'id') return canonical;
    final entry = _subjects[canonical];
    if (entry != null) return entry[code] ?? entry['en'] ?? canonical;
    return canonical;
  }

  static const Map<String, Map<String, String>> _subjects = {
    'Matematika': {
      'en': 'Mathematics',
      'jp': '数学',
      'kr': '수학',
      'fr': 'Mathématiques',
      'de': 'Mathematik',
    },
    'Sains': {
      'en': 'Science',
      'jp': '理科',
      'kr': '과학',
      'fr': 'Sciences',
      'de': 'Naturwissenschaften',
    },
    'Sains (Fisika & Kimia)': {
      'en': 'Science (Physics & Chemistry)',
      'jp': '理科（物理・化学）',
      'kr': '과학 (물리 & 화학)',
      'fr': 'Sciences (Physique & Chimie)',
      'de': 'Naturwissenschaften (Physik & Chemie)',
    },
    'Bahasa Indonesia': {
      'en': 'Indonesian',
      'jp': 'インドネシア語',
      'kr': '인도네시아어',
      'fr': 'Indonésien',
      'de': 'Indonesisch',
    },
    'Bahasa Inggris': {
      'en': 'English',
      'jp': '英語',
      'kr': '영어',
      'fr': 'Anglais',
      'de': 'Englisch',
    },
    'Bahasa Jepang': {
      'en': 'Japanese',
      'jp': '日本語',
      'kr': '일본어',
      'fr': 'Japonais',
      'de': 'Japanisch',
    },
    'Bahasa Arab': {
      'en': 'Arabic',
      'jp': 'アラビア語',
      'kr': '아랍어',
      'fr': 'Arabe',
      'de': 'Arabisch',
    },
    'Bahasa Mandarin': {
      'en': 'Mandarin Chinese',
      'jp': '中国語（標準語）',
      'kr': '중국어',
      'fr': 'Chinois mandarin',
      'de': 'Mandarin-Chinesisch',
    },
    'Rekayasa Perangkat Lunak (RPL)': {
      'en': 'Software Engineering',
      'jp': 'ソフトウェア工学',
      'kr': '소프트웨어 공학',
      'fr': 'Génie logiciel',
      'de': 'Softwaretechnik',
    },
    'Informatika': {
      'en': 'Informatics',
      'jp': '情報学',
      'kr': '정보학',
      'fr': 'Informatique',
      'de': 'Informatik',
    },
    'Ekonomi & Statistika': {
      'en': 'Economics & Statistics',
      'jp': '経済・統計学',
      'kr': '경제 & 통계학',
      'fr': 'Économie & Statistiques',
      'de': 'Wirtschaft & Statistik',
    },
    'Seni & Desain': {
      'en': 'Art & Design',
      'jp': '美術・デザイン',
      'kr': '예술 & 디자인',
      'fr': 'Art & Design',
      'de': 'Kunst & Design',
    },
    'Sejarah & Budaya': {
      'en': 'History & Culture',
      'jp': '歴史・文化',
      'kr': '역사 & 문화',
      'fr': 'Histoire & Culture',
      'de': 'Geschichte & Kultur',
    },
  };

  static const Map<String, Map<String, String>> _dict = {
    // Bottom Navigation & Shell
    'Beranda': {'en': 'Home', 'jp': 'ホーム', 'kr': '홈', 'fr': 'Accueil', 'de': 'Start'},
    'Belajar': {'en': 'Learn', 'jp': '学習', 'kr': '학습', 'fr': 'Apprendre', 'de': 'Lernen'},
    'AI Dazi': {'en': 'AI Dazi', 'jp': 'AI Dazi', 'kr': 'AI Dazi', 'fr': 'AI Dazi', 'de': 'AI Dazi'},
    'Bank Salah': {'en': 'Mistake Vault', 'jp': '間違いノート', 'kr': '오답 노트', 'fr': 'Erreurs', 'de': 'Fehlerbank'},
    'Profil': {'en': 'Profile', 'jp': 'プロフィール', 'kr': '프로필', 'fr': 'Profil', 'de': 'Profil'},

    // Language Selection & Onboarding & Auth
    'Pilih Bahasa': {'en': 'Choose Language', 'jp': '言語を選択', 'kr': '언어 선택', 'fr': 'Choisir la langue', 'de': 'Sprache wählen'},
    'Bahasa Aplikasi & Materi': {
      'en': 'App & Learning Language',
      'jp': 'アプリと学習の言語',
      'kr': '앱 및 학습 언어',
      'fr': 'Langue de l’application',
      'de': 'App- & Lernsprache',
    },
    'Kamu bisa menggantinya kapan saja melalui menu Pengaturan di profil.': {
      'en': 'You can change this anytime in Profile Settings.',
      'jp': 'プロフィールの設定メニューからいつでも変更できます。',
      'kr': '프로필의 설정 메뉴에서 언제든지 변경할 수 있습니다.',
      'fr': 'Vous pouvez la modifier à tout moment dans les paramètres du profil.',
      'de': 'Du kannst dies jederzeit in den Profileinstellungen ändern.',
    },
    'Simpan Perubahan': {'en': 'Save Changes', 'jp': '変更を保存', 'kr': '변경 사항 저장', 'fr': 'Enregistrer', 'de': 'Änderungen speichern'},
    'Lanjut ke Beranda →': {'en': 'Continue to Home →', 'jp': 'ホームへ進む →', 'kr': '홈으로 계속 →', 'fr': 'Aller à l’accueil →', 'de': 'Weiter zur Startseite →'},
    'Selamat Datang Kembali': {'en': 'Welcome Back', 'jp': 'おかえりなさい', 'kr': '다시 오신 것을 환영합니다', 'fr': 'Bon retour', 'de': 'Willkommen zurück'},
    'Buat Akun Scrybl': {'en': 'Create Scrybl Account', 'jp': 'Scryblアカウント作成', 'kr': 'Scrybl 계정 만들기', 'fr': 'Créer un compte Scrybl', 'de': 'Scrybl-Konto erstellen'},
    'Masuk untuk melanjutkan progres belajarmu bersama Dazi.': {
      'en': 'Sign in to continue your learning journey with Dazi.',
      'jp': 'ログインしてDaziと学習を続けましょう。',
      'kr': '로그인하여 Dazi와 학습을 이어가세요.',
      'fr': 'Connectez-vous pour continuer avec Dazi.',
      'de': 'Melde dich an, um mit Dazi weiterzulernen.',
    },
    'Daftar gratis dan mulai perjalanan belajar terarahmu.': {
      'en': 'Sign up free and start your guided learning path.',
      'jp': '無料で登録して、効率的な学習を始めましょう。',
      'kr': '무료로 가입하고 체계적인 학습을 시작하세요.',
      'fr': 'Inscrivez-vous gratuitement et commencez votre parcours.',
      'de': 'Kostenlos registrieren und strukturiert durchstarten.',
    },
    'Reset Kata Sandi': {'en': 'Reset Password', 'jp': 'パスワード再設定', 'kr': '비밀번호 재설정', 'fr': 'Réinitialiser le mot de passe', 'de': 'Passwort zurücksetzen'},

    // Home Screen
    'Siap lanjut belajar?': {'en': 'Ready to learn?', 'jp': '学習を続けましょう！', 'kr': '공부할 준비 됐나요?', 'fr': 'Prêt à apprendre ?', 'de': 'Bereit zum Lernen?'},
    'Lanjutkan Materi': {'en': 'Continue Learning', 'jp': '学習を再開', 'kr': '학습 이어하기', 'fr': 'Continuer', 'de': 'Weiterlernen'},
    'Lihat semua': {'en': 'See all', 'jp': 'すべて見る', 'kr': '모두 보기', 'fr': 'Tout voir', 'de': 'Alle anzeigen'},
    'Mode Fokus & Latihan': {'en': 'Focus & Practice', 'jp': '集中と演習', 'kr': '집중 및 연습', 'fr': 'Focus & Pratique', 'de': 'Fokus & Übung'},
    'Menu Fitur Lengkap': {'en': 'All Features', 'jp': '全機能メニュー', 'kr': '전체 기능', 'fr': 'Toutes les fonctionnalités', 'de': 'Alle Funktionen'},
    'Daftar Mata Pelajaran': {'en': 'Subjects', 'jp': '科目一覧', 'kr': '과목 목록', 'fr': 'Matières', 'de': 'Fächer'},
    'Tidak terhubung ke internet • Menampilkan data tersimpan': {
      'en': 'Offline mode • Showing saved local data',
      'jp': 'オフラインモード・保存済みデータを表示中',
      'kr': '오프라인 모드 • 저장된 데이터 표시 중',
      'fr': 'Hors ligne • Données locales affichées',
      'de': 'Offline-Modus • Gespeicherte Daten',
    },

    // AI Mentor (Dazi)
    'AI Mentor • Dazi': {'en': 'AI Mentor • Dazi', 'jp': 'AIメンター・Dazi', 'kr': 'AI 멘토 • Dazi', 'fr': 'Mentor IA • Dazi', 'de': 'KI-Mentor • Dazi'},
    'Riwayat Obrolan': {'en': 'Chat History', 'jp': 'チャット履歴', 'kr': '대화 기록', 'fr': 'Historique', 'de': 'Chatverlauf'},
    'Riwayat Obrolan Belajar': {'en': 'Study Chat History', 'jp': '学習チャット履歴', 'kr': '학습 대화 기록', 'fr': 'Historique d’étude', 'de': 'Lern-Chatverlauf'},
    'Obrolan Baru': {'en': 'New Chat', 'jp': '新しいチャット', 'kr': '새 대화', 'fr': 'Nouvelle discussion', 'de': 'Neuer Chat'},
    'Disematkan': {'en': 'Pinned', 'jp': 'ピン留め', 'kr': '고정됨', 'fr': 'Épinglés', 'de': 'Angeheftet'},
    'Terbaru': {'en': 'Recent', 'jp': '最近', 'kr': '최근', 'fr': 'Récents', 'de': 'Zuletzt'},
    'Sematkan': {'en': 'Pin', 'jp': 'ピン留め', 'kr': '고정', 'fr': 'Épingler', 'de': 'Anheften'},
    'Lepas Sematan': {'en': 'Unpin', 'jp': 'ピン解除', 'kr': '고정 해제', 'fr': 'Désépingler', 'de': 'Lösen'},
    'Ganti Nama': {'en': 'Rename', 'jp': '名前を変更', 'kr': '이름 바꾸기', 'fr': 'Renommer', 'de': 'Umbenennen'},
    'Hapus': {'en': 'Delete', 'jp': '削除', 'kr': '삭제', 'fr': 'Supprimer', 'de': 'Löschen'},
    'Urungkan': {'en': 'Undo', 'jp': '元に戻す', 'kr': '실행 취소', 'fr': 'Annuler', 'de': 'Rückgängig'},
    'Tanya Dazi soal materi atau rumus...': {
      'en': 'Ask Dazi about a lesson or formula...',
      'jp': 'Daziに公式や勉強のことを質問…',
      'kr': 'Dazi에게 개념이나 공식을 물어보세요...',
      'fr': 'Posez une question à Dazi...',
      'de': 'Frag Dazi zu Stoff oder Formeln...',
    },
    'Halo! Ada rumus atau materi teks yang masih bikin bingung?': {
      'en': 'Hi! Is there any formula or lesson you want to break down together?',
      'jp': 'こんにちは！分かりにくい公式や単元があれば何でも聞いてね。',
      'kr': '안녕하세요! 헷갈리는 공식이나 개념이 있으면 편하게 물어보세요.',
      'fr': 'Salut ! Une formule ou une leçon te pose problème ?',
      'de': 'Hallo! Gibt es eine Formel oder ein Thema, das wir zusammen klären sollen?',
    },
    'Oke, kita pecah pelan-pelan ya. Coba cek dulu bagian mana yang paling belum jelas dari konsep itu.': {
      'en': 'Let us break it down step by step. Which part of that concept feels trickiest right now?',
      'jp': '一緒に少しずつ整理しよう。どの部分がいちばん分かりにくいかな？',
      'kr': '차근차근 같이 풀어볼게요. 어떤 부분이 가장 헷갈리나요?',
      'fr': 'Décomposons cela étape par étape. Quelle partie te semble la plus floue ?',
      'de': 'Gehen wir es Schritt für Schritt durch. Welcher Teil ist dir noch unklar?',
    },

    // Exam Simulator & Practice
    'Exam Simulator': {'en': 'Exam Simulator', 'jp': '模擬試験', 'kr': '모의고사', 'fr': 'Simulateur d’examen', 'de': 'Prüfungssimulator'},
    'Pilih Mapel Ujian': {'en': 'Choose Exam Subject', 'jp': '試験科目を選択', 'kr': '시험 과목 선택', 'fr': 'Choisir une matière', 'de': 'Prüfungsfach wählen'},
    'Mulai Ujian': {'en': 'Start Exam', 'jp': '試験を開始', 'kr': '시험 시작', 'fr': 'Commencer', 'de': 'Prüfung starten'},
    'Navigasi Soal': {'en': 'Question Navigator', 'jp': '問題ナビ', 'kr': '문항 이동', 'fr': 'Navigation', 'de': 'Fragenübersicht'},
    'Tanpa bantuan AI': {'en': 'No AI assistance', 'jp': 'AI補助なし', 'kr': 'AI 도움 없음', 'fr': 'Sans aide IA', 'de': 'Ohne KI-Hilfe'},
    'Ragu-ragu': {'en': 'Unsure', 'jp': '見直し', 'kr': '보류', 'fr': 'Incertain', 'de': 'Unsicher'},
    'Hapus Ragu': {'en': 'Clear Flag', 'jp': 'マーク解除', 'kr': '보류 해제', 'fr': 'Retirer', 'de': 'Markierung entfernen'},
    'Selanjutnya →': {'en': 'Next →', 'jp': '次へ →', 'kr': '다음 →', 'fr': 'Suivant →', 'de': 'Weiter →'},
    'Selesai & Lihat Analisis': {'en': 'Finish & View Analysis', 'jp': '終了して分析を見る', 'kr': '완료 및 분석 보기', 'fr': 'Terminer & Analyser', 'de': 'Beenden & Auswerten'},
    'Mengirim Jawaban...': {'en': 'Submitting...', 'jp': '送信中…', 'kr': '제출 중...', 'fr': 'Envoi...', 'de': 'Wird gesendet...'},
    'Keluar dari Ujian?': {'en': 'Leave Exam?', 'jp': '試験を終了しますか？', 'kr': '시험을 나가시겠어요?', 'fr': 'Quitter l’examen ?', 'de': 'Prüfung verlassen?'},
    'Progres jawabanmu yang belum dikumpulkan akan hilang jika keluar sekarang.': {
      'en': 'Your unsubmitted answers will be lost if you exit now.',
      'jp': '今終了すると、未提出の解答はすべて失われます。',
      'kr': '지금 나가면 제출하지 않은 답안이 모두 사라집니다.',
      'fr': 'Vos réponses non soumises seront perdues si vous quittez maintenant.',
      'de': 'Deine nicht abgegebenen Antworten gehen verloren, wenn du jetzt abbrichst.',
    },
    'Lanjut Ujian': {'en': 'Continue Exam', 'jp': '試験を続ける', 'kr': '계속 풀기', 'fr': 'Continuer', 'de': 'Weiterarbeiten'},
    'Keluar': {'en': 'Exit', 'jp': '終了する', 'kr': '나가기', 'fr': 'Quitter', 'de': 'Verlassen'},
    'Analisis Hasil Tryout': {'en': 'Exam Analysis', 'jp': '試験結果の分析', 'kr': '시험 결과 분석', 'fr': 'Analyse des résultats', 'de': 'Prüfungsauswertung'},
    'Kembali ke Beranda': {'en': 'Back to Home', 'jp': 'ホームに戻る', 'kr': '홈으로 돌아가기', 'fr': 'Retour à l’accueil', 'de': 'Zurück zur Startseite'},
    'Uji Mapel Lain': {'en': 'Try Another Subject', 'jp': '別の科目を受ける', 'kr': '다른 과목 풀기', 'fr': 'Autre matière', 'de': 'Anderes Fach testen'},
    'Riwayat Ujian': {'en': 'Exam History', 'jp': '試験履歴', 'kr': '시험 기록', 'fr': 'Historique d’examens', 'de': 'Prüfungsverlauf'},
    'Latihan Terbimbing': {'en': 'Guided Solver', 'jp': 'ステップ演習', 'kr': '단계별 풀이', 'fr': 'Exercices guidés', 'de': 'Geführtes Üben'},

    // Retention
    'Focus Mode': {'en': 'Focus Mode', 'jp': '集中モード', 'kr': '집중 모드', 'fr': 'Mode Focus', 'de': 'Fokusmodus'},
    'Streak Belajar': {'en': 'Learning Streak', 'jp': '連続学習記録', 'kr': '학습 스트릭', 'fr': 'Série d’étude', 'de': 'Lernserie'},
    'Study Buddy': {'en': 'Study Buddy', 'jp': 'スタディバディ', 'kr': '스터디 버디', 'fr': 'Binôme d’étude', 'de': 'Lernpartner'},
    'Fokus 25m': {'en': 'Focus 25m', 'jp': '集中 25分', 'kr': '집중 25분', 'fr': 'Focus 25m', 'de': 'Fokus 25m'},
    'Istirahat 5m': {'en': 'Break 5m', 'jp': '休憩 5分', 'kr': '휴식 5분', 'fr': 'Pause 5m', 'de': 'Pause 5m'},
    'Sesi Fokus': {'en': 'Focus Session', 'jp': '集中セッション', 'kr': '집중 세션', 'fr': 'Session Focus', 'de': 'Fokussitzung'},
    'Waktu Istirahat': {'en': 'Break Time', 'jp': '休憩時間', 'kr': '휴식 시간', 'fr': 'Temps de pause', 'de': 'Pausenzeit'},
    'Bonus Konsistensi': {'en': 'Consistency Bonus', 'jp': '継続ボーナス', 'kr': '꾸준함 보너스', 'fr': 'Bonus régularité', 'de': 'Konstanz-Bonus'},

    // Profile, Settings & Extras
    'Profil & Pengaturan': {'en': 'Profile & Settings', 'jp': 'プロフィールと設定', 'kr': '프로필 및 설정', 'fr': 'Profil & Paramètres', 'de': 'Profil & Einstellungen'},
    'Pengaturan': {'en': 'Settings', 'jp': '設定', 'kr': '설정', 'fr': 'Paramètres', 'de': 'Einstellungen'},
    'Edit Profil': {'en': 'Edit Profile', 'jp': 'プロフィール編集', 'kr': '프로필 편집', 'fr': 'Modifier le profil', 'de': 'Profil bearbeiten'},
    'Papan Peringkat': {'en': 'Leaderboard', 'jp': 'ランキング', 'kr': '리더보드', 'fr': 'Classement', 'de': 'Bestenliste'},
    'Notifikasi': {'en': 'Notifications', 'jp': '通知', 'kr': '알림', 'fr': 'Notifications', 'de': 'Benachrichtigungen'},
    'Bookmark Tersimpan': {'en': 'Saved Bookmarks', 'jp': 'ブックマーク', 'kr': '북마크', 'fr': 'Favoris', 'de': 'Lesezeichen'},
    'Unduhan Offline (PDF)': {'en': 'Offline Downloads (PDF)', 'jp': 'オフラインPDF', 'kr': '오프라인 PDF', 'fr': 'Téléchargements PDF', 'de': 'Offline-PDFs'},
    'Keamanan & Privasi': {'en': 'Security & Privacy', 'jp': 'セキュリティとプライバシー', 'kr': '보안 및 개인정보', 'fr': 'Sécurité & Confidentialité', 'de': 'Sicherheit & Datenschutz'},
    'Pusat Bantuan': {'en': 'Help Center', 'jp': 'ヘルプセンター', 'kr': '고객센터', 'fr': 'Centre d’aide', 'de': 'Hilfecenter'},
    'Belajar & Notifikasi': {'en': 'Learning & Notifications', 'jp': '学習と通知', 'kr': '학습 및 알림', 'fr': 'Apprentissage & Notifications', 'de': 'Lernen & Benachrichtigungen'},
    'Widget Layar Utama HP': {'en': 'Home Screen Widget', 'jp': 'ホーム画面ウィジェット', 'kr': '홈 화면 위젯', 'fr': 'Widget d’écran d’accueil', 'de': 'Startbildschirm-Widget'},
    'Suara & Pengalaman': {'en': 'Sound & Experience', 'jp': 'サウンドと体験', 'kr': '소리 및 경험', 'fr': 'Son & Expérience', 'de': 'Ton & Erlebnis'},
    'Penyimpanan & Bahasa': {'en': 'Storage & Language', 'jp': 'ストレージと言語', 'kr': '저장공간 및 언어', 'fr': 'Stockage & Langue', 'de': 'Speicher & Sprache'},
    'Data & Demo': {'en': 'Data & Demo', 'jp': 'データとデモ', 'kr': '데이터 및 데모', 'fr': 'Données & Démo', 'de': 'Daten & Demo'},
    'Streak': {'en': 'Streak', 'jp': '連続', 'kr': '스트릭', 'fr': 'Série', 'de': 'Serie'},
    'Minggu Ini': {'en': 'This Week', 'jp': '今週', 'kr': '이번 주', 'fr': 'Cette semaine', 'de': 'Diese Woche'},
    'Terbaik': {'en': 'Best Day', 'jp': '最高記録', 'kr': '최고 기록', 'fr': 'Meilleur jour', 'de': 'Bester Tag'},
    'Bank Rumus': {'en': 'Formula Bank', 'jp': '公式集', 'kr': '공식 모음', 'fr': 'Banque de formules', 'de': 'Formelsammlung'},
    'Mind Map': {'en': 'Mind Map', 'jp': 'マインドマップ', 'kr': '마인드맵', 'fr': 'Carte mentale', 'de': 'Mindmap'},
    'Jadwal Belajar': {'en': 'Study Planner', 'jp': '学習プランナー', 'kr': '학습 플래너', 'fr': 'Planning d’étude', 'de': 'Lernplaner'},
    'Grup Belajar': {'en': 'Study Groups', 'jp': '学習グループ', 'kr': '스터디 그룹', 'fr': 'Groupes d’étude', 'de': 'Lerngruppen'},
    'Misi Mingguan': {'en': 'Weekly Quests', 'jp': '週間クエスト', 'kr': '주간 퀘스트', 'fr': 'Quêtes hebdo', 'de': 'Wochenquests'},
    'Toko XP': {'en': 'XP Shop', 'jp': 'XPショップ', 'kr': 'XP 상점', 'fr': 'Boutique XP', 'de': 'XP-Shop'},
    'Kartu Bagikan': {'en': 'Share Card', 'jp': 'シェアカード', 'kr': '공유 카드', 'fr': 'Carte de partage', 'de': 'Teilen-Karte'},
    'Sertifikat': {'en': 'Certificates', 'jp': '修了証', 'kr': '수료증', 'fr': 'Certificats', 'de': 'Zertifikate'},
    'Sertifikat Kelulusan': {'en': 'Completion Certificates', 'jp': '修了証明書', 'kr': '수료 증명서', 'fr': 'Certificats de réussite', 'de': 'Abschlusszertifikate'},
    'Ringkasan Materi': {'en': 'Lesson Summary', 'jp': '学習まとめ', 'kr': '핵심 요약', 'fr': 'Résumé de la leçon', 'de': 'Zusammenfassung'},
    'Video Pembelajaran': {'en': 'Video Lesson', 'jp': '動画レッスン', 'kr': '동영상 강의', 'fr': 'Leçon vidéo', 'de': 'Videolektion'},
    'Video Lesson': {'en': 'Video Lesson', 'jp': '動画レッスン', 'kr': '동영상 강의', 'fr': 'Leçon vidéo', 'de': 'Videolektion'},

    // Home & Courses extended
    'Mode offline • Menampilkan data lokal': {
      'en': 'Offline mode • Showing local data',
      'jp': 'オフラインモード・ローカルデータを表示中',
      'kr': '오프라인 모드 • 로컬 데이터 표시 중',
      'fr': 'Mode hors ligne • Données locales affichées',
      'de': 'Offline-Modus • Lokale Daten angezeigt',
    },
    'XP Hari Ini': {'en': 'XP Today', 'jp': '今日のXP', 'kr': '오늘의 XP', 'fr': 'XP du jour', 'de': 'XP heute'},
    'Target Harian': {'en': 'Daily Goal', 'jp': '日次目標', 'kr': '일일 목표', 'fr': 'Objectif du jour', 'de': 'Tagesziel'},
    'Akurasi': {'en': 'Accuracy', 'jp': '正答率', 'kr': '정확도', 'fr': 'Précision', 'de': 'Genauigkeit'},
    '3-Minute Daily Warmup': {
      'en': '3-Minute Daily Warmup',
      'jp': '3分間デイリーウォームアップ',
      'kr': '3분 일일 워밍업',
      'fr': 'Échauffement quotidien 3 min',
      'de': '3-Minuten-Tages-Warmup',
    },
    'Mulai 3 Soal Pemanasan\nuntuk Bangun Streak!': {
      'en': 'Start 3 Warmup Questions\nto Build Your Streak!',
      'jp': '3問のウォームアップで\n連続記録を始めよう！',
      'kr': '3문제 워밍업으로\n스트릭을 시작하세요!',
      'fr': 'Fais 3 questions rapides\npour lancer ta série !',
      'de': 'Starte 3 Aufwärmfragen\nfür deine Lernserie!',
    },
    '3 Soal Cepat dari Bab\n"Review Needed"': {
      'en': '3 Quick Questions from\n"Review Needed"',
      'jp': '復習が必要な単元から\n3問クイック演習',
      'kr': '복습이 필요한 단원에서\n빠른 3문제 풀기',
      'fr': '3 questions rapides\nà réviser aujourd’hui',
      'de': '3 schnelle Fragen zur\nWiederholung',
    },
    'Kenali levelmu dan raih XP pertamamu hari ini.': {
      'en': 'Find your level and earn your first XP today.',
      'jp': '自分のレベルを知って最初のXPを獲得しよう。',
      'kr': '내 수준을 확인하고 오늘 첫 XP를 얻어보세요.',
      'fr': 'Découvre ton niveau et gagne tes premiers XP.',
      'de': 'Finde dein Niveau und hol dir deine ersten XP.',
    },
    'Menjaga streak tetap aktif sebelum tidur.': {
      'en': 'Keep your streak alive before bed.',
      'jp': '寝る前に今日の連続記録を守ろう。',
      'kr': '자기 전에 오늘의 스트릭을 지켜보세요.',
      'fr': 'Garde ta série active avant de dormir.',
      'de': 'Halte deine Lernserie vor dem Schlafen aktiv.',
    },
    'Mulai 3 Soal Sekarang': {'en': 'Start 3 Questions Now', 'jp': '今すぐ3問始める', 'kr': '지금 3문제 시작', 'fr': 'Commencer 3 questions', 'de': 'Jetzt 3 Fragen starten'},
    'Teks + Dazi': {'en': 'Text + Dazi', 'jp': 'テキスト+Dazi', 'kr': '텍스트 + Dazi', 'fr': 'Texte + Dazi', 'de': 'Text + Dazi'},
    'Fitur Belajar & Retensi': {'en': 'Learning & Retention Tools', 'jp': '学習・定着ツール', 'kr': '학습 및 복습 도구', 'fr': 'Outils d’étude & rétention', 'de': 'Lern- & Merk-Tools'},
    'Bersih tanpa Dazi': {'en': 'Distraction-free', 'jp': '集中モード再生', 'kr': '집중 영상 모드', 'fr': 'Sans distraction', 'de': 'Ablenkungsfrei'},
    'Timer & Analisis': {'en': 'Timer & Analysis', 'jp': 'タイマーと分析', 'kr': '타이머 및 분석', 'fr': 'Chrono & Analyse', 'de': 'Timer & Analyse'},
    'Fokus': {'en': 'Focus', 'jp': '集中', 'kr': '집중', 'fr': 'Focus', 'de': 'Fokus'},
    'Ujian': {'en': 'Exam', 'jp': '試験', 'kr': '시험', 'fr': 'Examen', 'de': 'Prüfung'},
    'Bank Rumus, Mind Map, Planner, Grup, Quest, Toko XP & Sertifikat': {
      'en': 'Formula Bank, Mind Map, Planner, Groups, Quests, XP Shop & Certificates',
      'jp': '公式集・マインドマップ・学習計画・グループ・クエスト・XPショップ・修了証',
      'kr': '공식 모음, 마인드맵, 플래너, 그룹, 퀘스트, XP 상점 & 수료증',
      'fr': 'Formules, Mind Map, Planning, Groupes, Quêtes, Boutique XP & Certificats',
      'de': 'Formeln, Mindmap, Planer, Gruppen, Quests, XP-Shop & Zertifikate',
    },
    'Pilih mapel untuk membuka peta level belajarmu.': {
      'en': 'Choose a subject to open your mastery level map.',
      'jp': '科目を選んで学習レベルマップを開こう。',
      'kr': '과목을 선택해 학습 레벨 맵을 열어보세요.',
      'fr': 'Choisis une matière pour ouvrir ta carte de progression.',
      'de': 'Wähle ein Fach, um deine Lernkarte zu öffnen.',
    },
    'Cari mata pelajaran...': {'en': 'Search subjects...', 'jp': '科目を検索…', 'kr': '과목 검색...', 'fr': 'Rechercher une matière...', 'de': 'Fächer suchen...'},
    'Semua': {'en': 'All', 'jp': 'すべて', 'kr': '전체', 'fr': 'Toutes', 'de': 'Alle'},
    'STEM': {'en': 'STEM', 'jp': 'STEM', 'kr': 'STEM', 'fr': 'STEM', 'de': 'MINT'},
    'Bahasa': {'en': 'Languages', 'jp': '語学', 'kr': '언어', 'fr': 'Langues', 'de': 'Sprachen'},
    'Teknologi': {'en': 'Tech', 'jp': 'IT・技術', 'kr': '기술', 'fr': 'Tech', 'de': 'Technik'},
    'Sosial & Seni': {'en': 'Arts & Social', 'jp': '社会・芸術', 'kr': '사회・예술', 'fr': 'Arts & Social', 'de': 'Kunst & Soziales'},

    // Profile & Settings extended
    'Aktivitas & streak 7 hari terakhir': {
      'en': 'Last 7 days study activity & streak',
      'jp': '過去7日間の学習記録と連続日数',
      'kr': '최근 7일 학습 활동 및 스트릭',
      'fr': 'Activité et série des 7 derniers jours',
      'de': 'Lernaktivität & Serie der letzten 7 Tage',
    },
    'Nama, foto, dan profesi / status': {
      'en': 'Name, photo, and role / status',
      'jp': '名前・写真・ステータス',
      'kr': '이름, 사진 및 상태',
      'fr': 'Nom, photo et statut',
      'de': 'Name, Foto und Status',
    },
    'Leaderboard Liga Cobalt': {'en': 'Cobalt League Leaderboard', 'jp': 'コバルトリーグ順位表', 'kr': '코발트 리그 리더보드', 'fr': 'Classement Ligue Cobalt', 'de': 'Cobalt-Liga Bestenliste'},
    'Liga Cobalt • Peringkat': {'en': 'Cobalt League • Rankings', 'jp': 'コバルトリーグ・順位', 'kr': '코발트 리그 • 순위', 'fr': 'Ligue Cobalt • Classement', 'de': 'Cobalt-Liga • Rangliste'},
    'Materi & Rumus Tersimpan': {'en': 'Saved Lessons & Formulas', 'jp': '保存した教材と公式', 'kr': '저장된 자료 및 공식', 'fr': 'Leçons et formules enregistrées', 'de': 'Gespeicherte Lektionen & Formeln'},
    'Bookmark Materi': {'en': 'Saved Bookmarks', 'jp': 'ブックマーク', 'kr': '북마크', 'fr': 'Favoris', 'de': 'Lesezeichen'},
    'Status Streak & Recovery': {'en': 'Streak Status & Recovery', 'jp': '連続学習とリカバリー', 'kr': '스트릭 상태 및 복구', 'fr': 'Statut de série & Récupération', 'de': 'Serienstatus & Rettung'},
    'Bahasa Aplikasi': {'en': 'App Language', 'jp': 'アプリ言語', 'kr': '앱 언어', 'fr': 'Langue de l’application', 'de': 'App-Sprache'},
    'Language Settings': {'en': 'Language Settings', 'jp': '言語設定', 'kr': '언어 설정', 'fr': 'Paramètres de langue', 'de': 'Spracheinstellungen'},
    'Kelola Unduhan Offline (PDF)': {'en': 'Manage Offline Downloads (PDF)', 'jp': 'オフラインPDFを管理', 'kr': '오프라인 PDF 관리', 'fr': 'Gérer les PDF hors ligne', 'de': 'Offline-PDFs verwalten'},
    'Bersihkan Cache Lokal': {'en': 'Clear Local Cache', 'jp': 'ローカルキャッシュを削除', 'kr': '로컬 캐시 삭제', 'fr': 'Vider le cache local', 'de': 'Lokalen Cache leeren'},
    'Reset Semua Pengaturan & Data Demo': {'en': 'Reset All Settings & Demo Data', 'jp': '設定とデモデータをリセット', 'kr': '모든 설정 및 데모 데이터 초기화', 'fr': 'Réinitialiser les paramètres', 'de': 'Alle Einstellungen zurücksetzen'},
    'Batal': {'en': 'Cancel', 'jp': 'キャンセル', 'kr': '취소', 'fr': 'Annuler', 'de': 'Abbrechen'},

    // Remaining Feature Screen AppBars
    'Menu Fitur Scrybl': {'en': 'Scrybl Features', 'jp': 'Scrybl機能一覧', 'kr': 'Scrybl 기능 메뉴', 'fr': 'Fonctionnalités Scrybl', 'de': 'Scrybl-Funktionen'},
    'Mind Map Bab Otomatis': {'en': 'Auto Chapter Mind Map', 'jp': '自動マインドマップ', 'kr': '자동 단원 마인드맵', 'fr': 'Carte mentale auto', 'de': 'Automatische Mindmap'},
    'Share Card Pencapaian': {'en': 'Achievement Share Card', 'jp': '実績シェアカード', 'kr': '성취 공유 카드', 'fr': 'Carte de réussite', 'de': 'Erfolgs-Teilen-Karte'},
    'Jadwal Belajar Mingguan': {'en': 'Weekly Study Planner', 'jp': '週間学習プランナー', 'kr': '주간 학습 플래너', 'fr': 'Planning hebdomadaire', 'de': 'Wöchentlicher Lernplaner'},
    'Study Buddy & Arena Kuis': {'en': 'Study Buddy & Quiz Arena', 'jp': 'スタディバディ・クイズ対戦', 'kr': '스터디 버디 & 퀴즈 아레나', 'fr': 'Binôme & Arène de quiz', 'de': 'Lernpartner & Quiz-Arena'},
    'Grup Belajar & Diskusi': {'en': 'Study Groups & Discussion', 'jp': '学習グループとディスカッション', 'kr': '스터디 그룹 및 토론', 'fr': 'Groupes d’étude', 'de': 'Lerngruppen & Austausch'},
    'Bank Rumus & Referensi': {'en': 'Formula Bank & Reference', 'jp': '公式集・リファレンス', 'kr': '공식 모음 및 참고자료', 'fr': 'Banque de formules', 'de': 'Formelsammlung'},
    'Misi Mingguan & Hadiah': {'en': 'Weekly Quests & Rewards', 'jp': '週間クエストと報酬', 'kr': '주간 퀘스트 및 보상', 'fr': 'Quêtes hebdomadaires', 'de': 'Wochenquests & Belohnungen'},
    'Bank Kesalahan': {'en': 'Mistake Vault', 'jp': '間違いノート', 'kr': '오답 노트', 'fr': 'Coffre d’erreurs', 'de': 'Fehlerbank'},
    'Belajar lebih terarah bersama Dazi': {
      'en': 'Learn smarter with Dazi',
      'jp': 'Daziと一緒にもっと賢く学ぼう',
      'kr': 'Dazi와 함께 더 체계적으로 공부해요',
      'fr': 'Apprends plus efficacement avec Dazi',
      'de': 'Strukturierter lernen mit Dazi',
    },
    'Masuk': {'en': 'Sign In', 'jp': 'ログイン', 'kr': '로그인', 'fr': 'Connexion', 'de': 'Anmelden'},
    'Daftar': {'en': 'Sign Up', 'jp': '新規登録', 'kr': '회원가입', 'fr': 'Inscription', 'de': 'Registrieren'},
    'Lanjutkan progres belajar dan jaga streak harianmu.': {
      'en': 'Continue your progress and keep your daily streak alive.',
      'jp': '学習の進捗を続けて、毎日の連続記録を守ろう。',
      'kr': '학습을 이어가고 일일 스트릭을 유지하세요.',
      'fr': 'Poursuis ta progression et maintiens ta série quotidienne.',
      'de': 'Lerne weiter und halte deine tägliche Lernserie aktiv.',
    },
    'Mulai belajar lebih terarah ditemani mentor teks Dazi.': {
      'en': 'Start learning with focus alongside your text mentor Dazi.',
      'jp': 'テキストメンターDaziと一緒に効率よく学び始めよう。',
      'kr': '텍스트 멘토 Dazi와 함께 체계적인 학습을 시작하세요.',
      'fr': 'Commence à apprendre efficacement avec ton mentor Dazi.',
      'de': 'Starte strukturiertes Lernen mit deinem KI-Mentor Dazi.',
    },
    'Mode Flashcard': {'en': 'Flashcard Mode', 'jp': 'フラッシュカード', 'kr': '플래시카드 모드', 'fr': 'Mode Cartes Mémoire', 'de': 'Karteikarten-Modus'},
    'Butuh bantuan cepat?': {'en': 'Need quick help?', 'jp': 'お困りですか？', 'kr': '빠른 도움이 필요하신가요?', 'fr': 'Besoin d’aide rapide ?', 'de': 'Schnelle Hilfe gesucht?'},
    'Pertanyaan Populer': {'en': 'Popular Questions', 'jp': 'よくある質問', 'kr': '자주 묻는 질문', 'fr': 'Questions fréquentes', 'de': 'Häufige Fragen'},
    'Temukan jawaban pertanyaan paling sering seputar Scrybl & Dazi.': {
      'en': 'Find answers to the most common questions about Scrybl & Dazi.',
      'jp': 'ScryblとDaziに関するよくある質問の答えを見つけよう。',
      'kr': 'Scrybl과 Dazi에 대해 자주 묻는 질문의 답을 확인하세요.',
      'fr': 'Trouve les réponses aux questions les plus fréquentes sur Scrybl & Dazi.',
      'de': 'Finde Antworten auf die häufigsten Fragen zu Scrybl & Dazi.',
    },
    'Kapan maskot Dazi muncul di aplikasi?': {
      'en': 'When does the Dazi mascot appear in the app?',
      'jp': 'マスコットDaziはいつアプリに表示されますか？',
      'kr': 'Dazi 마스코트는 앱에서 언제 나타나나요?',
      'fr': 'Quand la mascotte Dazi apparaît-elle dans l’application ?',
      'de': 'Wann erscheint das Dazi-Maskottchen in der App?',
    },
    'Apa fungsi Bank Salah Otomatis?': {
      'en': 'What does the Auto Mistake Vault do?',
      'jp': '自動間違いノートの機能は何ですか？',
      'kr': '자동 오답 노트는 어떤 기능인가요?',
      'fr': 'À quoi sert le Coffre d’erreurs automatique ?',
      'de': 'Wofür ist die automatische Fehlerbank?',
    },
    'Bagaimana cara menyelamatkan streak yang terancam?': {
      'en': 'How do I save a streak at risk?',
      'jp': '途切れそうな連続記録を守るには？',
      'kr': '끊길 위기의 스트릭을 어떻게 지키나요?',
      'fr': 'Comment sauver une série en danger ?',
      'de': 'Wie rette ich eine gefährdete Lernserie?',
    },
    'Apakah data progres sudah tersinkron ke server?': {
      'en': 'Is my progress synced to the server?',
      'jp': '学習データはサーバーに同期されますか？',
      'kr': '학습 진행 데이터가 서버에 동기화되나요?',
      'fr': 'Ma progression est-elle synchronisée avec le serveur ?',
      'de': 'Wird mein Fortschritt mit dem Server synchronisiert?',
    },
    'Pengingat Harian': {'en': 'Daily Reminder', 'jp': '毎日のリマインダー', 'kr': '일일 알림', 'fr': 'Rappel quotidien', 'de': 'Tägliche Erinnerung'},
    'Notifikasi ringan agar streak tidak putus.': {
      'en': 'Gentle notification so your streak stays alive.',
      'jp': '連続記録を守るためのやさしい通知です。',
      'kr': '스트릭이 끊기지 않도록 가벼운 알림을 보냅니다.',
      'fr': 'Notification douce pour garder ta série active.',
      'de': 'Sanfte Erinnerung, damit deine Lernserie bleibt.',
    },
    'Atur Jam Pengingat': {'en': 'Set Reminder Time', 'jp': '通知時刻を設定', 'kr': '알림 시간 설정', 'fr': 'Régler l’heure du rappel', 'de': 'Erinnerungszeit festlegen'},
    'Lanjut Otomatis ke Materi Berikutnya': {
      'en': 'Auto-Continue to Next Lesson',
      'jp': '次のレッスンへ自動移動',
      'kr': '다음 학습으로 자동 이동',
      'fr': 'Passer automatiquement à la leçon suivante',
      'de': 'Automatisch zur nächsten Lektion',
    },
    'Aktifkan Widget Layar Utama': {
      'en': 'Enable Home Screen Widget',
      'jp': 'ホーム画面ウィジェットを有効化',
      'kr': '홈 화면 위젯 활성화',
      'fr': 'Activer le widget d’écran d’accueil',
      'de': 'Startbildschirm-Widget aktivieren',
    },
    'Efek Suara Kuis': {'en': 'Quiz Sound Effects', 'jp': 'クイズ効果音', 'kr': '퀴즈 효과음', 'fr': 'Effets sonores des quiz', 'de': 'Quiz-Soundeffekte'},
    'Getar (Haptic Feedback)': {'en': 'Vibration (Haptic Feedback)', 'jp': 'バイブレーション', 'kr': '진동 (햅틱 피드백)', 'fr': 'Vibration (Retour haptique)', 'de': 'Vibration (Haptik)'},
    'Mode Hemat Data': {'en': 'Data Saver Mode', 'jp': 'データ節約モード', 'kr': '데이터 절약 모드', 'fr': 'Mode économie de données', 'de': 'Datensparmodus'},
    'Unduh Offline Hanya via Wi-Fi': {
      'en': 'Download Offline Packs on Wi-Fi Only',
      'jp': 'Wi-Fi接続時のみオフライン保存',
      'kr': 'Wi-Fi에서만 오프라인 저장',
      'fr': 'Télécharger hors ligne en Wi-Fi uniquement',
      'de': 'Offline-Pakete nur über WLAN laden',
    },
    'Reset Data Demo?': {'en': 'Reset Demo Data?', 'jp': 'デモデータをリセットしますか？', 'kr': '데모 데이터를 초기화할까요?', 'fr': 'Réinitialiser les données démo ?', 'de': 'Demodaten zurücksetzen?'},
    'Reset': {'en': 'Reset', 'jp': 'リセット', 'kr': '초기화', 'fr': 'Réinitialiser', 'de': 'Zurücksetzen'},
    'Selesai Menonton →': {'en': 'Finish Watching →', 'jp': '視聴完了 →', 'kr': '시청 완료 →', 'fr': 'Terminer la vidéo →', 'de': 'Video abschließen →'},
    'Video Sudah Tuntas ✓': {'en': 'Video Completed ✓', 'jp': '視聴済み ✓', 'kr': '시청 완료됨 ✓', 'fr': 'Vidéo terminée ✓', 'de': 'Video abgeschlossen ✓'},
    'Selesaikan Video (+50 XP)': {'en': 'Complete Video (+50 XP)', 'jp': '動画を完了 (+50 XP)', 'kr': '영상 완료 (+50 XP)', 'fr': 'Valider la vidéo (+50 XP)', 'de': 'Video abschließen (+50 XP)'},
  };
}
