import '../state/scrybl_app_state.dart';

/// Helper lokalisasi ringan ID / EN berbasis [ScryblAppState.selectedLanguage].
class ScryblStrings {
  ScryblStrings._();

  static bool get isEn =>
      ScryblAppState.instance.selectedLanguage.toLowerCase().contains('english');

  static String tr(String id, String en) => isEn ? en : id;
}
