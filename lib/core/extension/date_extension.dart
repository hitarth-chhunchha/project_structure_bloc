import 'package:intl/intl.dart';
import './../constants/date_formats.dart';

extension DateTimeExtensions on DateTime {
  String diffForHumans({bool abbreviatedUnits = false, bool showRelativeDates = false, int precision = 2}) {
    final DateTime now = DateTime.now();
    final Duration difference = now.difference(this);
    final int seconds = difference.inSeconds;
    final int minutes = difference.inMinutes;
    final int hours = difference.inHours;
    final int days = difference.inDays;

    if (showRelativeDates && difference.abs().inDays < 2) {
      if (difference.isNegative) {
        return 'yesterday';
      } else if (difference.inDays == 0) {
        return 'today';
      } else {
        return 'tomorrow';
      }
    }

    if (seconds < 5) {
      return 'just now';
    } else if (seconds < 60) {
      return '$seconds${abbreviatedUnits ? 's' : ' seconds'} ago';
    } else if (minutes < 60) {
      return '$minutes${abbreviatedUnits ? 'm' : ' minutes'} ago';
    } else if (hours < 24) {
      return '${_formatUnit(hours, abbreviatedUnits, 'hour')} ago';
    } else if (days < 30) {
      return '${_formatUnit(days, abbreviatedUnits, 'day')} ago';
    } else if (days < 365) {
      final int months = _calculateMonths(now, this);
      return '${_formatUnit(months, abbreviatedUnits, 'month')} ago';
    } else {
      final int years = days ~/ 365;
      return '${_formatUnit(years, abbreviatedUnits, 'year')} ago';
    }
  }

  String _formatUnit(int count, bool abbreviated, String unit) {
    final String pluralUnit = abbreviated ? '${unit[0]}${unit[1]}' : '$unit${count != 1 ? 's' : ''}';
    if (count == 1) {
      return '1 $pluralUnit';
    } else {
      return '$count $pluralUnit';
    }
  }



  int _calculateMonths(DateTime now, DateTime dateTime) {
    return (now.year - dateTime.year) * 12 + now.month - dateTime.month;
  }


  String toFormattedDate() {
    return formatDate(this, AppDateFormats.displayDate);
  }

  String toFormattedDateTime() {
    return formatDate(this, AppDateFormats.displayDateTime);
  }

  String toFormattedTime() {
    return formatDate(this, AppDateFormats.displayTime);
  }

  String toFormattedVerboseDate() {
    return formatDate(this, AppDateFormats.displayVerboseDate);
  }

  String toServerDate() {
    return formatDate(this, AppDateFormats.dateFormatYYYYMDD);
  }
}

extension StringDateExtension on String {
  DateTime? toSafeDateTime() {
    if (trim().isEmpty || this == "-") return null;
    final cleanDate = trim();

    // 1. Try standard ISO parse (handles backend YYYY-MM-DD and YYYY-MM-DDTHH:mm:ss.sssZ)
    DateTime? parsedDate = DateTime.tryParse(cleanDate);
    if (parsedDate != null) return parsedDate;

    // 2. Try common fallback formats (for explicitly formatted strings)
    // We MUST try the currently active displayDate format first, because
    // strings coming from UI controllers will be in this format, and we need
    // to avoid MM/DD vs DD/MM ambiguity.
    final formats = [
      AppDateFormats.displayDate,
      AppDateFormats.dateFormatDDMMYYY,
      AppDateFormats.dateFormatYYYYMDD,
      AppDateFormats.dateFormatDDMMYYYYDes,
    ];

    for (var f in formats) {
      try {
        parsedDate = parseToDateTime(cleanDate, f);
        if (parsedDate != null) return parsedDate;
      } catch (_) {}
    }

    return null;
  }

  String toDisplayDate() {
    final dt = toSafeDateTime();
    if (dt == null) return this;
    return dt.toFormattedDate();
  }

  String toDisplayTime() {
    final dt = toSafeDateTime();
    if (dt == null) return this;
    return dt.toFormattedTime();
  }

  String toDisplayDateTime() {
    final dt = toSafeDateTime();
    if (dt == null) return this;
    return dt.toFormattedDateTime();
  }

  String formatTimeWithDate(String timeStr) {
    if (trim().isEmpty || this == "-") return "";
    if (timeStr.isEmpty || timeStr == "-") return "";

    try {
      final cleanTime = timeStr.trim();
      DateTime? parsedDate = toSafeDateTime();
      if (parsedDate == null) return timeStr;

      final isoDateStr = DateFormat('yyyy-MM-dd').format(parsedDate);
      final dt = DateTime.parse("${isoDateStr}T$cleanTime:00");
      return dt.toFormattedTime();
    } catch (e) {
      return timeStr;
    }
  }
}
