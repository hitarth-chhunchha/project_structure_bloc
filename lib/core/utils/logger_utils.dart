import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'dart:developer' as developer;

var logger = Logger(
  printer: PrettyPrinter(methodCount: 0),
  output: ConsoleOutput(),
);

class ConsoleOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    event.lines.forEach(
      (element) => developer.log(element, time: DateTime.now()),
    );
  }

  void printWrapped(String text) {
    final pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
    pattern.allMatches(text).forEach((match) {
      if (kDebugMode) {
        developer.log(match.group(0).toString(), time: DateTime.now());
      }
    });
  }

  // This works too.
  void printWrapped2(String text) => debugPrint(text, wrapWidth: 1024);
}

// void timber(dynamic content, {bool usePrint = false}) {
//   if (usePrint) {
//     if (kDebugMode) {
//       print(content);
//     }
//   } else {
//     logger.d(content);
//   }
// }

// void timber(dynamic content, {bool usePrint = false}) {
//   final message = content.toString();
//   const int chunkSize = 1000;
//
//   if (kDebugMode) {
//     for (int i = 0; i < message.length; i += chunkSize) {
//       final end = (i + chunkSize < message.length) ? i + chunkSize : message.length;
//       debugPrint(message.substring(i, end));
//     }
//   }
// }
//
// void logJson(dynamic data) {
//   try {
//     const encoder = JsonEncoder.withIndent('  ');
//
//     if (data is Map || data is List) {
//       timber(encoder.convert(data));
//     } else if (data.toJson != null) {
//       timber(encoder.convert(data.toJson()));
//     } else {
//       timber(data.toString());
//     }
//   } catch (_) {
//     timber(data.toString());
//   }
// }
