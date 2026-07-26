import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'context_extension.dart';

enum RoundingType { round, floor, ceil }

extension NumFormatExt on num {
  /// Formats the number as currency based on the current locale and global config.
  /// Example: 1000 -> ₹ 1,000.00 (in en_IN)
  String toCurrency(BuildContext context, {int? decimalDigits}) {
    final locale = Localizations.localeOf(context).toString();

    final formatted = NumberFormat.currency(
      locale: locale,
      symbol: "INR",
      decimalDigits: decimalDigits ?? (this % 1 == 0 ? 0 : 2),
      // customPattern: '#,##0.## ¤',
    ).format(this);

    return formatted;
  }

  /// Formats the number as a string with locale-aware groupings but no currency symbol.
  /// Example: 1000 -> 1,000
  String toFormattedString(BuildContext context, {int? decimalDigits}) {
    final locale = Localizations.localeOf(context).toString();
    final formatter = NumberFormat.decimalPattern(locale);
    if (decimalDigits != null) {
      formatter.minimumFractionDigits = decimalDigits;
      formatter.maximumFractionDigits = decimalDigits;
    }
    return formatter.format(this);
  }
}
