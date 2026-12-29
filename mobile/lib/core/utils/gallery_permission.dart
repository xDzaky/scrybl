import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

/// Meminta izin akses foto/galeri langsung dari popup sistem OS (Android/iOS).
Future<bool> requestNativeGalleryPermission() async {
  if (kIsWeb) return true;
  if (Platform.isAndroid || Platform.isIOS) {
    var status = await Permission.photos.request();
    if (status.isGranted || status.isLimited) return true;

    // Fallback untuk Android 12 ke bawah yang memakai izin storage
    if (Platform.isAndroid) {
      status = await Permission.storage.request();
      if (status.isGranted || status.isLimited) return true;
    }

    if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
    return false;
  }
  return true;
}
