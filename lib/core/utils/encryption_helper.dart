import 'dart:convert';
import 'package:crypto/crypto.dart';

class EncryptionHelper {
  EncryptionHelper._();

  /// Hash PIN using SHA-256
  static String hashPin(String pin) {
    final bytes = utf8.encode(pin);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Verify PIN against hash
  static bool verifyPin(String pin, String hash) {
    final hashedPin = hashPin(pin);
    return hashedPin == hash;
  }
}
