import 'package:flutter/material.dart';
import 'app/app.dart';
import 'core/state/scrybl_app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScryblAppState.instance.loadFromDisk();
  if (ScryblAppState.instance.isAuthenticated) {
    // Sinkronisasi latar belakang agar startup tetap instan & aman saat offline.
    ScryblAppState.instance.syncFromBackend();
  }
  runApp(const ScryblApp());
}
