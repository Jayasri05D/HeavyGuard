import 'dart:convert';
import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';

class AuthService {

  Future<String> register({
    required String fullName,
    required String email,
    required String password,
  }) async {

    final response = await http.post(

      Uri.parse("${ApiConstants.baseUrl}/auth/register"),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({

        "fullName": fullName,
        "email": email,
        "password": password,

      }),

    );

    final data = jsonDecode(response.body);

    return data["message"];
  }
}