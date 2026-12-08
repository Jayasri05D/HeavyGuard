// import 'dart:typed_data';
// import 'package:http/http.dart' as http;
// import 'package:heavyguard/models/water_sample_request.dart';

// class ReportService {
//   static const String baseUrl = "http://172.120.27.234:8080/api";

//   /// Generates a PDF report from the backend.
//   ///
//   /// Returns the PDF as bytes if successful.
//   static Future<Uint8List> generatePdf(
//     WaterSampleRequest request,
//   ) async {
//     final url = Uri.parse("$baseUrl/reports/pdf");

//     final response = await http.post(
//       url,
//       headers: {
//         "Content-Type": "application/json",
//         "Accept": "application/pdf",
//       },
//       body: request.toJson(),
//     );

//     if (response.statusCode == 200) {
//       return response.bodyBytes;
//     }

//     throw Exception(
//       "Failed to generate PDF. "
//       "Status code: ${response.statusCode}\n"
//       "Response: ${response.body}",
//     );
//   }
// }


import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:heavyguard/models/water_sample_request.dart';

class ReportService {
  static const String baseUrl = "http://172.120.12.66:8080/api";

  static Future<Uint8List> generatePdf(
    WaterSampleRequest request,
  ) async {
    final url = Uri.parse("$baseUrl/reports/pdf");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/pdf",
      },
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 200) {
      return response.bodyBytes;
    }

    throw Exception(
      "Failed to generate PDF.\n"
      "Status code: ${response.statusCode}\n"
      "Response: ${response.body}",
    );
  }
}