// import 'dart:typed_data';

// import 'package:syncfusion_flutter_pdf/pdf.dart';

// class PdfParserService {
//   static Future<Map<String, double>> extractHeavyMetals(
//     Uint8List bytes,
//   ) async {
//     final document = PdfDocument(inputBytes: bytes);

//     try {
//       final text = PdfTextExtractor(document).extractText();

//       print("========== PDF TEXT ==========");
//       print(text);
//       print("================================");

//       return {
//         'lead': _extractValue(text, [
//           'Lead',
//           'Pb',
//           'Lead (Pb)',
//         ]),
//         'cadmium': _extractValue(text, [
//           'Cadmium',
//           'Cd',
//           'Cadmium (Cd)',
//         ]),
//         'arsenic': _extractValue(text, [
//           'Arsenic',
//           'As',
//           'Arsenic (As)',
//         ]),
//         'mercury': _extractValue(text, [
//           'Mercury',
//           'Hg',
//           'Mercury (Hg)',
//         ]),
//         'chromium': _extractValue(text, [
//           'Chromium',
//           'Cr',
//           'Chromium (Cr)',
//         ]),
//         'nickel': _extractValue(text, [
//           'Nickel',
//           'Ni',
//           'Nickel (Ni)',
//         ]),
//       };
//     } finally {
//       document.dispose();
//     }
//   }

//   static double _extractValue(
//     String text,
//     List<String> possibleNames,
//   ) {
//     for (final name in possibleNames) {
//       final value = _findValue(text, name);

//       if (value != null) {
//         return value;
//       }
//     }

//     return 0.0;
//   }

//   static double? _findValue(
//     String text,
//     String metalName,
//   ) {
//     final escapedName = RegExp.escape(metalName);

//     final regex = RegExp(
//       '$escapedName\\s*[:\\-]?\\s*([0-9]+(?:\\.[0-9]+)?)\\s*(?:mg/L|mg/l)?',
//       caseSensitive: false,
//     );

//     final match = regex.firstMatch(text);

//     if (match != null) {
//       return double.tryParse(match.group(1)!);
//     }

//     return null;
//   }
// }

import 'dart:typed_data';

import 'package:syncfusion_flutter_pdf/pdf.dart';

class PdfParserService {
  // ==========================================================
  // MAIN FUNCTION
  // ==========================================================

  static Future<Map<String, double>> extractHeavyMetals(
    Uint8List bytes,
  ) async {
    final document = PdfDocument(
      inputBytes: bytes,
    );

    try {
      final String text =
          PdfTextExtractor(document).extractText();

      print("========== EXTRACTED PDF TEXT ==========");
      print(text);
      print("========================================");

      return {
        'lead': _extractMetalValue(
          text,
          [
            'Lead',
            'Pb',
            'Lead (Pb)',
          ],
        ),

        'cadmium': _extractMetalValue(
          text,
          [
            'Cadmium',
            'Cd',
            'Cadmium (Cd)',
          ],
        ),

        'arsenic': _extractMetalValue(
          text,
          [
            'Arsenic',
            'As',
            'Arsenic (As)',
          ],
        ),

        'mercury': _extractMetalValue(
          text,
          [
            'Mercury',
            'Hg',
            'Mercury (Hg)',
          ],
        ),

        'chromium': _extractMetalValue(
          text,
          [
            'Chromium',
            'Cr',
            'Chromium (Cr)',
          ],
        ),

        'nickel': _extractMetalValue(
          text,
          [
            'Nickel',
            'Ni',
            'Nickel (Ni)',
          ],
        ),
      };
    } finally {
      document.dispose();
    }
  }

  // ==========================================================
  // EXTRACT METAL VALUE
  // ==========================================================

  static double _extractMetalValue(
    String text,
    List<String> metalNames,
  ) {
    for (final metalName in metalNames) {
      final result = _findValue(
        text,
        metalName,
      );

      if (result != null) {
        return result;
      }
    }

    return 0.0;
  }

  // ==========================================================
  // FIND VALUE + UNIT
  // ==========================================================

  static double? _findValue(
    String text,
    String metalName,
  ) {
    final escapedName =
        RegExp.escape(metalName);

    /*
     * Supports:
     *
     * Lead 0.012 mg/L
     * Lead: 0.012 mg/L
     * Lead - 0.012 mg/L
     * Lead 12 µg/L
     * Lead 12 ug/L
     * Pb 12 μg/L
     */

    final regex = RegExp(
      '$escapedName'
      r'\s*[:\-]?\s*'
      r'([0-9]+(?:\.[0-9]+)?)'
      r'\s*'
      r'(mg/L|mg/l|µg/L|μg/L|ug/L|UG/L)?',

      caseSensitive: false,
    );

    final match = regex.firstMatch(text);

    if (match == null) {
      return null;
    }

    final String numberString =
        match.group(1)!;

    final double? value =
        double.tryParse(numberString);

    if (value == null) {
      return null;
    }

    final String unit =
        match.group(2)?.toLowerCase() ??
        'mg/l';

    return _convertToMgPerLiter(
      value,
      unit,
    );
  }

  // ==========================================================
  // UNIT CONVERSION
  // ==========================================================

  static double _convertToMgPerLiter(
    double value,
    String unit,
  ) {
    final normalizedUnit =
        unit.toLowerCase();

    // mg/L → mg/L
    if (normalizedUnit == 'mg/l') {
      return value;
    }

    // µg/L → mg/L
    //
    // 1 mg = 1000 µg
    //
    // Therefore:
    //
    // 12 µg/L = 12 / 1000 mg/L
    //

    if (normalizedUnit == 'µg/l' ||
        normalizedUnit == 'μg/l' ||
        normalizedUnit == 'ug/l') {
      return value / 1000;
    }

    // Default
    return value;
  }
}