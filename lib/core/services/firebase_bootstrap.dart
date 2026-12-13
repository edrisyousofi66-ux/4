import 'package:firebase_core/firebase_core.dart';

/// Call only after adding generated firebase_options.dart for each target.
/// This guard keeps local/offline development usable before Firebase setup.
class FirebaseBootstrap {
  static Future<bool> initializeIfConfigured() async {
    if (Firebase.apps.isNotEmpty) return true;
    // Add FlutterFire generated options and initializeApp here before release.
    return false;
  }
}
