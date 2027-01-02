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
    'Ringkasan Materi': {'en': 'Lesson Summary', 'jp': '学習まとめ', 'kr': '핵심 요약', 'fr': 'Résumé de la leçon', 'de': 'Zusammenfassung'},
    'Video Pembelajaran': {'en': 'Video Lesson', 'jp': '動画レッスン', 'kr': '동영상 강의', 'fr': 'Leçon vidéo', 'de': 'Videolektion'},
  };
}
