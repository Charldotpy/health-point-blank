import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';

class Validators {
  static String? validateEmail(String? email) {
    final String? emptyMsg = isEmpty(email);

    if (emptyMsg != null) return emptyMsg;

    if (!EmailValidator.validate(email!)) {
      return 'Please enter a valid email address.';
    }

    return null;
  }

  static void validateDOB(TextEditingController ctrl, int min, int max) {
    final int? value = int.tryParse(ctrl.text);

    if (value == null) return;

    if (value > max) {
      ctrl.text = max.toString().padLeft(2, '0');
    } else if (value < min) {
      ctrl.text = min.toString().padLeft(2, '0');
    } else if (ctrl.text.length < 2) {
      ctrl.text = value.toString().padLeft(2, '0');
    }
  }

  // validate password
  static bool hasMinLength(String? pw) {
    if (pw == null) return false;
    return pw.length >= 8;
  }

  static bool hasLowerAndUpper(String? pw) {
    if (pw == null) return false;
    return pw.contains(RegExp(r'[a-z]')) && pw.contains(RegExp(r'[A-Z]'));
  }

  static bool hasNumber(String? pw) {
    if (pw == null) return false;
    return pw.contains(RegExp(r'[0-9]'));
  }

  static bool hasSpecialChar(String? pw) {
    if (pw == null) return false;
    return RegExp(r'[ !"#$%&()*+,\-./:;<=>?@\[\\\]^_`{|}~]').hasMatch(pw);
  }

  static bool isPasswordStrong(String pw) {
    return hasMinLength(pw) &&
        hasLowerAndUpper(pw) &&
        hasNumber(pw) &&
        hasSpecialChar(pw);
  }

  static String? validatePassword(String? pw) {
    final String? emptyMsg = isEmpty(pw);

    if (emptyMsg != null) return emptyMsg;

    if (!isPasswordStrong(pw!)) {
      return 'Please fulfill all password requirements.';
    }

    return null;
  }

  static String? isEmpty(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please fill out this field.';
    }
    return null;
  }

  static bool validateCredentials(bool isEmailValid, String pw) {
    return isEmailValid && isPasswordStrong(pw);
  }
}
