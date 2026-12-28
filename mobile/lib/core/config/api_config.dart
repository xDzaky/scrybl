/// Konfigurasi endpoint REST API.
/// Saat backend di folder `/backend` siap, set melalui:
/// `flutter run --dart-define=SCRYBL_API_BASE_URL=...`
/// dan ubah [useMockData] menjadi `false`.
class ApiConfig {
  ApiConfig._();

  static const bool useMockData = true;
  static const String baseUrl = String.fromEnvironment(
    'SCRYBL_API_BASE_URL',
    defaultValue: '',
  );

  // Endpoints
  static const String login = '/auth/login';
  static const String courses = '/courses';
  static const String mistakes = '/mistakes';
  static const String exams = '/exams';
  static const String streak = '/streak';
  static const String focusSessions = '/focus-sessions';
  static const String studyBuddy = '/study-buddy/challenges';
}
