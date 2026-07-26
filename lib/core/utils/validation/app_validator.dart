import '../../extension/context_extension.dart';
import '../../navigation_key/global_key.dart';

class AppValidator {
  static String? validateField({
    String? value,
    required String fieldName,
    String? validationMsg,
  }) {
    if (value == null || value.trim().isEmpty) {
      return validationMsg ??
          GlobalVariable.appContext.tr.pleaseEnter(fieldName.toLowerCase());
    }
    return null;
  }

  static String? validateDropdown<T>({
    required T? value,
    required String fieldName,
    String? validationMsg,
  }) {
    if (value == null || (value is String && value.trim().isEmpty)) {
      return validationMsg ??
          GlobalVariable.appContext.tr.pleaseSelect(fieldName.toLowerCase());
    }
    return null;
  }
}
