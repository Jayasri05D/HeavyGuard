// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../models/index_response.dart';
// import '../models/water_sample_request.dart';
// class ApiService {

//   // Flutter Web
//   static const String baseUrl = "http://192.168.56.1:8080/api";

//   // Android Emulator
//   // static const String baseUrl = "http://10.0.2.2:8080/api";

//   Future<IndexResponse> calculateIndices(
//       WaterSampleRequest request) async {

//     final response = await http.post(
//       Uri.parse("$baseUrl/calculate"),
//       headers: {
//         "Content-Type": "application/json",
//       },
//       body: jsonEncode(request.toJson()),
//     );

//     if (response.statusCode == 200) {
//       return IndexResponse.fromJson(
//         jsonDecode(response.body),
//       );
//     } else {
//       throw Exception("Calculation Failed");
//     }
//   }
// }
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/index_response.dart';
import '../models/water_sample_request.dart';

class ApiService {

  static const String baseUrl = "http://172.120.27.234:8080/api";
 // static const String baseUrl ="http://localhost:8080/api";
  Future<IndexResponse> calculateIndices(
      WaterSampleRequest request) async {

    final response = await http.post(
      Uri.parse("$baseUrl/calculate"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 200) {
      return IndexResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Calculation Failed");
    }
  }

  // ================= REGISTER =================

  Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String password,
  }) async {

    final response = await http.post(
      Uri.parse("$baseUrl/auth/register"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "fullName": fullName,
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }

  // ================= LOGIN =================

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {

    final response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }
}
