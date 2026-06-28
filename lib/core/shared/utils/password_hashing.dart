import 'dart:convert';
import 'package:crypto/crypto.dart';

class PasswordHashing {
  static String hash(String pw) {
    final bytes = utf8.encode(pw);
    final digest = sha256.convert(bytes);

    return digest.toString();
  }
}
