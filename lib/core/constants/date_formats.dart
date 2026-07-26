import 'package:intl/intl.dart';

class AppDateFormats {
  static const String dateFormatServer = "yyyy-MM-DDTHH:mm:ss.SSSSSSZ";
  static const String dateFormatToday = "yyyy-MM-DD HH:mm:ss.SSSSSS";
  static const String dateFormatYYYYMMSSHHMMSS = "yyyy-MM-dd HH:mm:ss";
  static const String dateFormatYYYYMMSSTHHMMSS = "yyyy-MM-ddTHH:mm:ss";
  static const String dateFormatDDMMMMEEEE = "dd MMMM, EEEE";
  static const String dateFormatDDMMYYYHHMM = "dd/MM/yyyy,HH:mm a";
  static const String dateFormatDDMMYYYY_HHMM = "dd/MM/yyyy, hh:mm a";

  static const String dateFormatDDMMYYY = "dd/MM/yyyy";
  static const String dateFormatDDMMYYYYDes = "dd-MM-yyyy";
  static const String dateFormatDDMYYYY = "dd/M/yyyy";
  static const String dateFormatYYYYMDD = "yyyy-MM-dd";
  static const String dateFormatMMMMYYYY = "MMMM yyyy";
  static const String dateFormatMMMYYYY = "MMM yyyy";
  static const String dateFormatMMYYYY = "MM/yyyy";
  static const String dateFormatDDMMM = "dd MMM";
  static const String dateFormatDDMMMYYYY = "dd MMM yyyy";
  static const String dateFormatDDMMMDotYYYY = "dd MMM. yyyy";
  static const String dateFormatMMMY = "MMM y";
  static const String dateFormatMMMMY = "MMMM y";
  static const String dateFormatDD = "dd";
  static const String dateFormatMMMM = "MMMM";
  static const String dateFormatMMM = "MMM";
  static const String dateFormatMM = "MM";
  static const String dateFormatHHMMA = "hh:mm a";
  static const String dateFormatHHMMSS = "HH:mm:ss";
  static const String dateFormatHHMM = "HH:mm";
  static const String dateFormatHH = "HH";
  static const String dateFormatM = "M";
  static const String dateFormatEE = "EE";
  static const String dateFormatWithDay = "dd MMM yyyy";
  static const String dateFormatWithDayMonthDot = "dd MMM. yyyy";
  static const String dateFormatWithDayName = "dd MMM, EEEE";
  static const String dateFormatMMMDDYYYY = "MMM dd, yyyy";
  static const String dateFormatDDMMMYYYYEEEE = "dd MMM yyyy, EEEE";
  static const String dateFormatDDMMMYYYYHHMMA = "dd MMM yyyy, hh:mm a";

  static String shortMonthName(int month) {
    final date = DateTime(2024, month);
    return DateFormat('MMM').format(date);
  }

  static String fullMonthName(int month) {
    final date = DateTime(2024, month);
    return DateFormat('MMMM').format(date);
  }

  // Dynamic display formatters (Single source of truth)
  static String serverDatePattern = dateFormatDDMMYYY;
  static String _displayDatePattern = dateFormatDDMMYYY;
  static String _displayTimePattern = dateFormatHHMMA;
  static String _displayVerboseDatePattern = dateFormatMMMMYYYY;

  static String get displayDate {
    try {
      final serverFormat = serverDatePattern; // todo: date format of server
      if (serverFormat.isNotEmpty) {
        return _normalizeDateFormat(serverFormat);
      }
    } catch (_) {}
    return _displayDatePattern;
  }

  static String get displayDateHint {
    try {
      final serverFormat = serverDatePattern;
      if (serverFormat.isNotEmpty) {
        return serverFormat.toUpperCase();
      }
    } catch (_) {}
    return "DD/MM/YYYY";
  }

  static String get displayDateTime => "$displayDate, $displayTime";

  static String get displayTime => _displayTimePattern;

  static String get displayVerboseDate => _displayVerboseDatePattern;

  static String _normalizeDateFormat(String format) {
    return format
        .toLowerCase()
        .replaceAll('y', 'y')
        .replaceAll('d', 'd')
        .replaceAll('m', 'M');
  }
}

String timeAgoShort(String isoString) {
  if (isoString.isEmpty) return "";
  final dateTime = DateTime.parse(isoString).toLocal();
  final now = DateTime.now();
  final diff = now.difference(dateTime);

  if (diff.inSeconds < 60) {
    return 'Just now';
    // return '${diff.inSeconds}s ago';
  } else if (diff.inMinutes < 60) {
    return '${diff.inMinutes} min ago';
  } else if (diff.inHours < 24) {
    return '${diff.inHours} hrs ago';
  } else if (diff.inDays < 2) {
    return '${diff.inDays}d ago';
  } else if (diff.inDays < 7) {
    return '${diff.inDays} days ago';
  } else {
    // fallback to date format if older than a week
    return DateFormat(AppDateFormats.dateFormatDDMMMYYYY).format(dateTime);
  }
}

String formatDate(DateTime inputDate, String outputFormat) {
  return DateFormat(outputFormat).format(inputDate);
}

DateTime? parseToDateTime(String? dateTime, String inputFormat) {
  if (dateTime == null || dateTime.isEmpty) return null;

  // Try standard ISO parsing first (handles backend YYYY-MM-DD and YYYY-MM-DDTHH:mm:ss.sssZ)
  DateTime? parsedDate = DateTime.tryParse(dateTime);
  if (parsedDate != null) return parsedDate;

  try {
    return DateFormat(inputFormat).parse(dateTime);
  } catch (e) {
    return null;
  }
}

String changeDateFormat(
  String? dateTime,
  String inputFormat,
  String outputFormat,
) {
  if (dateTime == null || dateTime.isEmpty) return "";

  DateTime? inputDate = parseToDateTime(dateTime, inputFormat);
  if (inputDate == null) return dateTime;

  return DateFormat(outputFormat).format(inputDate);
}
