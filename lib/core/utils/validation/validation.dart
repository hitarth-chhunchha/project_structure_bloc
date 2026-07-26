import 'dart:convert';

import 'package:flutter_multi_formatter/flutter_multi_formatter.dart';
import 'package:flutter_multi_formatter/formatters/phone_input_formatter.dart'
    as PhoneNumber;

Validation validation = Validation();

class Validation {
  // final RegExp _email = RegExp(
  //     r"^((([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*)|((\x22)((((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(([\x01-\x08\x0b\x0c\x0e-\x1f\x7f]|\x21|[\x23-\x5b]|[\x5d-\x7e]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(\\([\x01-\x09\x0b\x0c\x0d-\x7f]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF]))))*(((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(\x22)))@((([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))\.)+(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))$");
  final RegExp _email = RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  );

  /// - At least 8 characters long (all special characters allowed, no spaces)
  /// - Contains at least one digit [0-9]
  final _passwordRegex = RegExp(r'^(?=.*\d)[^\s]{8,}$');

  final allowNameRegex = RegExp(r"^[\p{L} '-’]+$", unicode: true);
  final allowDigitRegex = RegExp(r'[0-9]');

  bool hasRepeatedTld(String domain) {
    final parts = domain.split('.');
    if (parts.length < 2) return false;

    return parts[parts.length - 1] == parts[parts.length - 2];
  }

  bool isEmail(String? email) {
    if (email == null) {
      return false;
    }

    final value = email.trim().toLowerCase();

    if (!_email.hasMatch(value)) return false;

    final domain = value.split('@').last;
    if (hasRepeatedTld(domain)) return false;

    return true;
  }

  bool isMobile({required String? mobileNumber, required String countryCode}) {
    if (mobileNumber == null) {
      return false;
    }
    final validMobileStr = PhoneNumber.formatAsPhoneNumber(
      mobileNumber,
      defaultCountryCode: countryCode,
      invalidPhoneAction: InvalidPhoneAction.ShowPhoneInvalidString,
    );

    if (validMobileStr == "invalid phone") {
      return false;
    }

    return true;
  }

  /// check if the string is an password
  bool isPassword(String? str) {
    if (str == null || str.isEmpty) {
      return false;
    }
    return _passwordRegex.hasMatch(str);
  }

  /// check if the string is an valid name
  bool isName(String? str) {
    if (str == null || str.length < 3) {
      return false;
    }
    return allowNameRegex.hasMatch(str);
  }
}
